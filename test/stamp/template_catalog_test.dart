import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:postmark/stamp/stamp_design.dart';
import 'package:postmark/stamp/template_catalog.dart';

List<String> ids(TemplateQuery q) => [for (final t in q.apply(templateCatalog)) t.id];

void main() {
  test('catalogue: 16 unique ids, 6 premium, first is free', () {
    expect({for (final t in templateCatalog) t.id}, hasLength(16));
    expect(templateCatalog.where((t) => t.premium).map((t) => t.id), [
      'somewhere-beautiful',
      'dear-summer',
      'golden-hour',
      'evening-toast',
      'atelier',
      'keepsake',
    ]);
    expect(templateCatalog.first.id, 'sunday-memories');
    expect(templateCatalog.first.premium, isFalse);
  });

  test('every template is complete', () {
    for (final t in templateCatalog) {
      expect(t.design.templateId, t.id);
      expect(t.description, isNotEmpty, reason: t.id);
      expect(t.features, isNotEmpty, reason: t.id);
      expect(File(t.sampleAsset).existsSync(), isTrue, reason: t.sampleAsset);
      expect(File(t.card.sampleAsset).existsSync(), isTrue, reason: t.card.sampleAsset);
      expect(t.alternateAsset == null, t.alternateCaption == null, reason: t.id);
    }
    expect(templateCatalog.where((t) => t.alternateAsset != null).map((t) => t.id),
        ['somewhere-beautiful', 'golden-hour']);
    expect(templateCatalog.where((t) => t.fresh).map((t) => t.id),
        ['pressed-linen', 'evening-toast', 'wildflower-post']);
  });

  test('free templates use no premium parts', () {
    for (final t in templateCatalog.where((t) => !t.premium)) {
      expect(t.design.frame, isNot(FrameStyle.ornate), reason: t.id);
      expect(t.design.edge, isNot(EdgeStyle.scalloped), reason: t.id);
      expect(t.design.layout, isNot(StampLayout.editorial), reason: t.id);
      expect(t.design.showBotanical, isFalse, reason: t.id);
    }
  });

  test('Cute chip matches by tag', () => expect(ids(const TemplateQuery(category: 'Cute')), ['little-blooms']));

  test('filters combine', () {
    expect(ids(const TemplateQuery(category: 'Travel', access: 'Premium')), ['somewhere-beautiful', 'golden-hour']);
    expect(ids(const TemplateQuery(format: 'Landscape')), ['somewhere-beautiful', 'dear-summer']);
    expect(ids(const TemplateQuery(style: 'Artistic', access: 'Free')), isEmpty);
  });

  test('search matches name, category or tag', () {
    expect(ids(const TemplateQuery(text: '  COFFEE ')), ['sunday-memories']);
    expect(ids(const TemplateQuery(text: 'keepsake')), ['keepsake']);
  });

  test('newest first reverses the table', () {
    expect(ids(const TemplateQuery(sort: 'Newest')).first, templateCatalog.last.id);
    expect(ids(const TemplateQuery(sort: 'Recently Added')), ids(const TemplateQuery()).reversed);
  });

  test('an unknown template id falls back to the first template', () {
    expect(templateById('golden-hour').name, 'Golden Hour');
    expect(templateById('gone').id, 'sunday-memories');
  });
}
