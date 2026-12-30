import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'premium_controller.dart';

/// True at once with Premium. Otherwise shows it, and says whether the user
/// has it on returning here.
Future<bool> ensurePremium(BuildContext context, WidgetRef ref) async {
  if (ref.read(isPremiumProvider)) return true;
  await context.push('/premium');
  return context.mounted && ref.read(isPremiumProvider);
}
