import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../stamp/template_catalog.dart';

/// Explore's search and filters. Home sets it before opening Explore.
class TemplateQueryController extends Notifier<TemplateQuery> {
  @override
  TemplateQuery build() => const TemplateQuery();

  void set(TemplateQuery query) => state = query;
}

final templateQueryProvider =
    NotifierProvider<TemplateQueryController, TemplateQuery>(TemplateQueryController.new);
