import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:path/path.dart' as p;
import 'package:postmark/backup/drive_gateway.dart';

/// Always signed in, until its token is refused.
class _Account implements DriveAccount {
  final tokens = ['first', 'second'];
  final refused = <String>[];

  @override
  Future<String?> email() async => 'someone@example.com';
  @override
  Future<String?> connect() async => email();
  @override
  Future<String?> token() async => tokens.firstOrNull;
  @override
  Future<void> refuse(String token) async => refused.add(tokens.removeAt(0));
  @override
  Future<void> disconnect() async {}
}

http.Response _json(Object body, [int status = 200, Map<String, String> headers = const {}]) =>
    http.Response(jsonEncode(body), status, headers: {'content-type': 'application/json; charset=utf-8', ...headers});

http.Response _error(int status, String reason) => _json({
      'error': {
        'code': status,
        'message': reason,
        'errors': [
          {'domain': 'global', 'reason': reason, 'message': reason},
        ],
      },
    }, status);

void main() {
  late _Account account;
  late Directory dir;
  setUp(() async {
    account = _Account();
    dir = await Directory.systemTemp.createTemp('drive');
  });
  tearDown(() => dir.delete(recursive: true));

  DriveGateway drive(Future<http.Response> Function(http.Request) answer) =>
      GoogleDriveGateway(account, MockClient(answer));

  group('failures', () {
    Future<void> gives(Future<http.Response> Function(http.Request) answer, TypeMatcher<DriveFailure> failure) =>
        expectLater(drive(answer).list(RemoteKind.media), throwsA(failure));

    test('storageQuotaExceeded → DriveFull', () => gives((_) async => _error(403, 'storageQuotaExceeded'), isA<DriveFull>()));

    test('a refused scope → DriveAccessLost', () async {
      await gives((_) async => _error(403, 'insufficientPermissions'), isA<DriveAccessLost>());
    });

    test('401 is tried once with a new token, then → DriveAccessLost', () async {
      final used = <String?>[];
      await gives((r) async {
        used.add(r.headers['Authorization']);
        return _error(401, 'authError');
      }, isA<DriveAccessLost>());
      expect(used, ['Bearer first', 'Bearer second']);
      expect(account.refused, ['first', 'second']);
    });

    test('an old token is replaced without a word', () async {
      final gateway = drive((r) async =>
          r.headers['Authorization'] == 'Bearer first' ? _error(401, 'authError') : _json({'files': <Object>[]}));
      expect(await gateway.list(RemoteKind.media), isEmpty);
    });

    test('no token → DriveAccessLost', () async {
      account.tokens.clear();
      await gives((_) async => _json({}), isA<DriveAccessLost>());
    });

    test('SocketException → DriveOffline', () async {
      await gives((_) async => throw const SocketException('no route'), isA<DriveOffline>());
      await gives((_) async => throw http.ClientException('closed'), isA<DriveOffline>());
    });

    test('anything else → DriveUnknown', () => gives((_) async => _error(400, 'badRequest'), isA<DriveUnknown>()));
  });

  test('list follows nextPageToken and reads every field', () async {
    final asked = <Uri>[];
    final files = await drive((r) async {
      asked.add(r.url);
      final second = r.url.queryParameters['pageToken'] == 'more';
      return _json({
        if (!second) 'nextPageToken': 'more',
        'files': [
          {
            'id': second ? 'b' : 'a',
            'name': 'x.jpg',
            'size': '12',
            'createdTime': '2026-12-30T09:41:00.000Z',
            'appProperties': {'kind': 'media', 'note': 'n'},
          },
        ],
      });
    }).list(RemoteKind.media);
    expect([for (final f in files) f.id], ['a', 'b']);
    final f = files.first;
    expect((f.name, f.kind, f.bytes, f.createdAt, f.props['note']),
        ('x.jpg', RemoteKind.media, 12, DateTime.utc(2026, 12, 30, 9, 41), 'n'));
    expect(asked.first.queryParameters['q'], contains("value='media'"));
    expect(asked.first.queryParameters['q'], contains('trashed = false'));
  });

  group('upload', () {
    /// A Drive that keeps folders and files.
    Future<http.Response> Function(http.Request) server({
      required List<String> folders,
      required List<Map<String, dynamic>> uploaded,
      required List<int> bytes,
      Set<String> gone = const {},
    }) =>
        (r) async {
          if (r.method == 'GET') {
            return _json({
              'files': [for (final id in folders) if (!gone.contains(id)) {'id': id}],
            });
          }
          if (r.url.path.contains('/upload')) {
            if (r.method == 'POST') {
              final file = jsonDecode(r.body) as Map<String, dynamic>;
              if (gone.contains((file['parents'] as List).single)) return _error(404, 'notFound');
              uploaded.add(file);
              return http.Response('', 200, headers: {'location': 'https://www.googleapis.com/upload/session'});
            }
            bytes.addAll(r.bodyBytes);
            final range = r.headers['content-range'] ?? r.headers['Content-Range']!;
            final done = RegExp(r'bytes \d+-(\d+)/(\d+)').firstMatch(range);
            if (done != null && int.parse(done[1]!) + 1 < int.parse(done[2]!)) {
              return http.Response('', 308, headers: {'range': 'bytes=0-${done[1]}'});
            }
            return _json({'id': 'new'});
          }
          final folder = jsonDecode(r.body) as Map<String, dynamic>;
          expect(folder['mimeType'], 'application/vnd.google-apps.folder');
          expect(folder['name'], 'POSTMARK Backups');
          folders.add('folder${folders.length + 1}');
          return _json({'id': folders.last});
        };

    Future<File> file(int length) =>
        File(p.join(dir.path, 'photo')).writeAsBytes([for (var i = 0; i < length; i++) i % 251]);

    test('the folder is made once, and the file arrives whole, in pieces', () async {
      final folders = <String>[], uploaded = <Map<String, dynamic>>[], bytes = <int>[];
      final gateway = drive(server(folders: folders, uploaded: uploaded, bytes: bytes));
      final photo = await file(2500000);
      await gateway.upload(photo, name: 'a.jpg', kind: RemoteKind.media, props: {'n': '1'});
      expect(bytes, await photo.readAsBytes());
      await gateway.upload(await file(10), name: 'b.json', kind: RemoteKind.backup);
      expect(folders, hasLength(1));
      expect([for (final u in uploaded) (u['name'], (u['parents'] as List).single)], [('a.jpg', 'folder1'), ('b.json', 'folder1')]);
      expect(uploaded.first['appProperties'], {'kind': 'media', 'n': '1'});
    });

    test('a folder from before is found again', () async {
      final folders = ['old'], uploaded = <Map<String, dynamic>>[];
      await drive(server(folders: folders, uploaded: uploaded, bytes: []))
          .upload(await file(10), name: 'a.jpg', kind: RemoteKind.media);
      expect(folders, ['old']);
      expect((uploaded.single['parents'] as List).single, 'old');
    });

    test('a folder the user deleted meanwhile is made again', () async {
      final folders = <String>[], uploaded = <Map<String, dynamic>>[], gone = <String>{};
      final gateway = drive(server(folders: folders, uploaded: uploaded, bytes: [], gone: gone));
      await gateway.upload(await file(10), name: 'a.jpg', kind: RemoteKind.media);
      gone.add('folder1');
      await gateway.upload(await file(10), name: 'b.jpg', kind: RemoteKind.media);
      expect((uploaded.last['parents'] as List).single, 'folder2');
    });
  });

  test('download writes the file; a broken one leaves nothing behind', () async {
    final to = File(p.join(dir.path, 'out'));
    await drive((r) async => http.Response.bytes([1, 2, 3], 200, headers: {'content-type': 'image/jpeg'}))
        .download('id', to);
    expect(await to.readAsBytes(), [1, 2, 3]);
    final bad = File(p.join(dir.path, 'bad'));
    await expectLater(drive((r) async => throw const SocketException('x')).download('id', bad), throwsA(isA<DriveOffline>()));
    expect(await bad.exists(), isFalse);
  });

  test('deleting a file that is already gone is fine', () async {
    await drive((r) async => _error(404, 'notFound')).delete('id');
  });

  test('without a client id Drive cannot be connected and says so', () async {
    final gateway = GoogleDriveGateway(UnconfiguredAccount(), MockClient((_) async => _json({})));
    expect(await gateway.connectedEmail(), isNull);
    await expectLater(gateway.connect(), throwsA(isA<DriveNotSetUp>()));
  });
}
