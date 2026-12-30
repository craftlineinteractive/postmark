import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('text on screen comes from the strings file, never glued together', () {
    // Stamp artwork and the sample data keep the words they were designed with.
    final screens = Directory('lib').listSync(recursive: true).whereType<File>().where((f) {
      final path = f.path.replaceAll(r'\', '/');
      return path.endsWith('.dart') &&
          !path.contains('/l10n/') &&
          !path.contains('/stamp/') &&
          !path.endsWith('/fixtures.dart');
    });
    final glued = RegExp(r"""'[^']*\$[^']*( · |[A-Za-z]\})[^']*\$[^']*'|' · '|'NEW|\(Copy\)|'\$label """);
    final found = [
      for (final file in screens)
        for (final (i, line) in file.readAsLinesSync().indexed)
          if (glued.hasMatch(line) && line.contains(RegExp(r" · |'NEW|\(Copy\)|\$label "))) '${file.path}:${i + 1}',
    ];
    expect(found, isEmpty);
    expect(File('lib/data/fixtures.dart').readAsStringSync(), isNot(contains('(Copy)')));
  });
}
