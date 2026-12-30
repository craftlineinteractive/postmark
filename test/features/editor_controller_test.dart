import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:postmark/data/draft_store.dart';
import 'package:postmark/data/models.dart';
import 'package:postmark/data/settings_store.dart';
import 'package:postmark/features/create/stamp_draft.dart';
import 'package:postmark/features/editor/editor_controller.dart';
import 'package:postmark/stamp/stamp_design.dart';
import 'package:postmark/stamp/stamp_geometry.dart';
import 'package:postmark/stamp/template_catalog.dart';

import '../support/memory_drafts.dart';
import '../support/memory_settings.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late ProviderContainer container;
  late EditorController editor;
  late StampDraftController drafts;

  void launch() {
    container = ProviderContainer(overrides: [
      draftStoreProvider.overrideWithValue(MemoryDrafts()),
      settingsProvider.overrideWith((_) => MemorySettings()..autoSaveDrafts = false),
    ]);
    addTearDown(container.dispose);
    drafts = container.read(stampDraftProvider.notifier)
      ..start(photo: 'one', takenAt: DateTime(2026, 5, 1), templateId: 'coastal-post');
    container.listen(editorControllerProvider, (_, _) {});
    editor = container.read(editorControllerProvider.notifier);
  }

  setUp(launch);

  StampDesign bright(int value) =>
      editor.design.copyWith(adjustments: editor.design.adjustments.copyWith(brightness: value));
  int brightness() => editor.design.adjustments.brightness;

  test('a slider drag of 40 previews and one commit is one undo step', () {
    for (var v = 101; v <= 140; v++) {
      editor.preview(bright(v));
      expect(brightness(), v, reason: 'the stamp follows the finger');
    }
    editor.commit(bright(140));
    expect((editor.canUndo, editor.canRedo), (true, false));
    editor.undo();
    expect((brightness(), editor.canUndo, editor.canRedo), (100, false, true));
    editor.redo();
    expect((brightness(), editor.canUndo, editor.canRedo), (140, true, false));
  });

  test('a new edit after undo drops the redo branch', () {
    editor
      ..commit(bright(110))
      ..commit(bright(120))
      ..undo()
      ..commit(bright(90));
    expect(editor.canRedo, isFalse);
    editor.undo();
    expect(brightness(), 110);
    editor.undo();
    expect(brightness(), 100);
  });

  test('history stops at 50 steps', () {
    for (var v = 1; v <= 60; v++) {
      editor.commit(bright(50 + v));
    }
    var steps = 0;
    while (editor.canUndo) {
      editor.undo();
      steps++;
    }
    expect((steps, brightness()), (50, 60));
  });

  test('a change that changes nothing is no step, and keeps the redo branch', () {
    editor
      ..commit(bright(110))
      ..undo()
      ..preview(bright(130))
      ..preview(bright(100))
      ..commit(bright(100));
    expect((editor.canUndo, editor.canRedo), (false, true));
  });

  test('undo in the middle of a drag takes the whole drag back', () {
    editor
      ..commit(bright(110))
      ..preview(bright(120))
      ..preview(bright(130))
      ..undo();
    expect(brightness(), 110);
    editor.redo();
    expect(brightness(), 130);
  });

  test('Restore original resets photo edits only; Reset design returns to the template and keeps the photo', () {
    final template = templateById('coastal-post').design.copyWith(photoHash: () => 'one');
    final styled = template.copyWith(caption: 'Mine', frame: FrameStyle.minimal, paper: const Color(0xFFA8B99D));
    editor
      ..commit(styled.withEffect(PhotoEffect.dusk).copyWith(quarterTurns: 1, flipH: true, photoScale: 2))
      ..restorePhoto();
    expect(editor.design, styled);
    editor.undo();
    expect((editor.design.effect, editor.design.quarterTurns), (PhotoEffect.dusk, 1));
    editor.resetDesign();
    expect(editor.design, template);
    editor.undo();
    expect(editor.design.caption, 'Mine');
  });

  test('undoing Replace brings back the old photo, its edits and its date', () {
    editor
      ..commit(bright(120))
      ..replacePhoto(photo: 'two', takenAt: DateTime(2020));
    expect((editor.design.photoHash, brightness()), ('two', 100));
    editor.undo();
    expect((editor.design.photoHash, brightness()), ('one', 120));
    expect(container.read(stampDraftProvider).takenAt, DateTime(2026, 5, 1));
    editor.redo();
    expect((editor.design.photoHash, container.read(stampDraftProvider).takenAt), ('two', DateTime(2020)));
  });

  test('rotating a panned photo leaves no gap in Fill', () {
    for (final shape in StampShape.values) {
      for (final photo in const [Size(4000, 3000), Size(1000, 4000), Size(500, 500)]) {
        final window = StampGeometry.of(StampDesign(shape: shape)).photo;
        var d = StampDesign(shape: shape, photoScale: 1.4);
        d = d.copyWith(photoOffset: panPhoto(d, window, photo, const Offset(900, -900)));
        for (var turn = 0; turn < 4; turn++) {
          final rect = placePhoto(d.copyWith(quarterTurns: turn), window, photo).rect.inflate(.001);
          expect(rect.contains(window.topLeft) && rect.contains(window.bottomRight), isTrue, reason: '$shape $turn');
        }
      }
    }
  });

  group('Cycle caption', () {
    List<String> cycle(int times) => [
          for (var i = 0; i < times; i++) (editor..cycleCaption()).design.caption,
        ];
    final own = templateById('coastal-post').design.caption;

    test('template caption → stamp name → location', () {
      drafts.open(Stamp(
        id: 'a',
        number: 7,
        name: 'Amalfi Steps',
        date: DateTime(2026),
        location: 'Positano, Italy',
        design: templateById('coastal-post').design.copyWith(photoHash: () => 'one'),
        createdAt: DateTime(2026),
        updatedAt: DateTime(2026),
      ));
      final alternate = templateById('coastal-post').alternateCaption;
      expect(cycle(alternate == null ? 3 : 4), [?alternate, 'AMALFI STEPS', 'POSITANO, ITALY', own]);
      editor.undo();
      expect(editor.design.caption, 'POSITANO, ITALY');
    });

    test('blanks are skipped, and a typed caption is followed by the first', () {
      editor.commit(editor.design.copyWith(caption: 'typed'));
      final first = cycle(1).single;
      final all = cycle(4);
      expect(first, own);
      expect(all, everyElement(isNotEmpty));
      expect(all, contains(own));
    });

    test('a long name is cut to 40 characters, never through an emoji', () {
      drafts.open(Stamp(
        id: 'a',
        number: 7,
        name: '${'x' * 39}👨‍👩‍👧 family',
        date: DateTime(2026),
        design: templateById('coastal-post').design,
        createdAt: DateTime(2026),
        updatedAt: DateTime(2026),
      ));
      expect(cycle(3), contains('${'X' * 39}👨‍👩‍👧'));
    });
  });

  test('undo leaves what was filled in for saving, and a chosen date outlives a new photo', () {
    editor.commit(bright(110));
    final form = SaveForm(name: 'Lake Days', date: DateTime(2020, 2, 3));
    drafts.fill(form);
    editor.undo();
    expect((brightness(), container.read(stampDraftProvider).form), (100, form));
    editor.replacePhoto(photo: 'two', takenAt: DateTime(2026, 6, 1));
    expect(container.read(stampDraftProvider).date, DateTime(2020, 2, 3));
  });

  test('without a chosen date the stamp takes the new photo\'s', () {
    editor.replacePhoto(photo: 'two', takenAt: DateTime(2026, 6, 1, 15));
    expect(container.read(stampDraftProvider).date, DateTime(2026, 6, 1));
  });
}
