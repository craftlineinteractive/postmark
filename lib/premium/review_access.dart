import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/config.dart';
import '../data/settings_store.dart';

/// The SHA-256 of the right code.
final reviewCodeHashProvider = Provider<String>((_) => reviewCodeHash);

/// Premium opened with a code, for the people at Google Play who check the
/// app. It is no purchase, and the store never hears of it.
final reviewAccessProvider = Provider<bool>((ref) => ref.watch(settingsProvider.select((s) => s.reviewAccess)));

/// Whether [code] was right, which opens Premium on this phone. Small letters,
/// spaces and dashes do not matter.
bool applyReviewCode(WidgetRef ref, String code) {
  final plain = code.toUpperCase().replaceAll(RegExp('[^A-Z0-9]'), '');
  if ('${sha256.convert(utf8.encode(plain))}' != ref.read(reviewCodeHashProvider)) return false;
  ref.read(settingsProvider).reviewAccess = true;
  return true;
}
