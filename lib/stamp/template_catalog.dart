import 'dart:ui';

import 'stamp_design.dart';

class TemplateSpecs {
  const TemplateSpecs({
    required this.format,
    required this.orientation,
    this.shape = 'Rectangular',
    required this.layout,
    required this.style,
    this.border = 'Perforated',
  });

  final String format, orientation, shape, layout, style, border;
}

/// How the small Explore card is drawn. It is simpler than the stamp itself.
class TemplateCardArt {
  const TemplateCardArt({
    required this.sampleAsset,
    this.photoAspect = 3 / 4,
    this.topLeft,
    this.topRight,
    this.bottomLeft,
    this.bottomRight,
    this.paper = _white,
    this.border = _line,
    this.photoBorder,
    this.photoBorderWidth = 1,
    this.photoPadding = 0,
    this.photoMat = _white,
    this.padding = 10,
    this.dashed = false,
    this.footerRule = false,
    this.serifCaption = false,
    this.italicCaption = false,
    this.leftColor = _muted,
    this.rightColor = _muted,
    this.dot,
    this.dotSize = 6,
  });

  final String sampleAsset;
  final double photoAspect;
  final String? topLeft, topRight, bottomLeft, bottomRight;
  final Color paper, border, photoMat, leftColor, rightColor;
  final Color? photoBorder;
  final double photoBorderWidth, photoPadding, padding, dotSize;
  final bool dashed, footerRule;

  /// The caption is [topLeft] if there is one, else [bottomLeft].
  final bool serifCaption, italicCaption;

  /// Shown at the first free right-hand corner.
  final Color? dot;
}

class StampTemplate {
  const StampTemplate({
    required this.id,
    required this.name,
    required this.category,
    required this.collectionLabel,
    required this.description,
    this.premium = false,
    this.fresh = false,
    required this.style,
    required this.format,
    required this.tags,
    required this.features,
    required this.specs,
    required this.sampleAsset,
    required this.sampleTopRight,
    this.alternateAsset,
    this.alternateCaption,
    this.alternateTopRight,
    required this.card,
    required this.design,
  });

  final String id, name, category, collectionLabel, description;
  final bool premium, fresh;
  final String style, format;
  final List<String> tags, features;
  final TemplateSpecs specs;
  final String sampleAsset;

  /// Shown in previews where a saved stamp shows its own number.
  final String sampleTopRight;
  final String? alternateAsset, alternateCaption, alternateTopRight;
  final TemplateCardArt card;
  final StampDesign design;
}

/// What Explore is currently showing. Filters combine with AND.
class TemplateQuery {
  const TemplateQuery({
    this.text = '',
    this.category = 'All',
    this.access = 'All',
    this.format = 'All',
    this.style = 'All',
    this.sort = 'Popular',
  });

  final String text, category, access, format, style, sort;

  TemplateQuery copyWith({
    String? text,
    String? category,
    String? access,
    String? format,
    String? style,
    String? sort,
  }) => TemplateQuery(
    text: text ?? this.text,
    category: category ?? this.category,
    access: access ?? this.access,
    format: format ?? this.format,
    style: style ?? this.style,
    sort: sort ?? this.sort,
  );

  List<StampTemplate> apply(List<StampTemplate> all) {
    final words = text.trim().toLowerCase();
    final group = category.toLowerCase();
    final found = [
      for (final t in all)
        if ((category == 'All' || t.category.toLowerCase() == group || t.tags.contains(group)) &&
            (access == 'All' || (access == 'Premium') == t.premium) &&
            (format == 'All' || t.format == format) &&
            (style == 'All' || t.style == style) &&
            (words.isEmpty ||
                [t.name, t.category, t.tags.join(' ')].any((s) => s.toLowerCase().contains(words))))
          t,
    ];
    return sort == 'Popular' ? found : found.reversed.toList();
  }
}

/// The template with this id, or the first one if it no longer exists.
StampTemplate templateById(String id) =>
    templateCatalog.firstWhere((t) => t.id == id, orElse: () => templateCatalog.first);

