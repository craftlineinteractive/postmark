import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:postmark/data/instagram_share.dart';
import 'package:postmark/data/models.dart';
import 'package:postmark/data/settings_store.dart';
import 'package:postmark/data/share_service.dart';
import 'package:postmark/premium/premium_controller.dart';
import 'package:postmark/stamp/stamp_exporter.dart';
import 'package:postmark/stamp/template_catalog.dart';

import '../support/fixtures.dart';
import '../support/harness.dart';
import '../support/sample_share.dart';

void main() {
  late SampleShare phone;
  late Stamp stamp;

  setUp(() => phone = SampleShare());

  Future<GoRouter> open(WidgetTester t, {String? at, bool? premium = false, List<Override> more = const []}) async {
    final data = MemoryData.sample();
    stamp = (await t.runAsync(() => data.stamps.watchIn(null).first))!.first;
    final router = await pumpApp(t, initial: at ?? '/stamps/${stamp.id}', overrides: [
      memoryDataProvider.overrideWithValue(data),
      testShareProvider.overrideWithValue(phone),
      if (premium != null) isPremiumProvider.overrideWithValue(premium),
      ...more,
    ]);
    await t.pumpAndSettle();
    return router;
  }

  Future<void> tap(WidgetTester t, Finder f) async {
    await t.tap(f);
    await t.pumpAndSettle();
  }

  Future<void> toastGone(WidgetTester t) => t.pump(const Duration(seconds: 3));
  ProviderContainer app(WidgetTester t) => ProviderScope.containerOf(t.element(find.byType(Scaffold).last));

  testWidgets('More apps sends the stamp itself, 1080 px and labelled when free', (t) async {
    await open(t);
    await tap(t, find.text('Share'));
    await tap(t, find.text('More apps'));
    final (:design, :number, :format, :hiRes, :label) = phone.rendered.single;
    expect((design, number, format, hiRes), (stamp.design, stamp.number, ExportFormat.png, false));
    expect(label!.text, 'Made with POSTMARK');
    expect(phone.shared, [imageFileName(stamp.name, ExportFormat.png)]);
    await toastGone(t);
  });

  testWidgets('Save puts it in the gallery; the format follows Settings', (t) async {
    await open(t);
    app(t).read(settingsProvider).exportFormat = ExportFormat.jpeg;
    await tap(t, find.text('Save'));
    expect(find.text('Saved to device gallery'), findsOneWidget);
    expect((phone.rendered.single.format, phone.rendered.single.label == null), (ExportFormat.jpeg, false));
    expect(phone.saved, [imageFileName(stamp.name, ExportFormat.jpeg)]);
    await toastGone(t);
  });

  testWidgets('premium: 3000 px and no label, shared or saved', (t) async {
    await open(t, premium: true);
    await tap(t, find.text('Save'));
    await tap(t, find.text('Share'));
    expect(find.text('Remove POSTMARK label'), findsNothing);
    await tap(t, find.text('More apps'));
    expect([for (final r in phone.rendered) (r.hiRes, r.label)], [(true, null), (true, null)]);
    await toastGone(t);
  });

  testWidgets('storage full, refusal, a lost photo and anything else each show a plain message', (t) async {
    await open(t);
    for (final (error, message) in [
      (const GalleryException(GalleryProblem.full), 'There is no room for this stamp. Free some space and try again.'),
      (
        const GalleryException(GalleryProblem.refused),
        "To save stamps, allow POSTMARK to add photos in your phone's settings."
      ),
      (const GalleryException(GalleryProblem.failed), "This picture couldn't be made. Try again."),
      (const FileSystemException('no space'), 'There is no room for this stamp. Free some space and try again.'),
      (StateError('x'), "This picture couldn't be made. Try again."),
    ]) {
      phone.saveError = error;
      await tap(t, find.text('Save'));
      expect(find.text(message), findsOneWidget);
      expect(find.text('Saved to device gallery'), findsNothing);
      await toastGone(t);
    }
    phone.renderError = const StampPhotoMissing('gone');
    await tap(t, find.text('Save'));
    expect(find.text('Image file unavailable'), findsOneWidget);
    expect(phone.saved, isEmpty);
    // And after all that it still works.
    phone
      ..renderError = null
      ..saveError = null;
    await tap(t, find.text('Save'));
    expect(phone.saved, hasLength(1));
    await toastGone(t);
  });

  testWidgets('template preview shares the template with its sample photo', (t) async {
    final template = templateCatalog.first;
    await open(t, at: '/templates/${template.id}');
    await tap(t, find.bySemanticsLabel('Share template preview'));
    await tap(t, find.text('More apps'));
    final sent = phone.rendered.single;
    expect((sent.design.templateId, sent.design.photoHash), (template.id, template.sampleAsset));
    expect(sent.label, isNotNull);
    expect(phone.shared, [imageFileName(template.name, ExportFormat.png)]);
    await toastGone(t);
  });

  group('Instagram', () {
    testWidgets('missing: neither row is offered', (t) async {
      await open(t, more: [metaAppIdProvider.overrideWithValue('123')]);
      await tap(t, find.text('Share'));
      expect(find.text('More apps'), findsOneWidget);
      expect(find.text('Instagram Story'), findsNothing);
      expect(find.text('Instagram Post'), findsNothing);
    });

    testWidgets('no App ID hides Story', (t) async {
      phone.hasInstagram = true;
      await open(t, more: [metaAppIdProvider.overrideWithValue('')]);
      await tap(t, find.text('Share'));
      expect(find.text('Instagram Story'), findsNothing);
      expect(find.text('Instagram Post'), findsOneWidget);
    });

    testWidgets('Story and Post each get their own card, as a JPEG with the label', (t) async {
      phone.hasInstagram = true;
      await open(t, more: [metaAppIdProvider.overrideWithValue('123')]);
      await tap(t, find.text('Share'));
      await tap(t, find.text('Instagram Story'));
      await tap(t, find.text('Share'));
      await tap(t, find.text('Instagram Post'));
      expect([for (final (card, label) in phone.cards) (card, label?.text)], [
        (ShareCard.story, 'Made with POSTMARK'),
        (ShareCard.post, 'Made with POSTMARK'),
      ]);
      final file = imageFileName(stamp.name, ExportFormat.jpeg);
      expect((phone.stories.single, phone.posts.single), (file, file));
      expect(phone.shared, isEmpty);
      await toastGone(t);
    });

    testWidgets('a refused intent falls back to the system sheet', (t) async {
      phone
        ..hasInstagram = true
        ..instagramRefuses = true;
      await open(t);
      await tap(t, find.text('Share'));
      await tap(t, find.text('Instagram Post'));
      expect(phone.shared, [imageFileName(stamp.name, ExportFormat.jpeg)]);
      await toastGone(t);
    });
  });

  group('when premium changes', () {
    final bought = NotifierProvider<_Bought, bool>(_Bought.new);
    final follows = [isPremiumProvider.overrideWith((ref) => ref.watch(bought))];

    testWidgets('buying from Remove POSTMARK label returns to the sheet and shares without it', (t) async {
      phone.hasInstagram = true;
      final router = await open(t, premium: null, more: follows);
      await tap(t, find.text('Share'));
      await tap(t, find.text('Remove POSTMARK label'));
      expect(router.state.uri.path, '/premium');
      app(t).read(bought.notifier).set(true);
      router.pop();
      await t.pumpAndSettle();
      expect(find.text('Remove POSTMARK label'), findsNothing);
      await tap(t, find.text('Instagram Post'));
      expect(phone.cards.single, (ShareCard.post, null));
      await toastGone(t);
    });

    testWidgets('after it ends, new saves carry the label again, in either format', (t) async {
      await open(t, premium: null, more: follows);
      for (final format in ExportFormat.values) {
        app(t).read(settingsProvider).exportFormat = format;
        for (final premium in [true, false]) {
          app(t).read(bought.notifier).set(premium);
          await t.pumpAndSettle();
          await tap(t, find.text('Save'));
          final last = phone.rendered.last;
          expect((last.format, last.hiRes, last.label == null), (format, premium, premium));
          await toastGone(t);
        }
      }
      expect(phone.saved, hasLength(4));
    });
  });
}

class _Bought extends Notifier<bool> {
  @override
  bool build() => false;

  void set(bool value) => state = value;
}
