import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:postmark/data/draft_store.dart';
import 'package:postmark/features/create/stamp_draft.dart';
import 'package:postmark/stamp/stamp_design.dart';

import '../support/fixtures.dart';
import '../support/harness.dart';
import '../support/memory_drafts.dart';

void main() {
  const design = StampDesign(photoHash: 'assets/samples/cafe_table.jpg', caption: 'HALF DONE');
  SavedDraft saved({CreateStep step = CreateStep.editor, String? editing}) =>
      SavedDraft(design: design, step: step, takenAt: DateTime(2026, 5, 18), editingStampId: editing);

  Future<(GoRouter, MemoryDrafts, ProviderContainer)> open(WidgetTester t, String at, [SavedDraft? draft, MemoryData? data]) async {
    final drafts = MemoryDrafts(draft);
    final router = await pumpApp(t, initial: at, overrides: [
      testDraftsProvider.overrideWithValue(drafts),
      if (data != null) memoryDataProvider.overrideWithValue(data),
    ]);
    await t.pumpAndSettle();
    return (router, drafts, ProviderScope.containerOf(t.element(find.byType(Scaffold).first)));
  }

  String path(GoRouter r) => r.state.uri.path;
  final question = find.text('Continue your draft?');
  Future<void> tap(WidgetTester t, Finder f) async {
    await t.tap(f);
    await t.pumpAndSettle();
  }

  /// Finding the draft's stamp reads a stream, which needs real time to end.
  Future<void> goOn(WidgetTester t) async {
    await tap(t, find.text('Continue'));
    await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
    await t.pumpAndSettle();
  }

  testWidgets('every way to start a stamp asks when there is a draft, and closing the question stays', (t) async {
    final data = MemoryData.sample();
    final album = (await t.runAsync(() => data.collections.watchAll().first))!.first.collection;
    for (final (at, button) in [
      ('/home', 'Create Stamp'),
      ('/home', 'Create'),
      ('/templates/sunday-memories', 'Use This Template'),
      ('/collections/${album.id}', 'Add Stamp'),
    ]) {
      final (router, drafts, _) = await open(t, at, saved(), data);
      final named = find.text(button);
      await tap(t, t.any(named) ? named.last : find.bySemanticsLabel(button).last);
      expect(question, findsOneWidget, reason: '$at $button');
      await t.tapAt(const Offset(10, 60));
      await t.pumpAndSettle();
      expect(path(router), at);
      expect(drafts.saved, isNotNull);
    }
  });

  testWidgets('no draft, no question', (t) async {
    final (router, _, _) = await open(t, '/home');
    await tap(t, find.text('Create Stamp'));
    expect(question, findsNothing);
    expect(path(router), '/create/photo');
  });

  testWidgets('Continue opens the draft where it was left', (t) async {
    final (router, _, container) = await open(t, '/home', saved(step: CreateStep.save));
    await tap(t, find.text('Create Stamp'));
    await goOn(t);
    expect(path(router), '/create/save');
    expect(container.read(stampDraftProvider).design, design);
    // Back leads to the editor with the edits, then out.
    router.pop();
    await t.pumpAndSettle();
    expect(path(router), '/create/editor');
    router.pop();
    await t.pumpAndSettle();
    expect(path(router), '/home');
  });

  testWidgets('Start new throws the draft away', (t) async {
    final (router, drafts, _) = await open(t, '/home', saved());
    await tap(t, find.text('Create Stamp'));
    expect(find.text('You have an unfinished stamp. Starting a new one deletes it.'), findsOneWidget);
    await tap(t, find.text('Start new'));
    expect(path(router), '/create/photo');
    expect(drafts.saved, isNull);
  });

  testWidgets('editing a saved stamp asks too, and a draft of that stamp goes on editing it', (t) async {
    final data = MemoryData.sample();
    final stamp = (await t.runAsync(() => data.stamps.watchIn(null).first))!.first;
    final drafts = MemoryDrafts(saved(editing: stamp.id));
    final router = await pumpApp(t, initial: '/stamps/${stamp.id}', overrides: [
      memoryDataProvider.overrideWithValue(data),
      testDraftsProvider.overrideWithValue(drafts),
    ]);
    await t.pumpAndSettle();
    await tap(t, find.text('Edit').first);
    expect(find.text('You have unsaved changes to this stamp. Starting over deletes them.'), findsOneWidget);
    await goOn(t);
    expect(path(router), '/create/editor');
    final container = ProviderScope.containerOf(t.element(find.byType(Scaffold).first));
    expect(container.read(stampDraftProvider).original?.id, stamp.id);
    expect(container.read(stampDraftProvider).design, design);
  });

  testWidgets('a draft of a deleted stamp becomes a new stamp', (t) async {
    final (router, _, container) = await open(t, '/home', saved(editing: 'gone'));
    await tap(t, find.text('Create Stamp'));
    await goOn(t);
    expect(path(router), '/create/editor');
    expect(container.read(stampDraftProvider).original, isNull);
  });

  testWidgets('Save Draft writes and says so, or says why not', (t) async {
    final (router, drafts, container) = await open(t, '/home');
    container.read(stampDraftProvider.notifier).start(photo: design.photoHash!, takenAt: DateTime(2026));
    router.push('/create/editor');
    await t.pumpAndSettle();
    drafts.saved = null;
    await t.tap(find.text('Save Draft'));
    await t.pump(const Duration(milliseconds: 300));
    expect(find.text('Draft saved locally'), findsOneWidget);
    expect(drafts.saved?.step, CreateStep.editor);
    await t.pumpAndSettle(const Duration(seconds: 1));
    drafts.fails = true;
    await t.tap(find.text('Save Draft'));
    await t.pump(const Duration(milliseconds: 300));
    expect(find.text('The draft could not be saved. Free some space and try again.'), findsOneWidget);
    await t.pumpAndSettle(const Duration(seconds: 1));
  });

  testWidgets('saving the stamp clears the draft, and the preview had its real number', (t) async {
    final (router, drafts, container) = await open(t, '/home', saved(step: CreateStep.save));
    await tap(t, find.text('Create Stamp'));
    await goOn(t);
    expect(container.read(draftNumberProvider), 56);
    await tap(t, find.text('Save Stamp').last);
    expect(path(router), startsWith('/stamps/'));
    expect(drafts.saved, isNull);
  });

  testWidgets('Retake on a continued draft opens the camera, and the new photo goes into that draft', (t) async {
    final (router, _, container) = await open(
      t,
      '/home',
      SavedDraft(
        design: design.copyWith(shape: StampShape.square, quarterTurns: 1),
        step: CreateStep.review,
        takenAt: DateTime(2026, 5, 18),
      ),
    );
    await tap(t, find.text('Create Stamp'));
    await goOn(t);
    expect(path(router), '/create/review');
    await tap(t, find.text('Retake'));
    expect(path(router), '/create/camera');
    await tap(t, find.bySemanticsLabel('Capture photo'));
    expect(path(router), '/create/review');
    final now = container.read(stampDraftProvider).design;
    expect((now.shape, now.caption, now.quarterTurns), (StampShape.square, 'HALF DONE', 0));
    // From here on it is as after any photo: Retake again, and back leaves.
    await tap(t, find.text('Retake'));
    expect(path(router), '/create/camera');
    router.pop();
    await t.pumpAndSettle();
    expect(path(router), '/home');
  });

  testWidgets('back on a continued draft leaves without opening the camera', (t) async {
    final (router, drafts, _) = await open(t, '/home', saved(step: CreateStep.review));
    await tap(t, find.text('Create Stamp'));
    await goOn(t);
    await tap(t, find.bySemanticsLabel('Back'));
    expect(path(router), '/home');
    expect(drafts.saved, isNotNull);
  });
}
