// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Postmark';

  @override
  String get brandName => 'POSTMARK';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get close => 'Close';

  @override
  String get back => 'Back';

  @override
  String get premium => 'Premium';

  @override
  String get navHome => 'Home';

  @override
  String get navExplore => 'Explore';

  @override
  String get navCreate => 'Create';

  @override
  String get navCollection => 'Collection';

  @override
  String get navSettings => 'Settings';

  @override
  String get createNewStamp => 'Create new stamp';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get skip => 'Skip';

  @override
  String get continueLabel => 'Continue';

  @override
  String get getStarted => 'Get Started';

  @override
  String get tagline => 'Make moments memorable.';

  @override
  String get preparingMemories => 'Preparing your memories';

  @override
  String onboardingStep(int step, int total) {
    return 'Slide $step of $total';
  }

  @override
  String get onboarding1Title => 'Your photos,\nreimagined as stamps.';

  @override
  String get onboarding1Body =>
      'Turn your favourite moments into beautiful little keepsakes. Create personalised stamps with styles that feel uniquely yours.';

  @override
  String get onboarding2Title => 'Little moments.\nBeautifully collected.';

  @override
  String get onboarding2Body =>
      'Create your own albums, organise your favourite stamps and build a collection filled with memories worth keeping.';

  @override
  String get onboarding3Title => 'Your memories,\nalways yours.';

  @override
  String get onboarding3Body =>
      'Your stamps stay on your device. Back up your collection to Google Drive and restore it whenever you need.';

  @override
  String get travelCollection => 'Travel Collection';

  @override
  String get momentsAndPlaces => 'Moments & Places';

  @override
  String memoriesCount(String n) {
    return '$n memories';
  }

  @override
  String get travels => 'Travels';

  @override
  String get family => 'Family';

  @override
  String get moments => 'Moments';

  @override
  String get privateAlbum => 'Private Album';

  @override
  String get onDevice => 'On Device';

  @override
  String get backup => 'Backup';

  @override
  String get restore => 'Restore';

  @override
  String get storedOnDevice =>
      'Stored on your device. Backed up when you choose.';

  @override
  String get yourMemoryStudio => 'Your memory studio';

  @override
  String get homeTitle => 'Make something memorable.';

  @override
  String get homeSubtitle => 'Turn favourite photos into collectible stamps.';

  @override
  String get nextMemoryAwaits => 'Your next memory awaits.';

  @override
  String get createStamp => 'Create Stamp';

  @override
  String get exploreTemplates => 'Explore templates';

  @override
  String get findYourStyle => 'Find your style';

  @override
  String get seeAll => 'See all';

  @override
  String get viewAll => 'View all';

  @override
  String get yourCollection => 'Your collection';

  @override
  String get memoriesWillLiveHere => 'Your memories will live here.';

  @override
  String get createCollection => 'Create collection';

  @override
  String get styleVintage => 'Vintage';

  @override
  String get styleTravel => 'Travel';

  @override
  String get styleFloral => 'Floral';

  @override
  String get styleMinimal => 'Minimal';

  @override
  String albumCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n albums',
      one: '1 album',
    );
    return '$_temp0';
  }

  @override
  String stampCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n stamps',
      one: '1 stamp',
    );
    return '$_temp0';
  }

  @override
  String unsortedStampCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n unsorted stamps',
      one: '1 unsorted stamp',
    );
    return '$_temp0';
  }

  @override
  String albumsAndStamps(String albums, String stamps) {
    return '$albums · $stamps';
  }
}
