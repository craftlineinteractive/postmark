import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../stamp/stamp_design.dart';
import 'database.dart';
import 'repositories.dart';

/// The screens of a stamp in the making, each at `/create/<name>`.
enum CreateStep { review, format, editor, save }

/// What the user filled in on Save Stamp. Null is not touched yet, and follows
/// the template, the photo or the stamp being edited.
@immutable
class SaveForm {
  const SaveForm({this.name, this.location, this.date, this.album});

  factory SaveForm.fromJson(Map<String, dynamic> json) => SaveForm(
        name: json['name'] as String?,
        location: json['location'] as String?,
        date: json['date'] == null ? null : const DayConverter().fromSql(json['date'] as String),
        album: json.containsKey('album') ? (id: json['album'] as String?) : null,
      );

  final String? name, location;
  final DateTime? date;

  /// The chosen album; its id is null for Unsorted.
  final ({String? id})? album;

  Map<String, dynamic> toJson() => {
        'name': ?name,
        'location': ?location,
        if (date case final day?) 'date': const DayConverter().toSql(day),
        if (album case (:final id)) 'album': id,
      };

  @override
  bool operator ==(Object other) =>
      other is SaveForm &&
      (other.name, other.location, other.date, other.album) == (name, location, date, album);

  @override
  int get hashCode => Object.hash(name, location, date, album);
}

/// An unfinished stamp as it is kept on the phone.
@immutable
class SavedDraft {
  const SavedDraft({
    required this.design,
    required this.step,
    required this.takenAt,
    this.editingStampId,
    this.form = const SaveForm(),
  });

  final StampDesign design;

  /// The screen it was left on.
  final CreateStep step;
  final DateTime takenAt;

  /// The saved stamp being changed; null for a new one.
  final String? editingStampId;
  final SaveForm form;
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
      form: row.form == null ? const SaveForm() : SaveForm.fromJson(jsonDecode(row.form!) as Map<String, dynamic>),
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
        form: jsonEncode(draft.form.toJson()),
      ));

  @override
  Future<void> clear() => _db.delete(_db.drafts).go();
}

final draftStoreProvider = Provider<DraftStore>((ref) => DriftDraftStore(ref.watch(databaseProvider)));
