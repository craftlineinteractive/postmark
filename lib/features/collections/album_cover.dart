import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models.dart';
import '../../stamp/stamp_view.dart';

/// The two photos on a built-in cover, front and back.
({String front, String back}) coverPhotos(CoverStyle style) {
  final (front, back) = switch (style) {
    CoverStyle.classic => ('amalfi_steps', 'cafe_table'),
    CoverStyle.travel => ('mountain_lake', 'coastal_terrace'),
    CoverStyle.minimal => ('pastel_street', 'cafe_table'),
    CoverStyle.floral => ('floral_bouquet', 'eucalyptus'),
    CoverStyle.artistic => ('meadow_trail', 'garden_dinner'),
    CoverStyle.vintage => ('friends_pier', 'coastal_terrace'),
  };
  return (front: 'assets/samples/$front.jpg', back: 'assets/samples/$back.jpg');
}

/// The one photo that stands for an album on small cards.
ImageProvider albumPhoto(WidgetRef ref, CollectionSummary album) {
  if (album.collection.coverPhoto case final photo?) return AssetImage(photo);
  if (album.latest.firstOrNull case final stamp?) return ref.watch(imageProviderFor)(stamp.design);
  return AssetImage(coverPhotos(album.collection.coverStyle).front);
}
