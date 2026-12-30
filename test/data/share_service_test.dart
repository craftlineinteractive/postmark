import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:postmark/data/settings_store.dart';
import 'package:postmark/data/share_service.dart';

void main() {
  test('file name: "Amalfi / Steps?" → "Amalfi Steps.png"', () {
    expect(imageFileName('Amalfi / Steps?', ExportFormat.png), 'Amalfi Steps.png');
    expect(imageFileName('Amalfi / Steps?', ExportFormat.jpeg), 'Amalfi Steps.jpg');
    expect(imageFileName('  ..\\:*"<>|\n ', ExportFormat.png), 'POSTMARK.png');
    expect(imageFileName('..hidden', ExportFormat.png), 'hidden.png');
    expect(imageFileName('सूरत 🏖️ 東京', ExportFormat.png), 'सूरत 🏖️ 東京.png');
    // Phones allow 255 bytes, and one letter can take several.
    final long = imageFileName('👨‍👩‍👧' * 60, ExportFormat.png);
    expect(long.length, lessThan(200));
    expect(long.replaceAll('👨‍👩‍👧', ''), '.png');
  });

  group('on the phone', () {
    TestWidgetsFlutterBinding.ensureInitialized();
    final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    const gallery = MethodChannel('gal');
    late Directory folder;
    late DeviceShareService service;
    final calls = <MethodCall>[];

    setUp(() async {
      folder = await Directory.systemTemp.createTemp('postmark_share');
      service = DeviceShareService(() async => folder);
      calls.clear();
    });
    tearDown(() async {
      messenger.setMockMethodCallHandler(gallery, null);
      await folder.delete(recursive: true);
    });

    void answer(Object? Function(MethodCall call) reply) =>
        messenger.setMockMethodCallHandler(gallery, (call) async {
          calls.add(call);
          return reply(call);
        });

    test('only the newest picture is kept in the cache', () async {
      final first = await service.write(Uint8List(3), 'A.png');
      final second = await service.write(Uint8List(5), 'B.png');
      expect((await first.exists(), await second.length()), (false, 5));
    });

    test('saves into the POSTMARK album, and never after a refusal', () async {
      answer((c) => c.method == 'requestPermission' ? true : null);
      await service.save(File('A.png'));
      expect(calls.last.method, 'putImage');
      expect(calls.last.arguments, {'path': 'A.png', 'album': 'POSTMARK'});
      calls.clear();
      answer((_) => false);
      await expectLater(service.save(File('A.png')), throwsA(isA<GalleryException>()));
      expect([for (final c in calls) c.method], isNot(contains('putImage')));
    });

    test('refused, full and failed are told apart', () async {
      Future<GalleryProblem?> problem() async {
        try {
          await service.save(File('A.png'));
        } on GalleryException catch (e) {
          return e.problem;
        }
        return null;
      }

      answer((_) => false);
      expect(await problem(), GalleryProblem.refused);
      for (final (code, expected) in [
        ('PERMISSION_DENIED', GalleryProblem.refused),
        ('NOT_ENOUGH_SPACE', GalleryProblem.full),
        ('UNEXPECTED', GalleryProblem.failed),
      ]) {
        answer((c) => c.method == 'putImage' ? throw PlatformException(code: code) : true);
        expect(await problem(), expected);
      }
    });
  });
}
