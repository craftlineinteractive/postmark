import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../stamp/stamp_design.dart';
import '../../stamp/template_catalog.dart';
import '../create/stamp_draft.dart';

/// What can be undone and redone, the newest last.
@immutable
class EditHistory {
  const EditHistory({this.past = const [], this.future = const []});

  final List<StampDraft> past, future;
}

/// Every change made in the editor goes through here, so that it can be undone.
class EditorController extends Notifier<EditHistory> {
  static const _steps = 50;
  static const _longestCaption = 40;

  /// The stamp as it was before the drag that is going on.
  StampDraft? _before;

  @override
  EditHistory build() => const EditHistory();

  StampDraftController get _drafts => ref.read(stampDraftProvider.notifier);
  StampDraft get _now => ref.read(stampDraftProvider);

  StampDesign get design => _now.design;
  bool get canUndo => state.past.isNotEmpty;
  bool get canRedo => state.future.isNotEmpty;

  /// Shows a change while a finger is still moving. [commit] or [settle] ends it.
  void preview(StampDesign d) {
    _before ??= _now;
    _drafts.update(d);
  }

  /// Makes a change, or ends a drag. Either is one step.
  void commit(StampDesign d) => _step(() => _drafts.update(d));

  /// [preview] and [commit] for changes that can come faster than the screen
  /// rebuilds.
  void adjust(StampDesign Function(StampDesign design) change) => preview(change(design));
  void edit(StampDesign Function(StampDesign design) change) => commit(change(design));

  /// Ends a drag where it is.
  void settle() => commit(design);

  void _step(VoidCallback change) {
    final before = _before ?? _now;
    _before = null;
    change();
    if (before.design == design) return;
    final past = [...state.past, before];
    state = EditHistory(past: past.length > _steps ? past.sublist(1) : past);
  }

  void undo() {
    settle();
    if (!canUndo) return;
    final now = _now;
    final past = [...state.past];
    _drafts.restore(past.removeLast());
    state = EditHistory(past: past, future: [...state.future, now]);
  }

  void redo() {
    settle();
    if (!canRedo) return;
    final now = _now;
    final future = [...state.future];
    _drafts.restore(future.removeLast());
    state = EditHistory(past: [...state.past, now], future: future);
  }

  void replacePhoto({required String photo, required DateTime takenAt}) =>
      _step(() => _drafts.replacePhoto(photo: photo, takenAt: takenAt));

  void restorePhoto() => edit((d) => d.withoutPhotoEdits());

  /// Back to the template's look. The photo, shape and size stay.
  void resetDesign() => edit((d) => d.withoutPhotoEdits().withStyleOf(templateById(d.templateId).design));

  /// The template's caption, the stamp's name, its location, and round again.
  void cycleCaption() {
    final template = templateById(design.templateId);
    final stamp = _now.original;
    String shout(String text) => text.trim().toUpperCase().characters.take(_longestCaption).string;
    final captions = {
      template.design.caption,
      ?template.alternateCaption,
      shout(stamp?.name ?? template.name),
      shout(stamp?.location ?? ''),
    }.where((c) => c.isNotEmpty).toList();
    // A caption the user typed is not in the list, so the first one follows.
    edit((d) => d.copyWith(caption: captions[(captions.indexOf(d.caption) + 1) % captions.length]));
  }
}

/// Lives as long as the editor is open.
final editorControllerProvider =
    NotifierProvider.autoDispose<EditorController, EditHistory>(EditorController.new);
