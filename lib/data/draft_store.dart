import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../stamp/stamp_design.dart';
import 'database.dart';
import 'repositories.dart';

/// The screens of a stamp in the making, each at `/create/<name>`.
enum CreateStep { review, format, editor, save }

/// An unfinished stamp as it is kept on the phone.
@immutable
class SavedDraft {
  const SavedDraft({required this.design, required this.step, required this.takenAt, this.editingStampId});

  final StampDesign design;

  /// The screen it was left on.
  final CreateStep step;
  final DateTime takenAt;

  /// The saved stamp being changed; null for a new one.
  final String? editingStampId;
}

/// Keeps one unfinished stamp.
abstract interface class DraftStore {
  Future<SavedDraft?> load();
  Future<void> save(SavedDraft draft);
  Future<void> clear();
}

class DriftDraftStore implements DraftStore {
  DriftDraftStore(this._db);

  final PostmarkDatabase _db;
  static const _id = 'active';

  @override
  Future<SavedDraft?> load() async {
    final row = await _db.select(_db.drafts).getSingleOrNull();
    if (row == null) return null;
    return SavedDraft(
      design: StampDesign.fromJson(jsonDecode(row.designJson) as Map<String, dynamic>),
      step: CreateStep.values.asNameMap()[row.step] ?? CreateStep.editor,
      takenAt: row.takenAt,
      editingStampId: row.editingStampId,
    );
  }

  @override
  Future<void> save(SavedDraft draft) => _db.into(_db.drafts).insertOnConflictUpdate(DraftRow(
        id: _id,
        designJson: jsonEncode(draft.design.toJson()),
        step: draft.step.name,
        editingStampId: draft.editingStampId,
        takenAt: draft.takenAt,
        updatedAt: DateTime.now(),
      ));

  @override
  Future<void> clear() => _db.delete(_db.drafts).go();
}

final draftStoreProvider = Provider<DraftStore>((ref) => DriftDraftStore(ref.watch(databaseProvider)));