const _white = Color(0xFFFFFFFF);
const _ivory = Color(0xFFFCFBF8);
const _blush = Color(0xFFFFF0EB);
const _mint = Color(0xFFF0F5EE);
const _cream = Color(0xFFFBF6E6);
const _line = Color(0xFFECE9E3);
const _ink = Color(0xFF282522);
const _muted = Color(0xFF77736E);
const _primary = Color(0xFFC2503D);
const _primary40 = Color(0x66C2503D);
const _coral = Color(0xFFE98270);
const _peach = Color(0xFFF5C3A8);
const _peach70 = Color(0xB3F5C3A8);
const _peach80 = Color(0xCCF5C3A8);
const _sage = Color(0xFFA8B99D);
const _sage70 = Color(0xB3A8B99D);
const _sage80 = Color(0xCCA8B99D);
const _butter = Color(0xFFF0D995);
const _butter80 = Color(0xCCF0D995);

const _perforated = 'Perforated border';
const _postmark = 'Postmark decoration';
const _date = 'Custom date';
const _text = 'Editable text';
const _photo = 'Photo replacement';
const _sunday = [_perforated, 'Serif caption', _date, _photo];

/// Every template, in the order Explore lists them by default.
const templateCatalog = <StampTemplate>[
  StampTemplate(
    id: 'sunday-memories',
    name: 'Sunday Memories',
    category: 'Vintage',
    collectionLabel: 'VINTAGE COLLECTION',
    description: 'Warm weekend mornings, sunlit café tables, and quiet timeless framing.',
    style: 'Vintage',
    format: 'Portrait',
    tags: ['vintage', 'street', 'coffee', 'classic', 'postage'],
    features: _sunday,
    specs: TemplateSpecs(
      format: 'Portrait',
      orientation: 'Vertical',
      layout: 'Framed',
      style: 'Vintage / Warm',
    ),
    sampleAsset: 'assets/samples/cafe_table.jpg',
    sampleTopRight: 'NO. 01',
    card: TemplateCardArt(
      sampleAsset: 'assets/samples/cafe_table.jpg',
      paper: _ivory,
      photoBorder: _butter,
      photoPadding: 4,
      bottomLeft: 'Sunday',
      bottomRight: 'NO. 01',
      serifCaption: true,
      italicCaption: true,
      photoAspect: 1,
    ),
    design: StampDesign(
      templateId: 'sunday-memories',
      rule: _butter80,
      dot: _butter,
      topLeft: 'VINTAGE',
      caption: 'SUNDAY MORNINGS',
      dateMark: 'SEPT 2026 • ARCHIVE',
    ),
  ),
  StampTemplate(
    id: 'somewhere-beautiful',
    name: 'Somewhere Beautiful',
    category: 'Travel',
    collectionLabel: 'TRAVEL COLLECTION',
    description: 'Made for the places, journeys and moments you never want to forget.',
    premium: true,
    style: 'Decorative',
    format: 'Landscape',
    tags: ['travel', 'mountain', 'lake', 'nature', 'postmark'],
    features: [_perforated, 'Travel typography', _postmark, _date, _text, _photo],
    specs: TemplateSpecs(
      format: 'Portrait',
      orientation: 'Vertical',
      layout: 'Full-frame',
      style: 'Travel / Editorial',
    ),
    sampleAsset: 'assets/samples/amalfi_steps.jpg',
    sampleTopRight: 'ISSUE NO. 024',
    alternateAsset: 'assets/samples/pastel_street.jpg',
    alternateCaption: 'SUNLIT STREETS',
    alternateTopRight: 'EDITION II',
    card: TemplateCardArt(
      sampleAsset: 'assets/samples/mountain_lake.jpg',
      photoAspect: 4 / 3,
      photoBorder: _sage,
      photoPadding: 2,
      photoMat: _ivory,
      topLeft: 'POSTAGE',
      topRight: '42¢',
      bottomLeft: 'LAKE LOUISE',
      dot: _sage,
      leftColor: _primary,
    ),
    design: StampDesign(
      templateId: 'somewhere-beautiful',
      rule: _peach80,
      dot: _coral,
      topLeft: 'POSTAGE',
      caption: 'COASTAL MEMORIES',
      dateMark: 'AUG 2026 • POSTMARK',
    ),
  ),
  StampTemplate(
    id: 'little-blooms',
    name: 'Little Blooms',
    category: 'Floral',
    collectionLabel: 'FLORAL COLLECTION',
    description: 'Fresh stems and soft light, pressed gently onto the page.',
    style: 'Decorative',
    format: 'Portrait',
    tags: ['floral', 'flowers', 'botanical', 'nature', 'cute'],
    features: _sunday,
    specs: TemplateSpecs(
      format: 'Portrait',
      orientation: 'Vertical',
      layout: 'Framed',
      style: 'Floral / Decorative',
    ),
    sampleAsset: 'assets/samples/floral_bouquet.jpg',
    sampleTopRight: 'NO. 03',
    card: TemplateCardArt(
      sampleAsset: 'assets/samples/floral_bouquet.jpg',
      paper: _ivory,
      border: _sage,
      dashed: true,
      photoBorder: _peach70,
      photoPadding: 4,
      bottomLeft: 'Botanical',
      serifCaption: true,
      dot: _sage,
      dotSize: 8,
    ),
    design: StampDesign(
      templateId: 'little-blooms',
      paper: _ivory,
      rule: _sage80,
      dot: _sage,
      topLeft: 'FLORA',
      caption: 'BOTANICAL',
      dateMark: 'MAY 2026 • GARDEN',
    ),
  ),
  StampTemplate(
    id: 'modern-moments',
    name: 'Modern Moments',
    category: 'Minimal',
    collectionLabel: 'MINIMAL COLLECTION',
    description: 'Clean lines and open space for the everyday scenes you love.',
    style: 'Minimal',
    format: 'Portrait',
    tags: ['minimal', 'modern', 'clean', 'architecture'],
    features: _sunday,
    specs: TemplateSpecs(format: 'Portrait', orientation: 'Vertical', layout: 'Framed', style: 'Minimal'),
    sampleAsset: 'assets/samples/pastel_street.jpg',
    sampleTopRight: 'NO. 04',
    card: TemplateCardArt(
      sampleAsset: 'assets/samples/pastel_street.jpg',
      photoAspect: 4 / 3,
      padding: 12,
      footerRule: true,
      bottomLeft: 'EDITION 04',
      leftColor: _ink,
      dot: _ink,
    ),
    design: StampDesign(
      templateId: 'modern-moments',
      rule: _line,
      dot: _ink,
      topLeft: 'EDITION',
      caption: 'EDITION 04',
      dateMark: 'JUNE 2026 • MODERN',
    ),
  ),
  StampTemplate(
    id: 'dear-summer',
    name: 'Dear Summer',
    category: 'Memories',
    collectionLabel: 'MEMORIES COLLECTION',
    description: 'Long days, salty hair and the friends who made them golden.',
    premium: true,
    style: 'Modern',
    format: 'Landscape',
    tags: ['memories', 'summer', 'friends', 'special moments'],
    features: _sunday,
    specs: TemplateSpecs(
      format: 'Landscape',
      orientation: 'Horizontal',
      layout: 'Framed',
      style: 'Memories / Modern',
    ),
    sampleAsset: 'assets/samples/friends_pier.jpg',
    sampleTopRight: 'MEMOIR',
    card: TemplateCardArt(
      sampleAsset: 'assets/samples/friends_pier.jpg',
      photoAspect: 4 / 3,
      paper: _blush,
      border: _peach,
      photoBorder: _white,
      photoBorderWidth: 2,
      topLeft: 'Dear Summer',
      serifCaption: true,
      italicCaption: true,
      bottomLeft: 'JULY 24',
      bottomRight: 'MEMOIR',
      leftColor: _ink,
      rightColor: _ink,
      dot: _primary,
    ),
    design: StampDesign(
      templateId: 'dear-summer',
      shape: StampShape.landscape,
      paper: _blush,
      rule: _white,
      dot: _primary,
      topLeft: 'JULY 24',
      caption: 'DEAR SUMMER',
      dateMark: 'JULY 2026 • MEMOIR',
    ),
  ),
  StampTemplate(
    id: 'golden-hour',
    name: 'Golden Hour',
    category: 'Artistic',
    collectionLabel: 'ARTISTIC COLLECTION',
    description: 'Soft evening light framed by fine editorial rules and gallery proportions.',
    premium: true,
    style: 'Artistic',
    format: 'Portrait',
    tags: ['artistic', 'sunset', 'travel', 'coastal', 'ornamental'],
    features: [_perforated, 'Atelier typography', _postmark, _text, _photo],
    specs: TemplateSpecs(
      format: 'Portrait',
      orientation: 'Vertical',
      layout: 'Double-frame',
      style: 'Artistic / Editorial',
    ),
    sampleAsset: 'assets/samples/coastal_terrace.jpg',
    sampleTopRight: 'NO. 06',
    alternateAsset: 'assets/samples/garden_dinner.jpg',
    alternateCaption: 'EVENING LIGHT',
    alternateTopRight: 'NO. 06B',
    card: TemplateCardArt(
      sampleAsset: 'assets/samples/coastal_terrace.jpg',
      border: _peach,
      photoBorder: _primary40,
      photoPadding: 4,
      photoMat: _ivory,
      bottomLeft: 'ATELIER',
      bottomRight: 'NO. 06',
      leftColor: _primary,
    ),
    design: StampDesign(
      templateId: 'golden-hour',
      rule: _peach80,
      dot: _primary,
      topLeft: 'ATELIER',
      caption: 'GOLDEN HOUR',
      dateMark: 'JULY 2026 • STUDIO',
    ),
  ),
  StampTemplate(
    id: 'pressed-linen',
    name: 'Pressed Linen',
    category: 'Nature',
    collectionLabel: 'NATURE COLLECTION',
    description: 'Quiet greens on soft linen, for slow and simple days.',
    fresh: true,
    style: 'Minimal',
    format: 'Portrait',
    tags: ['nature', 'minimal', 'botanical', 'linen', 'leaves'],
    features: _sunday,
    specs: TemplateSpecs(
      format: 'Portrait',
      orientation: 'Vertical',
      layout: 'Framed',
      style: 'Nature / Minimal',
    ),
    sampleAsset: 'assets/samples/eucalyptus.jpg',
    sampleTopRight: 'NO. 07',
    card: TemplateCardArt(
      sampleAsset: 'assets/samples/eucalyptus.jpg',
      paper: _ivory,
      photoBorder: _sage70,
      bottomLeft: 'PRESSED LINEN',
      dot: _sage,
    ),
    design: StampDesign(
      templateId: 'pressed-linen',
      paper: _ivory,
      rule: _sage70,
      dot: _sage,
      topLeft: 'NATURE',
      caption: 'PRESSED LINEN',
      dateMark: 'APR 2026 • HERBARIUM',
    ),
  ),
  StampTemplate(
    id: 'evening-toast',
    name: 'Evening Toast',
    category: 'Special Moments',
    collectionLabel: 'SPECIAL MOMENTS COLLECTION',
    description: 'Candlelit tables and raised glasses, kept for years to come.',
    premium: true,
    fresh: true,
    style: 'Modern',
    format: 'Portrait',
    tags: ['special moments', 'modern', 'celebration', 'dinner', 'party'],
    features: _sunday,
    specs: TemplateSpecs(
      format: 'Portrait',
      orientation: 'Vertical',
      layout: 'Framed',
      style: 'Special Moments / Modern',
    ),
    sampleAsset: 'assets/samples/garden_dinner.jpg',
    sampleTopRight: 'NO. 08',
    card: TemplateCardArt(
      sampleAsset: 'assets/samples/garden_dinner.jpg',
      photoBorder: _peach,
      bottomLeft: 'EVENING TOAST',
      dot: _primary,
      leftColor: _primary,
    ),
    design: StampDesign(
      templateId: 'evening-toast',
      rule: _peach,
      dot: _primary,
      topLeft: 'SOIRÉE',
      caption: 'EVENING TOAST',
      dateMark: 'SEPT 2026 • CELEBRATE',
    ),
  ),
  StampTemplate(
    id: 'wildflower-post',
    name: 'Wildflower Post',
    category: 'Nature',
    collectionLabel: 'NATURE COLLECTION',
    description: 'A walk through tall grass, sent home with love.',
    fresh: true,
    style: 'Vintage',
    format: 'Portrait',
    tags: ['nature', 'vintage', 'meadow', 'flowers', 'walk'],
    features: _sunday,
    specs: TemplateSpecs(
      format: 'Portrait',
      orientation: 'Vertical',
      layout: 'Framed',
      style: 'Nature / Vintage',
    ),
    sampleAsset: 'assets/samples/meadow_trail.jpg',
    sampleTopRight: 'NO. 09',
    card: TemplateCardArt(
      sampleAsset: 'assets/samples/meadow_trail.jpg',
      paper: _ivory,
      photoBorder: _butter,
      bottomLeft: 'Wildflower',
      serifCaption: true,
      dot: _butter,
    ),
    design: StampDesign(
      templateId: 'wildflower-post',
      paper: _ivory,
      rule: _butter,
      dot: _butter,
      topLeft: 'NATURE',
      caption: 'WILDFLOWER POST',
      dateMark: 'JUNE 2026 • MEADOW',
    ),
  ),
  StampTemplate(
    id: 'somewhere-new',
    name: 'Somewhere New',
    category: 'Travel',
    collectionLabel: 'TRAVEL COLLECTION',
    description: 'Clean alpine air, open roads, and crisp postage markings for your next trip.',
    style: 'Modern',
    format: 'Portrait',
    tags: ['travel', 'modern', 'mountain', 'lake', 'road'],
    features: [_perforated, 'Travel typography', _date, _photo],
    specs: TemplateSpecs(
      format: 'Portrait',
      orientation: 'Vertical',
      layout: 'Full-frame',
      style: 'Travel / Clean',
    ),
    sampleAsset: 'assets/samples/mountain_lake.jpg',
    sampleTopRight: '42¢',
    card: TemplateCardArt(
      sampleAsset: 'assets/samples/mountain_lake.jpg',
      border: _sage70,
      topLeft: 'TRAVEL',
      topRight: '42¢',
      bottomLeft: 'LAKE LOUISE',
      leftColor: _muted,
      dot: _sage,
    ),
    design: StampDesign(
      templateId: 'somewhere-new',
      rule: _sage80,
      dot: _sage,
      topLeft: 'POSTAGE',
      caption: 'LAKE LOUISE',
      dateMark: 'OCT 2026 • DISPATCH',
      topRight: '42¢',
    ),
  ),
  StampTemplate(
    id: 'vintage-air',
    name: 'Vintage Air',
    category: 'Vintage',
    collectionLabel: 'VINTAGE COLLECTION',
    description: 'Sun-faded tones from the golden days of air mail.',
    style: 'Vintage',
    format: 'Portrait',
    tags: ['vintage', 'air mail', 'travel post', 'sunset'],
    features: _sunday,
    specs: TemplateSpecs(format: 'Portrait', orientation: 'Vertical', layout: 'Framed', style: 'Vintage'),
    sampleAsset: 'assets/samples/coastal_terrace.jpg',
    sampleTopRight: 'NO. 11',
    card: TemplateCardArt(
      sampleAsset: 'assets/samples/coastal_terrace.jpg',
      paper: _ivory,
      photoBorder: _line,
      bottomLeft: 'VINTAGE AIR',
      dot: _butter,
    ),
    design: StampDesign(
      templateId: 'vintage-air',
      paper: _ivory,
      rule: _line,
      dot: _butter,
      topLeft: 'AIR MAIL',
      caption: 'VINTAGE AIR',
      dateMark: 'AUG 2026 • AIR MAIL',
    ),
  ),
  StampTemplate(
    id: 'coastal-post',
    name: 'Coastal Post',
    category: 'Travel',
    collectionLabel: 'TRAVEL COLLECTION',
    description: 'Bright steps, blue water and a postcard from the shore.',
    style: 'Modern',
    format: 'Portrait',
    tags: ['travel', 'modern', 'coast', 'sea', 'summer'],
    features: _sunday,
    specs: TemplateSpecs(
      format: 'Portrait',
      orientation: 'Vertical',
      layout: 'Framed',
      style: 'Travel / Modern',
    ),
    sampleAsset: 'assets/samples/amalfi_steps.jpg',
    sampleTopRight: 'NO. 12',
    card: TemplateCardArt(
      sampleAsset: 'assets/samples/amalfi_steps.jpg',
      paper: _blush,
      border: _peach,
      photoBorder: _peach,
      bottomLeft: 'COASTAL POST',
      dot: _coral,
    ),
    design: StampDesign(
      templateId: 'coastal-post',
      paper: _blush,
      rule: _peach,
      dot: _coral,
      topLeft: 'POSTAGE',
      caption: 'COASTAL POST',
      dateMark: 'AUG 2026 • SEASIDE',
    ),
  ),
  StampTemplate(
    id: 'botanical',
    name: 'Botanical',
    category: 'Floral',
    collectionLabel: 'FLORAL COLLECTION',
    description: 'A pressed-flower page for gardens, markets and bouquets.',
    style: 'Decorative',
    format: 'Portrait',
    tags: ['floral', 'decorative', 'flowers', 'garden', 'herbarium'],
    features: _sunday,
    specs: TemplateSpecs(
      format: 'Portrait',
      orientation: 'Vertical',
      layout: 'Framed',
      style: 'Floral / Decorative',
    ),
    sampleAsset: 'assets/samples/floral_bouquet.jpg',
    sampleTopRight: 'NO. 13',
    card: TemplateCardArt(
      sampleAsset: 'assets/samples/floral_bouquet.jpg',
      paper: _mint,
      border: _sage,
      photoBorder: _sage,
      bottomLeft: 'Botanical',
      serifCaption: true,
      dot: _sage,
    ),
    design: StampDesign(
      templateId: 'botanical',
      paper: _mint,
      rule: _sage,
      dot: _sage,
      topLeft: 'FLORA',
      caption: 'BOTANICAL',
      dateMark: 'MAY 2026 • HERBARIUM',
    ),
  ),
  StampTemplate(
    id: 'clean-frame',
    name: 'Clean Frame',
    category: 'Minimal',
    collectionLabel: 'MINIMAL COLLECTION',
    description: 'Just your photo, a fine line and plenty of room to breathe.',
    style: 'Minimal',
    format: 'Portrait',
    tags: ['minimal', 'clean', 'simple', 'street'],
    features: _sunday,
    specs: TemplateSpecs(format: 'Portrait', orientation: 'Vertical', layout: 'Framed', style: 'Minimal'),
    sampleAsset: 'assets/samples/pastel_street.jpg',
    sampleTopRight: 'NO. 14',
    card: TemplateCardArt(
      sampleAsset: 'assets/samples/pastel_street.jpg',
      photoAspect: 4 / 3,
      photoBorder: _line,
      bottomLeft: 'CLEAN FRAME',
      leftColor: _ink,
      dot: _ink,
    ),
    design: StampDesign(
      templateId: 'clean-frame',
      rule: _line,
      dot: _ink,
      topLeft: 'EDITION',
      caption: 'CLEAN FRAME',
      dateMark: 'JUNE 2026 • EDITION',
    ),
  ),
  StampTemplate(
    id: 'atelier',
    name: 'Atelier',
    category: 'Artistic',
    collectionLabel: 'ARTISTIC COLLECTION',
    description: 'Gallery tones and warm paper for your most striking photos.',
    premium: true,
    style: 'Artistic',
    format: 'Portrait',
    tags: ['artistic', 'gallery', 'studio', 'art'],
    features: _sunday,
    specs: TemplateSpecs(format: 'Portrait', orientation: 'Vertical', layout: 'Framed', style: 'Artistic'),
    sampleAsset: 'assets/samples/mountain_lake.jpg',
    sampleTopRight: 'NO. 15',
    card: TemplateCardArt(
      sampleAsset: 'assets/samples/mountain_lake.jpg',
      paper: _cream,
      border: _butter,
      photoBorder: _butter,
      bottomLeft: 'ATELIER',
      bottomRight: 'NO. 15',
      leftColor: _primary,
    ),
    design: StampDesign(
      templateId: 'atelier',
      paper: _cream,
      rule: _butter,
      dot: _butter,
      topLeft: 'ATELIER',
      caption: 'ATELIER',
      dateMark: 'OCT 2026 • ATELIER',
    ),
  ),
  StampTemplate(
    id: 'keepsake',
    name: 'Keepsake',
    category: 'Memories',
    collectionLabel: 'MEMORIES COLLECTION',
    description: 'For the evenings you will still be talking about next year.',
    premium: true,
    style: 'Decorative',
    format: 'Portrait',
    tags: ['memories', 'decorative', 'family', 'love'],
    features: _sunday,
    specs: TemplateSpecs(
      format: 'Portrait',
      orientation: 'Vertical',
      layout: 'Framed',
      style: 'Memories / Decorative',
    ),
    sampleAsset: 'assets/samples/garden_dinner.jpg',
    sampleTopRight: 'NO. 16',
    card: TemplateCardArt(
      sampleAsset: 'assets/samples/garden_dinner.jpg',
      paper: _blush,
      border: _coral,
      photoBorder: _coral,
      bottomLeft: 'Keepsake',
      serifCaption: true,
      italicCaption: true,
      dot: _coral,
    ),
    design: StampDesign(
      templateId: 'keepsake',
      paper: _blush,
      rule: _coral,
      dot: _coral,
      topLeft: 'KEEPSAKE',
      caption: 'KEEPSAKE',
      dateMark: 'SEPT 2026 • KEEPSAKE',
    ),
  ),
];
