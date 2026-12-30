import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/widgets/pm_overlays.dart';
import '../../data/media_store.dart';
import '../../data/photo_import.dart';
import '../../data/photo_library.dart';
import '../../l10n/l10n.dart';

/// Opens Android's photo picker. Null when nothing was chosen, or when the
/// file is not a picture, after saying so.
Future<LibraryPhoto?> pickPhoto(BuildContext context, WidgetRef ref) =>
    _orExplain(context, ref.read(photoLibraryProvider).pickWithSystemPicker);

/// Copies [photo] into the app. Null when that failed, after saying why.
Future<String?> importPhoto(BuildContext context, WidgetRef ref, LibraryPhoto photo) =>
    _orExplain(context, () => ref.read(importPhotoProvider)(photo));

/// Both together.
Future<({String photo, DateTime takenAt})?> pickAndImport(BuildContext context, WidgetRef ref) async {
  final picked = await pickPhoto(context, ref);
  if (picked == null || !context.mounted) return null;
  final photo = await importPhoto(context, ref, picked);
  return photo == null ? null : (photo: photo, takenAt: picked.takenAt);
}

Future<T?> _orExplain<T>(BuildContext context, Future<T?> Function() work) async {
  final l = context.l10n;
  try {
    return await work();
  } catch (e) {
    final message = e is PhotoImportException ? l.photoNotOpened : l.noRoomForPhoto;
    if (context.mounted) showPmToast(context, message, bottom: 200);
    return null;
  }
}
