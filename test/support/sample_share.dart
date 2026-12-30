import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:postmark/data/settings_store.dart';
import 'package:postmark/data/share_service.dart';
import 'package:postmark/stamp/stamp_design.dart';
import 'package:postmark/stamp/stamp_exporter.dart';

/// Where shared and saved pictures go in a test.
final testShareProvider = Provider<SampleShare>((_) => SampleShare());

typedef Rendered = ({StampDesign design, int number, ExportFormat format, bool hiRes, StampLabel? label});

/// Notes what was asked for instead of drawing and sending it.
class SampleShare implements ShareService, StampExporter {
  final rendered = <Rendered>[];
  final shared = <String>[], saved = <String>[];
  Object? renderError, saveError;

  @override
  ImageProvider Function(StampDesign design) get photoOf => throw UnimplementedError();

  @override
  Future<Uint8List> render(
    StampDesign design, {
    required int number,
    required ExportFormat format,
    required bool hiRes,
    StampLabel? label,
  }) async {
    if (renderError case final error?) throw error;
    rendered.add((design: design, number: number, format: format, hiRes: hiRes, label: label));
    return Uint8List(1);
  }

  @override
  Future<File> write(Uint8List image, String name) async => File(name);

  @override
  Future<void> share(File image) async => shared.add(image.path);

  @override
  Future<void> save(File image) async {
    if (saveError case final error?) throw error;
    saved.add(image.path);
  }
}
