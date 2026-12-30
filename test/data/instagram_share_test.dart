import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:postmark/core/config.dart';
import 'package:postmark/data/instagram_share.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  const channel = MethodChannel('postmark/instagram');
  const instagram = DeviceInstagramShare('123');
  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  test('the story carries the App ID, the post does not need it', () async {
    final calls = <MethodCall>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call);
      return call.method == 'installed' ? true : null;
    });
    expect(await instagram.isInstalled(), isTrue);
    await instagram.shareStory(File('a.jpg'));
    await instagram.sharePost(File('b.jpg'));
    expect([for (final c in calls) (c.method, '${c.arguments}')], [
      ('installed', 'null'),
      ('story', '{path: a.jpg, appId: 123}'),
      ('post', '{path: b.jpg}'),
    ]);
  });

  test('a refusal reaches the caller', () async {
    messenger.setMockMethodCallHandler(channel, (_) async => throw PlatformException(code: 'refused'));
    await expectLater(instagram.sharePost(File('a.jpg')), throwsA(isA<PlatformException>()));
  });

  test('Story stays off until there is an App ID', () => expect(metaAppId, isEmpty));
}
