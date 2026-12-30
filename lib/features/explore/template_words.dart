import '../../l10n/app_localizations.dart';
import '../../stamp/template_catalog.dart';

/// The catalogue keeps its English words, because filters and saved stamps rely
/// on them. These show them in the reader's language: "Travel / Modern" too.
String templateWord(AppLocalizations l, String english) =>
    english.split(' / ').map((word) => _word(l, word)).join(' / ');

String _word(AppLocalizations l, String english) => switch (english) {
      'All' => l.filterAll,
      'Vintage' => l.styleVintage,
      'Travel' => l.styleTravel,
      'Floral' => l.styleFloral,
      'Minimal' => l.styleMinimal,
      'Artistic' => l.styleArtistic,
      'Memories' => l.styleMemories,
      'Cute' => l.styleCute,
      'Special Moments' => l.styleSpecialMoments,
      'Nature' => l.styleNature,
      'Decorative' => l.styleDecorative,
      'Modern' => l.styleModern,
      'Warm' => l.styleWarm,
      'Editorial' => l.styleEditorial,
      'Clean' => l.styleClean,
      'Portrait' => l.shapePortrait,
      'Landscape' => l.shapeLandscape,
      'Square' => l.shapeSquare,
      'Circle' => l.shapeCircle,
      'Rectangular' => l.shapeRectangular,
      'Vertical' => l.orientationVertical,
      'Horizontal' => l.orientationHorizontal,
      'Framed' => l.layoutFramed,
      'Full-frame' => l.layoutFullFrame,
      'Double-frame' => l.layoutDoubleFrame,
      'Perforated' => l.borderPerforated,
      'Perforated border' => l.featureBorder,
      'Postmark decoration' => l.featurePostmark,
      'Custom date' => l.featureDate,
      'Editable text' => l.featureText,
      'Photo replacement' => l.featurePhoto,
      'Serif caption' => l.featureSerif,
      'Travel typography' => l.featureTravelType,
      'Atelier typography' => l.featureAtelierType,
      'Popular' => l.sortPopular,
      'Newest' => l.sortNewest,
      'Recently Added' => l.sortRecentlyAdded,
      _ => english,
    };

String templateDescription(AppLocalizations l, StampTemplate template) => switch (template.id) {
      'sunday-memories' => l.aboutSundayMemories,
      'somewhere-beautiful' => l.aboutSomewhereBeautiful,
      'little-blooms' => l.aboutLittleBlooms,
      'modern-moments' => l.aboutModernMoments,
      'dear-summer' => l.aboutDearSummer,
      'golden-hour' => l.aboutGoldenHour,
      'pressed-linen' => l.aboutPressedLinen,
      'evening-toast' => l.aboutEveningToast,
      'wildflower-post' => l.aboutWildflowerPost,
      'somewhere-new' => l.aboutSomewhereNew,
      'vintage-air' => l.aboutVintageAir,
      'coastal-post' => l.aboutCoastalPost,
      'botanical' => l.aboutBotanical,
      'clean-frame' => l.aboutCleanFrame,
      'atelier' => l.aboutAtelier,
      'keepsake' => l.aboutKeepsake,
      _ => template.description,
    };
