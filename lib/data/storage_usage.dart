import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Bytes the app keeps on the phone. Nothing is stored before Phase 2.
final storageUsageProvider = FutureProvider<int>((_) async => 0);
