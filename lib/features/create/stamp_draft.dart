import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models.dart';
import '../../stamp/stamp_design.dart';
import '../../stamp/template_catalog.dart';

/// The number shown on a stamp that has not been saved yet.
const draftNumber = 24;

/// The stamp being made or edited, from choosing a photo to saving.
@immutable
class StampDraft {
  const StampDraft({required this.design, required this.takenAt, this.original});

  final StampDesign design;

  /// When the photo was taken. The save form starts with this date.
  final DateTime takenAt;

  /// The saved stamp being edited; null for a new one.
  final Stamp? original;

  int get number => original?.number ?? draftNumber;

  StampDraft copyWith({StampDesign? design}) =>
      StampDraft(design: design ?? this.design, takenAt: takenAt, original: original);
}

class StampDraftController extends Notifier<StampDraft> {
  @override
  StampDraft build() => StampDraft(design: templateCatalog.first.design, takenAt: DateTime.now());

  void start({required String photo, required DateTime takenAt, String? templateId}) {
    final template = templateById(templateId ?? templateCatalog.first.id);
    state = StampDraft(design: template.design.copyWith(photoHash: () => photo), takenAt: takenAt);
  }

  /// Starts editing a saved stamp.
  void open(Stamp stamp) => state = StampDraft(design: stamp.design, takenAt: stamp.date, original: stamp);

  void update(StampDesign design) => state = state.copyWith(design: design);

  /// For changes that can come faster than the screen rebuilds.
  void edit(StampDesign Function(StampDesign design) change) => update(change(state.design));

  /// The old photo's edits go with it; everything else stays.
  void replacePhoto({required String photo, required DateTime takenAt}) => state = StampDraft(
        design: state.design.withoutPhotoEdits().copyWith(photoHash: () => photo),
        takenAt: takenAt,
        original: state.original,
      );
}

final stampDraftProvider = NotifierProvider<StampDraftController, StampDraft>(StampDraftController.new);

/// The album whose "Add Stamp" started the new stamp, if any.
class TargetAlbum extends Notifier<String?> {
  @override
  String? build() => null;

  void set(String? id) => state = id;
}

final targetAlbumProvider = NotifierProvider<TargetAlbum, String?>(TargetAlbum.new);
