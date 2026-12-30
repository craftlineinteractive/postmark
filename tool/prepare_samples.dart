// Writes the sample photos from the mockups: dart run tool/prepare_samples.dart
import 'dart:io';
import 'dart:isolate';

import 'package:image/image.dart' as img;

const _sources = {
  'splash_back': 'splash_screen/images/image_1',
  'splash_front': 'splash_screen/images/image_2',
  'mountain_lake': 'explore_templates/images/image_1',
  'amalfi_steps': 'explore_templates/images/image_2',
  'cafe_table': 'explore_templates/images/image_3',
  'floral_bouquet': 'explore_templates/images/image_4',
  'pastel_street': 'explore_templates/images/image_5',
  'friends_pier': 'explore_templates/images/image_6',
  'coastal_terrace': 'explore_templates/images/image_7',
  'eucalyptus': 'explore_templates/images/image_8',
  'garden_dinner': 'explore_templates/images/image_9',
  'meadow_trail': 'explore_templates/images/image_10',
};

Future<void> main() async {
  Directory('assets/samples').createSync(recursive: true);
  await Future.wait(_sources.entries.map((e) => Isolate.run(() => _write(e.key, e.value))));
}

void _write(String name, String source) {
  final photo = img.decodePng(File('postmark_mockups/$source.png').readAsBytesSync())!;
  final small = photo.width >= photo.height
      ? img.copyResize(photo, width: 1080, interpolation: img.Interpolation.average)
      : img.copyResize(photo, height: 1080, interpolation: img.Interpolation.average);
  File('assets/samples/$name.jpg').writeAsBytesSync(img.encodeJpg(small, quality: 85));
}
