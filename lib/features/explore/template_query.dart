import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/settings_store.dart';
import '../../premium/premium_controller.dart';
import '../../stamp/template_catalog.dart';

export '../../premium/premium_controller.dart' show isPremiumProvider;

/// Explore's search and filters. Home sets it before opening Explore.
class TemplateQueryController extends Notifier<TemplateQuery> {
  @override
  TemplateQuery build() => const TemplateQuery();

  void set(TemplateQuery query) => state = query;
}

final templateQueryProvider =
    NotifierProvider<TemplateQueryController, TemplateQuery>(TemplateQueryController.new);

/// The template chosen for the next stamp, or null if nobody picked one.
class SelectedTemplate extends Notifier<String?> {
  @override
  String? build() => null;

  void select(String? id) => state = id;
}

final selectedTemplateProvider = NotifierProvider<SelectedTemplate, String?>(SelectedTemplate.new);

/// The same, unless it needs Premium and that has ended since.
final nextTemplateProvider = Provider<String?>((ref) {
  final id = ref.watch(selectedTemplateProvider);
  return id != null && templateById(id).premium && !ref.watch(isPremiumProvider) ? null : id;
});

class FavouriteTemplates extends Notifier<Set<String>> {
  @override
  Set<String> build() => ref.watch(settingsProvider.select((s) => s.favouriteTemplates));

  /// Returns whether the template is a favourite now.
  bool toggle(String id) {
    final add = !state.contains(id);
    ref.read(settingsProvider).favouriteTemplates = add ? {...state, id} : state.difference({id});
    return add;
  }
}

final favouriteTemplatesProvider =
    NotifierProvider<FavouriteTemplates, Set<String>>(FavouriteTemplates.new);
