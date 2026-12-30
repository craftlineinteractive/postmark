import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:postmark/data/database.dart';
import 'package:postmark/data/draft_store.dart';
import 'package:postmark/data/models.dart';
import 'package:postmark/data/settings_store.dart';
import 'package:postmark/features/create/stamp_draft.dart';
import 'package:postmark/stamp/stamp_design.dart';
import 'package:postmark/stamp/template_catalog.dart';

import '../support/harness.dart';
import '../support/memory_drafts.dart';
import '../support/memory_settings.dart';

void main() {
  const photo = 'assets/samples/cafe_table.jpg';
  final taken = DateTime(2026, 5, 18, 9, 41);
  late MemoryDrafts drafts;
  late MemorySettings settings;

  /// A running app with this store; a second one is the app opened again.
  (ProviderContainer, StampDraftController) launch(WidgetTester t, [DraftStore? store]) {
    final container = ProviderContainer(overrides: [
      draftStoreProvider.overrideWithValue(store ?? drafts),
      settingsProvider.overrideWith((_) => settings),
    ]);
    addTearDown(container.dispose);
    return (container, container.read(stampDraftProvider.notifier));
  }

  setUp(() {
    drafts = MemoryDrafts();
    settings = MemorySettings();
  });

  const wait = Duration(milliseconds: 800);
  StampDesign bright(StampDesign d, int value) =>
      d.copyWith(adjustments: d.adjustments.copyWith(brightness: value));

  testWidgets('changing template keeps photo, crop, adjustments and any caption the user typed', (t) async {
    final (container, draft) = launch(t);
    StampDesign design() => container.read(stampDraftProvider).design;
    draft.start(photo: photo, takenAt: taken, templateId: 'sunday-memories');
    draft.edit((d) => bright(d, 120).copyWith(photoScale: 2, photoOffset: const Offset(.5, 0), quarterTurns: 1));
    draft.applyTemplate('golden-hour');
    // The caption was the template's own, so the new template brings its own.
    expect(design().caption, templateById('golden-hour').design.caption);
    draft.edit((d) => d.copyWith(caption: 'Nonna\'s kitchen'));
    draft.applyTemplate('vintage-air');
    expect((design().templateId, design().caption), ('vintage-air', 'Nonna\'s kitchen'));
    expect((design().photoHash, design().photoScale, design().quarterTurns), (photo, 2, 1));
    expect((design().photoOffset, design().adjustments.brightness), (const Offset(.5, 0), 120));
    expect(design().frame, templateById('vintage-air').design.frame);
    draft.discard();
  });

  testWidgets('draft is written 800 ms after the last change, once', (t) async {
    final (_, draft) = launch(t);
    draft.start(photo: photo, takenAt: taken);
    await t.pump(const Duration(milliseconds: 700));
    draft.edit((d) => bright(d, 110));
    await t.pump(const Duration(milliseconds: 700));
    draft.edit((d) => bright(d, 120));
    await t.pump(const Duration(milliseconds: 790));
    expect(drafts.writes, 0);
    await t.pump(const Duration(milliseconds: 10));
    expect((drafts.writes, drafts.saved!.design.adjustments.brightness), (1, 120));
    await t.pump(const Duration(seconds: 5));
    expect(drafts.writes, 1);
  });

  testWidgets('leaving the app writes at once, but not without a change', (t) async {
    final (_, draft) = launch(t);
    draft.start(photo: photo, takenAt: taken);
    leaveApp(t);
    await t.pump();
    expect(drafts.writes, 1);
    returnToApp(t);
    await t.pump(wait);
    leaveApp(t);
    await t.pump();
    expect(drafts.writes, 1);
    returnToApp(t);
  });

  testWidgets('killed app: a new session from the store equals the old one, photo included', (t) async {
    final database = PostmarkDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    final store = DriftDraftStore(database);
    await t.runAsync(() async {
      final (before, old) = launch(t, store);
      old.start(photo: photo, takenAt: taken, templateId: 'golden-hour');
      old.edit((d) => bright(d, 130).copyWith(shape: StampShape.circle, caption: 'Capri'));
      old.at(CreateStep.save);
      await old.save();
      final left = before.read(stampDraftProvider);

      settings = MemorySettings();
      final (after, draft) = launch(t, DriftDraftStore(database));
      final saved = (await store.load())!;
      expect(saved.step, CreateStep.save);
      draft.resume(saved, null);
      final found = after.read(stampDraftProvider);
      expect(found.design, left.design);
      expect((found.design.photoHash, found.takenAt), (photo, taken));

      // Only one draft is ever kept.
      draft.edit((d) => d.copyWith(caption: 'Later'));
      await draft.save();
      expect((await store.load())!.design.caption, 'Later');
      expect(await database.select(database.drafts).get(), hasLength(1));
    });
  });

  testWidgets('auto-save off writes only on Save Draft', (t) async {
    settings.autoSaveDrafts = false;
    final (_, draft) = launch(t);
    draft.start(photo: photo, takenAt: taken);
    draft.edit((d) => bright(d, 90));
    await t.pump(const Duration(seconds: 2));
    leaveApp(t);
    await t.pump();
    returnToApp(t);
    expect(drafts.writes, 0);
    await draft.save();
    expect(drafts.writes, 1);
  });

  testWidgets('finish clears the draft; discard clears it too', (t) async {
    final (_, draft) = launch(t);
    for (final end in [draft.finish, draft.discard]) {
      draft.start(photo: photo, takenAt: taken);
      await t.pump(wait);
      expect(drafts.saved, isNotNull);
      // A change just before the end must not bring the draft back.
      draft.edit((d) => bright(d, 70));
      await end();
      await t.pump(const Duration(seconds: 2));
      expect(drafts.saved, isNull);
      await draft.save();
      expect(drafts.saved, isNull);
    }
  });

  testWidgets('a slow write does not bring a finished draft back', (t) async {
    drafts.delay = const Duration(seconds: 1);
    final (_, draft) = launch(t);
    draft.start(photo: photo, takenAt: taken);
    await t.pump(wait);
    final finished = draft.finish();
    await t.pump(const Duration(seconds: 3));
    await finished;
    expect(drafts.saved, isNull);
  });

  testWidgets('only looking at a saved stamp makes no draft; changing it does', (t) async {
    final stamp = Stamp(
      id: 's1',
      number: 7,
      name: 'Steps',
      date: taken,
      design: const StampDesign(photoHash: photo),
      createdAt: taken,
      updatedAt: taken,
    );
    final (container, draft) = launch(t);
    draft.open(stamp);
    draft.at(CreateStep.editor);
    draft.edit((d) => d);
    await t.pump(const Duration(seconds: 2));
    expect(drafts.writes, 0);
    draft.edit((d) => bright(d, 80));
    await t.pump(wait);
    expect((drafts.saved!.editingStampId, drafts.saved!.step), ('s1', CreateStep.editor));
    expect(stamp.design.adjustments.brightness, 100);
    await draft.discard();

    draft.resume(SavedDraft(design: bright(stamp.design, 80), step: CreateStep.editor, takenAt: taken, editingStampId: 's1'), stamp);
    expect(container.read(stampDraftProvider).original, stamp);
  });

  testWidgets('a draft that cannot be written is no crash, but Save Draft tells', (t) async {
    drafts.fails = true;
    final (_, draft) = launch(t);
    draft.start(photo: photo, takenAt: taken);
    await t.pump(wait);
    expect(t.takeException(), isNull);
    await expectLater(draft.save(), throwsStateError);
    drafts.fails = false;
    await draft.save();
    expect(drafts.saved, isNotNull);
  });

  testWidgets('a stamp started from an album remembers it after the app was closed', (t) async {
    final (container, draft) = launch(t);
    container.read(targetAlbumProvider.notifier).set('italy');
    draft.start(photo: photo, takenAt: taken);
    await t.pump(wait);
    expect(drafts.saved!.form.album, (id: 'italy'));
    final (again, resumed) = launch(t);
    resumed.resume(drafts.saved!, null);
    expect(again.read(stampDraftProvider).form.album, (id: 'italy'));
  });
}
