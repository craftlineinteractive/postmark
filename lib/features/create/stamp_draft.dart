import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/draft_store.dart';
import '../../data/models.dart';
import '../../data/repositories.dart';
import '../../data/settings_store.dart';
import '../../stamp/stamp_design.dart';
import '../../stamp/template_catalog.dart';

/// The stamp being made or edited, from choosing a photo to saving.
@immutable
class StampDraft {
  const StampDraft({required this.design, required this.takenAt, this.original, this.form = const SaveForm()});

  final StampDesign design;

  /// When the photo was taken. The stamp has this date until another is chosen.
  final DateTime takenAt;

  /// The saved stamp being edited; null for a new one.
  final Stamp? original;

  /// Name, place, date and album as far as they were changed.
  final SaveForm form;

  /// The day the stamp is from.
  DateTime get date => form.date ?? DateUtils.dateOnly(takenAt);

  StampDraft copyWith({StampDesign? design, SaveForm? form}) =>
      StampDraft(design: design ?? this.design, takenAt: takenAt, original: original, form: form ?? this.form);
}

/// Changes the stamp in the making and keeps a copy on the phone, so that it
/// survives the app being closed.
class StampDraftController extends Notifier<StampDraft> {
  static const _quiet = Duration(milliseconds: 800);

  CreateStep _step = CreateStep.format;
  Timer? _timer;

  /// True from the first photo until the stamp is saved or thrown away.
  bool _open = false;

  /// True once there is something worth keeping. Only looking at a saved stamp
  /// is not.
  bool _touched = false;

  /// True while the phone's copy is older than what is on screen.
  bool _unsaved = false;

  /// Writes wait for each other, so that a slow one never lands last.
  Future<void> _last = Future.value();

  @override
  StampDraft build() {
    final lifecycle = AppLifecycleListener(onHide: () {
      if (_timer?.isActive ?? false) _autoSave();
    });
    ref.onDispose(() {
      lifecycle.dispose();
      _timer?.cancel();
    });
    return StampDraft(design: templateCatalog.first.design, takenAt: DateTime.now());
  }

  void _begin(StampDraft draft, CreateStep step, {required bool touched}) {
    _timer?.cancel();
    state = draft;
    _step = step;
    _open = true;
    _touched = touched;
    _unsaved = false;
  }

  void _changed() {
    if (!_open) return;
    _touched = _unsaved = true;
    if (!ref.read(settingsProvider).autoSaveDrafts) return;
    _timer?.cancel();
    _timer = Timer(_quiet, _autoSave);
  }

  Future<void> _autoSave() async {
    try {
      await save();
    } catch (e) {
      // The next change tries again, and "Save Draft" tells what is wrong.
      debugPrint('draft: $e');
    }
  }

  Future<void> _inTurn(Future<void> Function() work) {
    final result = _last.then((_) => work());
    _last = result.then((_) {}, onError: (_) {});
    return result;
  }

  /// Writes the draft now.
  Future<void> save() => _inTurn(() async {
        if (!_open) return;
        _timer?.cancel();
        final saving = state;
        await ref.read(draftStoreProvider).save(SavedDraft(
              design: saving.design,
              step: _step,
              takenAt: saving.takenAt,
              editingStampId: saving.original?.id,
              form: saving.form,
            ));
        if (identical(state, saving)) _unsaved = false;
      });

  /// Whether the changes are on the phone, or could be put there now because
  /// auto-save is on.
  Future<bool> kept() async {
    if (!_open || !_unsaved) return true;
    if (!ref.read(settingsProvider).autoSaveDrafts) return false;
    await _autoSave();
    return !_unsaved;
  }

  /// The stamp is saved: its draft is no longer needed.
  Future<void> finish() {
    _open = false;
    _timer?.cancel();
    return _inTurn(ref.read(draftStoreProvider).clear);
  }

  /// Throws the draft away. A saved stamp being edited stays as it was.
  Future<void> discard() => finish();

  /// Goes on with a draft from the phone. [original] is the stamp it changes,
  /// if that still exists.
  void resume(SavedDraft draft, Stamp? original) => _begin(
        StampDraft(design: draft.design, takenAt: draft.takenAt, original: original, form: draft.form),
        draft.step,
        touched: true,
      );

  /// The screen that is open now.
  void at(CreateStep step) {
    if (step == _step) return;
    _step = step;
    if (_touched) _changed();
  }

  void start({
    required String photo,
    required DateTime takenAt,
    String? templateId,
    CreateStep step = CreateStep.format,
  }) {
    final template = templateById(templateId ?? templateCatalog.first.id);
    final album = ref.read(targetAlbumProvider);
    _begin(
      StampDraft(
        design: template.design.copyWith(photoHash: () => photo),
        takenAt: takenAt,
        form: SaveForm(album: album == null ? null : (id: album)),
      ),
      step,
      touched: true,
    );
    _changed();
  }

  /// Starts editing a saved stamp.
  void open(Stamp stamp) => _begin(
        StampDraft(design: stamp.design, takenAt: stamp.date, original: stamp),
        CreateStep.editor,
        touched: false,
      );

  void update(StampDesign design) {
    if (design == state.design) return;
    state = state.copyWith(design: design);
    _changed();
  }

  /// Another look for the same photo. A caption the user typed stays; the old
  /// template's own one goes.
  void applyTemplate(String id) => edit((d) {
        final styled = d.withStyleOf(templateById(id).design);
        final typed = d.caption != templateById(d.templateId).design.caption;
        return typed ? styled.copyWith(caption: d.caption) : styled;
      });

  /// What is on Save Stamp now.
  void fill(SaveForm form) {
    if (form == state.form) return;
    state = state.copyWith(form: form);
    _changed();
  }

  /// Goes back to an earlier state of the same stamp. What was filled in for
  /// saving stays, unless [form] goes back too.
  void restore(StampDraft draft, {bool form = false}) {
    state = form ? draft : draft.copyWith(form: state.form);
    _changed();
  }

  /// For changes that can come faster than the screen rebuilds.
  void edit(StampDesign Function(StampDesign design) change) => update(change(state.design));

  /// The old photo's edits go with it; everything else stays.
  void replacePhoto({required String photo, required DateTime takenAt}) {
    state = StampDraft(
      design: state.design.withoutPhotoEdits().copyWith(photoHash: () => photo),
      takenAt: takenAt,
      original: state.original,
      form: state.form,
    );
    _changed();
  }
}

final stampDraftProvider = NotifierProvider<StampDraftController, StampDraft>(StampDraftController.new);

/// The number on the stamp in the making: its own, or the next free one.
final draftNumberProvider = Provider<int>((ref) {
  final original = ref.watch(stampDraftProvider.select((d) => d.original));
  return original?.number ?? ref.watch(nextStampNumberProvider).value ?? 1;
});

/// The album whose "Add Stamp" started the new stamp, if any.
class TargetAlbum extends Notifier<String?> {
  @override
  String? build() => null;

  void set(String? id) => state = id;
}

final targetAlbumProvider = NotifierProvider<TargetAlbum, String?>(TargetAlbum.new);
