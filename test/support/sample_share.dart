import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:postmark/data/instagram_share.dart';
import 'package:postmark/data/settings_store.dart';
import 'package:postmark/data/share_service.dart';
import 'package:postmark/stamp/stamp_design.dart';
import 'package:postmark/stamp/stamp_exporter.dart';

/// Where shared and saved pictures go in a test.
final testShareProvider = Provider<SampleShare>((_) => SampleShare());

typedef Rendered = ({StampDesign design, int number, ExportFormat format, bool hiRes, StampLabel? label});

/// Notes what was asked for instead of drawing and sending it.
class SampleShare implements ShareService, StampExporter, InstagramShare {
  final rendered = <Rendered>[];
  final shared = <String>[], saved = <String>[];
  final cards = <(ShareCard, StampLabel?)>[];
  final stories = <String>[], posts = <String>[];
  Object? renderError, saveError;
  bool hasInstagram = false, instagramRefuses = false;

  @override
  Future<bool> isInstalled() async => hasInstagram;

  @override
  Future<void> shareStory(File image) async => _toInstagram(stories, image);

  @override
  Future<void> sharePost(File image) async => _toInstagram(posts, image);

  void _toInstagram(List<String> list, File image) {
    if (instagramRefuses) throw PlatformException(code: 'refused');
    list.add(image.path);
  }

  @override
  Future<Uint8List> renderCard(
    StampDesign design, {
    required int number,
    required ShareCard card,
    StampLabel? label,
  }) async {
    cards.add((card, label));
    return Uint8List(1);
  }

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
