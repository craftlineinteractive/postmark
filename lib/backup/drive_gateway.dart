import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:googleapis/drive/v3.dart' as v3;
import 'package:http/http.dart' as http;

import '../core/config.dart';
import '../data/settings_store.dart';
import 'drive_account.dart';

export 'drive_account.dart';

enum RemoteKind { media, backup }

/// A file of Postmark's in the user's Drive.
@immutable
class RemoteFile {
  const RemoteFile({
    required this.id,
    required this.name,
    required this.kind,
    required this.bytes,
    required this.createdAt,
    this.props = const {},
  });

  final String id, name;
  final RemoteKind kind;
  final int bytes;
  final DateTime createdAt;
  final Map<String, String> props;
}

/// Everything but `connect` and `connectedEmail` needs a connection, and
/// throws a [DriveFailure] when it does not work.
abstract interface class DriveGateway {
  /// The account chosen earlier, also without internet.
  Future<String?> connectedEmail();

  /// Null if the user changed their mind.
  Future<String?> connect();
  Future<void> disconnect();
  Future<List<RemoteFile>> list(RemoteKind kind);

  /// Returns the new file's id.
  Future<String> upload(File file, {required String name, required RemoteKind kind, Map<String, String> props});
  Future<void> download(String id, File to);
  Future<void> delete(String id);
}

/// Sees only the files Postmark made, all in one folder the user can open.
class GoogleDriveGateway implements DriveGateway {
  GoogleDriveGateway(this._account, this._http);

  static const folderName = 'POSTMARK Backups';
  static const _folderType = 'application/vnd.google-apps.folder';

  /// A connection that says nothing for this long is taken as lost.
  static const _patience = Duration(seconds: 60);

  final DriveAccount _account;
  final http.Client _http;
  String? _folder;

  @override
  Future<String?> connectedEmail() => _account.email();

  @override
  Future<String?> connect() {
    _folder = null;
    return _account.connect();
  }

  @override
  Future<void> disconnect() {
    _folder = null;
    return _account.disconnect();
  }

  /// Runs [work] and gives its failure a name. A token refused once is
  /// replaced, as it may only be old.
  Future<T> _do<T>(Future<T> Function(v3.FilesResource files) work) async {
    for (var first = true;; first = false) {
      final token = await _account.token();
      if (token == null) throw const DriveAccessLost();
      try {
        return await work(v3.DriveApi(_Authorized(_http, token, _patience)).files);
      } on v3.ApiRequestError catch (e) {
        final failure = _failure(e);
        final refused = e is v3.DetailedApiRequestError && e.status == 401;
        if (refused) await _account.refuse(token);
        if (!refused || !first) throw failure;
      } on DriveFailure {
        rethrow;
      } on SocketException catch (e) {
        throw DriveOffline(e);
      } on http.ClientException catch (e) {
        throw DriveOffline(e);
      } on TimeoutException catch (e) {
        throw DriveOffline(e);
      } on TlsException catch (e) {
        throw DriveOffline(e);
      }
    }
  }

  static DriveFailure _failure(v3.ApiRequestError e) {
    if (e is! v3.DetailedApiRequestError) return DriveUnknown(e);
    final reasons = {for (final detail in e.errors) detail.reason};
    return switch (e.status) {
      401 => DriveAccessLost(e),
      403 when reasons.contains('storageQuotaExceeded') => DriveFull(e),
      403 when reasons.any(const {'insufficientPermissions', 'appNotAuthorizedToFile', 'forbidden'}.contains) =>
        DriveAccessLost(e),
      _ => DriveUnknown(e),
    };
  }

  static bool _isGone(DriveFailure e) => switch (e.cause) {
        v3.DetailedApiRequestError(status: 404) => true,
        _ => false,
      };

  static String _ofKind(String kind) => "appProperties has { key='kind' and value='$kind' } and trashed = false";

  Future<String> _findFolder() async => _folder ??= await _do<String>((files) async {
        final found = await files.list(q: _ofKind('folder'), orderBy: 'createdTime', $fields: 'files(id)');
        if (found.files?.firstOrNull?.id case final id?) return id;
        final made = await files.create(
          v3.File(name: folderName, mimeType: _folderType, appProperties: {'kind': 'folder'}),
          $fields: 'id',
        );
        return made.id!;
      });

  @override
  Future<List<RemoteFile>> list(RemoteKind kind) => _do((files) async {
        final all = <RemoteFile>[];
        String? page;
        do {
          final part = await files.list(
            q: _ofKind(kind.name),
            pageSize: 1000,
            pageToken: page,
            $fields: 'nextPageToken,files(id,name,size,createdTime,appProperties)',
          );
          for (final f in part.files ?? const <v3.File>[]) {
            all.add(RemoteFile(
              id: f.id!,
              name: f.name ?? '',
              kind: kind,
              bytes: int.tryParse(f.size ?? '') ?? 0,
              createdAt: f.createdTime ?? DateTime.fromMillisecondsSinceEpoch(0, isUtc: true),
              props: {
                for (final MapEntry(:key, :value) in (f.appProperties ?? const <String, String?>{}).entries)
                  key: ?value,
              },
            ));
          }
          page = part.nextPageToken;
        } while (page != null);
        return all;
      });

  @override
  Future<String> upload(
    File file, {
    required String name,
    required RemoteKind kind,
    Map<String, String> props = const {},
  }) async {
    final known = _folder != null;
    try {
      return await _upload(file, name, kind, props);
    } on DriveFailure catch (e) {
      // The user may have deleted the folder since it was found.
      if (!known || !_isGone(e)) rethrow;
      _folder = null;
      return _upload(file, name, kind, props);
    }
  }

  Future<String> _upload(File file, String name, RemoteKind kind, Map<String, String> props) async {
    final folder = await _findFolder();
    final made = await _do((files) async => files.create(
          v3.File(name: name, parents: [folder], appProperties: {...props, 'kind': kind.name}),
          uploadMedia: v3.Media(
            file.openRead(),
            await file.length(),
            contentType: kind == RemoteKind.media ? 'image/jpeg' : 'application/json',
          ),
          uploadOptions: v3.ResumableUploadOptions(),
          $fields: 'id',
        ));
    return made.id!;
  }

  @override
  Future<void> download(String id, File to) async {
    try {
      await _do((files) async {
        final media = await files.get(id, downloadOptions: v3.DownloadOptions.fullMedia) as v3.Media;
        final sink = to.openWrite();
        try {
          await sink.addStream(media.stream.timeout(_patience));
        } finally {
          await sink.close();
        }
      });
    } catch (_) {
      if (await to.exists()) await to.delete();
      rethrow;
    }
  }

  @override
  Future<void> delete(String id) async {
    try {
      await _do((files) => files.delete(id));
    } on DriveFailure catch (e) {
      if (!_isGone(e)) rethrow;
    }
  }
}

class _Authorized extends http.BaseClient {
  _Authorized(this._inner, this._token, this._patience);

  final http.Client _inner;
  final String _token;
  final Duration _patience;

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) {
    request.headers['Authorization'] = 'Bearer $_token';
    return _inner.send(request).timeout(_patience);
  }
}

final driveGatewayProvider = Provider<DriveGateway>((ref) {
  final client = http.Client();
  ref.onDispose(client.close);
  return GoogleDriveGateway(
    googleServerClientId.isEmpty
        ? UnconfiguredAccount()
        : GoogleAccount(ref.read(settingsProvider), serverClientId: googleServerClientId),
    client,
  );
});
