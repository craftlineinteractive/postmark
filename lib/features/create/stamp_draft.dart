import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../stamp/stamp_design.dart';
import '../../stamp/template_catalog.dart';

/// The number shown on a stamp that has not been saved yet.
const draftNumber = 24;

/// The stamp being made or edited, from choosing a photo to saving.
@immutable
class StampDraft {
  const StampDraft({required this.design, required this.takenAt, this.stampId});

  final StampDesign design;

  /// When the photo was taken. The save form starts with this date.
  final DateTime takenAt;

  /// Set when an existing stamp is being edited.
  final String? stampId;

  StampDraft copyWith({StampDesign? design}) =>
      StampDraft(design: design ?? this.design, takenAt: takenAt, stampId: stampId);
}

class StampDraftController extends Notifier<StampDraft> {
  @override
  StampDraft build() => StampDraft(design: templateCatalog.first.design, takenAt: DateTime.now());

  void start({required String photo, required DateTime takenAt, String? templateId}) {
    final template = templateById(templateId ?? templateCatalog.first.id);
    state = StampDraft(design: template.design.copyWith(photoHash: () => photo), takenAt: takenAt);
  }

  void update(StampDesign design) => state = state.copyWith(design: design);

  /// For changes that can come faster than the screen rebuilds.
  void edit(StampDesign Function(StampDesign design) change) => update(change(state.design));

  /// The old photo's edits go with it; everything else stays.
  void replacePhoto({required String photo, required DateTime takenAt}) => state = StampDraft(
        design: state.design.withoutPhotoEdits().copyWith(photoHash: () => photo),
        takenAt: takenAt,
        stampId: state.stampId,
      );
}

final stampDraftProvider = NotifierProvider<StampDraftController, StampDraft>(StampDraftController.new);
