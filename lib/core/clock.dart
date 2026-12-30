import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Now. Tests set their own.
final clockProvider = Provider<DateTime Function()>((_) => DateTime.now);
