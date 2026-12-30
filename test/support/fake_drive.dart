import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:postmark/backup/drive_gateway.dart';

/// The Drive in a test. A test can put its own here.
final testDriveProvider = Provider<DriveGateway>((_) => FakeDrive());

/// A Google Drive in memory.
class FakeDrive implements DriveGateway {
  FakeDrive({this.email});

  static const account = 'test@example.com';

  /// Null while disconnected.
  String? email;
  bool cancels = false;

  /// Thrown by whatever is asked next, and after.
  DriveFailure? failure;

  /// Called before each upload; throws to break it.
  void Function(String name)? onUpload;
  void Function(String name)? onDownload;

  /// Ids that [list] does not show yet, as a new file may be missing at first.
  final unlisted = <String>{};
  bool slowList = false;

  /// The time for new files.
  DateTime Function() clock = DateTime.now;

  final files = <String, (RemoteFile, Uint8List)>{};

  /// What was asked, as "upload x.jpg" or "download x.jpg".
  final calls = <String>[];
  var _next = 0;

  void _check() {
    if (failure case final failure?) throw failure;
    if (email == null) throw const DriveAccessLost();
  }

  List<String> names(RemoteKind kind) => [for (final (f, _) in files.values) if (f.kind == kind) f.name];

  String put(String name, RemoteKind kind, List<int> bytes, {Map<String, String> props = const {}}) {
    final id = 'file${_next++}';
    files[id] = (
      RemoteFile(id: id, name: name, kind: kind, bytes: bytes.length, createdAt: clock(), props: props),
      Uint8List.fromList(bytes),
    );
    if (slowList) unlisted.add(id);
    return id;
  }

  @override
  Future<String?> connectedEmail() async => email;

  @override
  Future<String?> connect() async {
    if (failure case final failure?) throw failure;
    return cancels ? null : email = account;
  }

  @override
  Future<void> disconnect() async => email = null;

  @override
  Future<List<RemoteFile>> list(RemoteKind kind) async {
    _check();
    return [for (final (f, _) in files.values) if (f.kind == kind && !unlisted.contains(f.id)) f];
  }

  @override
  Future<String> upload(
    File file, {
    required String name,
    required RemoteKind kind,
    Map<String, String> props = const {},
  }) async {
    _check();
    onUpload?.call(name);
    calls.add('upload $name');
    return put(name, kind, file.readAsBytesSync(), props: props);
  }

  @override
  Future<void> download(String id, File to) async {
    _check();
    final (file, bytes) = files[id]!;
    onDownload?.call(file.name);
    calls.add('download ${file.name}');
    to.writeAsBytesSync(bytes);
  }

  @override
  Future<void> delete(String id) async {
    _check();
    if (files.remove(id) case (final file, _)?) calls.add('delete ${file.name}');
  }
}
