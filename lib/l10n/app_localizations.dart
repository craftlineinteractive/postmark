import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_th.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('bn'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('ru'),
    Locale('th'),
    Locale('tr'),
    Locale('vi'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Postmark'**
  String get appTitle;

  /// No description provided for @brandName.
  ///
  /// In en, this message translates to:
  /// **'POSTMARK'**
  String get brandName;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @premium.
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get premium;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navExplore.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get navExplore;

  /// No description provided for @navCreate.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get navCreate;

  /// No description provided for @navCollection.
  ///
  /// In en, this message translates to:
  /// **'Collection'**
  String get navCollection;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @createNewStamp.
  ///
  /// In en, this message translates to:
  /// **'Create new stamp'**
  String get createNewStamp;

  /// No description provided for @percentValue.
  ///
  /// In en, this message translates to:
  /// **'{value}%'**
  String percentValue(int value);

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @tagline.
  ///
  /// In en, this message translates to:
  /// **'Make moments memorable.'**
  String get tagline;

  /// No description provided for @preparingMemories.
  ///
  /// In en, this message translates to:
  /// **'Preparing your memories'**
  String get preparingMemories;

  /// No description provided for @onboardingStep.
  ///
  /// In en, this message translates to:
  /// **'Slide {step} of {total}'**
  String onboardingStep(int step, int total);

  /// No description provided for @onboarding1Title.
  ///
  /// In en, this message translates to:
  /// **'Your photos,\nreimagined as stamps.'**
  String get onboarding1Title;

  /// No description provided for @onboarding1Body.
  ///
  /// In en, this message translates to:
  /// **'Turn your favourite moments into beautiful little keepsakes. Create personalised stamps with styles that feel uniquely yours.'**
  String get onboarding1Body;

  /// No description provided for @onboarding2Title.
  ///
  /// In en, this message translates to:
  /// **'Little moments.\nBeautifully collected.'**
  String get onboarding2Title;

  /// No description provided for @onboarding2Body.
  ///
  /// In en, this message translates to:
  /// **'Create your own albums, organise your favourite stamps and build a collection filled with memories worth keeping.'**
  String get onboarding2Body;

  /// No description provided for @onboarding3Title.
  ///
  /// In en, this message translates to:
  /// **'Your memories,\nalways yours.'**
  String get onboarding3Title;

  /// No description provided for @onboarding3Body.
  ///
  /// In en, this message translates to:
  /// **'Your stamps stay on your device. Back up your collection to Google Drive and restore it whenever you need.'**
  String get onboarding3Body;

  /// No description provided for @travelCollection.
  ///
  /// In en, this message translates to:
  /// **'Travel Collection'**
  String get travelCollection;

  /// No description provided for @momentsAndPlaces.
  ///
  /// In en, this message translates to:
  /// **'Moments & Places'**
  String get momentsAndPlaces;

  /// No description provided for @memoriesCount.
  ///
  /// In en, this message translates to:
  /// **'{n} memories'**
  String memoriesCount(String n);

  /// No description provided for @travels.
  ///
  /// In en, this message translates to:
  /// **'Travels'**
  String get travels;

  /// No description provided for @family.
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get family;

  /// No description provided for @moments.
  ///
  /// In en, this message translates to:
  /// **'Moments'**
  String get moments;

  /// No description provided for @privateAlbum.
  ///
  /// In en, this message translates to:
  /// **'Private Album'**
  String get privateAlbum;

  /// No description provided for @onDevice.
  ///
  /// In en, this message translates to:
  /// **'On Device'**
  String get onDevice;

  /// No description provided for @backup.
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get backup;

  /// No description provided for @restore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get restore;

  /// No description provided for @storedOnDevice.
  ///
  /// In en, this message translates to:
  /// **'Stored on your device. Backed up when you choose.'**
  String get storedOnDevice;

  /// No description provided for @yourMemoryStudio.
  ///
  /// In en, this message translates to:
  /// **'Your memory studio'**
  String get yourMemoryStudio;

  /// No description provided for @homeTitle.
  ///
  /// In en, this message translates to:
  /// **'Make something memorable.'**
  String get homeTitle;

  /// No description provided for @homeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Turn favourite photos into collectible stamps.'**
  String get homeSubtitle;

  /// No description provided for @nextMemoryAwaits.
  ///
  /// In en, this message translates to:
  /// **'Your next memory awaits.'**
  String get nextMemoryAwaits;

  /// No description provided for @createStamp.
  ///
  /// In en, this message translates to:
  /// **'Create Stamp'**
  String get createStamp;

  /// No description provided for @exploreTemplates.
  ///
  /// In en, this message translates to:
  /// **'Explore templates'**
  String get exploreTemplates;

  /// No description provided for @findYourStyle.
  ///
  /// In en, this message translates to:
  /// **'Find your style'**
  String get findYourStyle;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get viewAll;

  /// No description provided for @yourCollection.
  ///
  /// In en, this message translates to:
  /// **'Your collection'**
  String get yourCollection;

  /// No description provided for @memoriesWillLiveHere.
  ///
  /// In en, this message translates to:
  /// **'Your memories will live here.'**
  String get memoriesWillLiveHere;

  /// No description provided for @createCollection.
  ///
  /// In en, this message translates to:
  /// **'Create collection'**
  String get createCollection;

  /// No description provided for @styleVintage.
  ///
  /// In en, this message translates to:
  /// **'Vintage'**
  String get styleVintage;

  /// No description provided for @styleTravel.
  ///
  /// In en, this message translates to:
  /// **'Travel'**
  String get styleTravel;

  /// No description provided for @styleFloral.
  ///
  /// In en, this message translates to:
  /// **'Floral'**
  String get styleFloral;

  /// No description provided for @styleMinimal.
  ///
  /// In en, this message translates to:
  /// **'Minimal'**
  String get styleMinimal;

  /// No description provided for @albumCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 album} other{{n} albums}}'**
  String albumCount(int n);

  /// No description provided for @stampCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 stamp} other{{n} stamps}}'**
  String stampCount(int n);

  /// No description provided for @unsortedStampCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 unsorted stamp} other{{n} unsorted stamps}}'**
  String unsortedStampCount(int n);

  /// No description provided for @albumsAndStamps.
  ///
  /// In en, this message translates to:
  /// **'{albums} · {stamps}'**
  String albumsAndStamps(String albums, String stamps);

  /// No description provided for @stampLibrary.
  ///
  /// In en, this message translates to:
  /// **'The stamp library'**
  String get stampLibrary;

  /// No description provided for @exploreTitle.
  ///
  /// In en, this message translates to:
  /// **'Find your style.'**
  String get exploreTitle;

  /// No description provided for @exploreSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Beautiful designs for every little memory.'**
  String get exploreSubtitle;

  /// No description provided for @searchTemplatesHint.
  ///
  /// In en, this message translates to:
  /// **'Search stamp styles, themes...'**
  String get searchTemplatesHint;

  /// No description provided for @searchTemplatesLabel.
  ///
  /// In en, this message translates to:
  /// **'Search stamp styles, themes'**
  String get searchTemplatesLabel;

  /// No description provided for @clearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get clearSearch;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @free.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get free;

  /// No description provided for @filter.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filter;

  /// No description provided for @editorsPick.
  ///
  /// In en, this message translates to:
  /// **'Editor\'s pick'**
  String get editorsPick;

  /// No description provided for @editorsPickTitle.
  ///
  /// In en, this message translates to:
  /// **'A little piece of everywhere'**
  String get editorsPickTitle;

  /// No description provided for @editorsPickBody.
  ///
  /// In en, this message translates to:
  /// **'A beautiful travel-inspired collection.'**
  String get editorsPickBody;

  /// No description provided for @exploreCollection.
  ///
  /// In en, this message translates to:
  /// **'Explore collection'**
  String get exploreCollection;

  /// No description provided for @exploreDesigns.
  ///
  /// In en, this message translates to:
  /// **'Explore designs'**
  String get exploreDesigns;

  /// No description provided for @noStampsFound.
  ///
  /// In en, this message translates to:
  /// **'No stamps found.'**
  String get noStampsFound;

  /// No description provided for @noStampsFoundBody.
  ///
  /// In en, this message translates to:
  /// **'Try a different search or explore another style.'**
  String get noStampsFoundBody;

  /// No description provided for @freshlyAdded.
  ///
  /// In en, this message translates to:
  /// **'Freshly added'**
  String get freshlyAdded;

  /// No description provided for @freshlyAddedBody.
  ///
  /// In en, this message translates to:
  /// **'New designs for your next memory.'**
  String get freshlyAddedBody;

  /// No description provided for @newLabel.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get newLabel;

  /// No description provided for @filterAndSort.
  ///
  /// In en, this message translates to:
  /// **'Filter & Sort'**
  String get filterAndSort;

  /// No description provided for @format.
  ///
  /// In en, this message translates to:
  /// **'Format'**
  String get format;

  /// No description provided for @style.
  ///
  /// In en, this message translates to:
  /// **'Style'**
  String get style;

  /// No description provided for @sortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get sortBy;

  /// No description provided for @clearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear All'**
  String get clearAll;

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @template.
  ///
  /// In en, this message translates to:
  /// **'Template'**
  String get template;

  /// No description provided for @addToFavourites.
  ///
  /// In en, this message translates to:
  /// **'Add to favourites'**
  String get addToFavourites;

  /// No description provided for @removeFromFavourites.
  ///
  /// In en, this message translates to:
  /// **'Remove from favourites'**
  String get removeFromFavourites;

  /// No description provided for @savedToFavourites.
  ///
  /// In en, this message translates to:
  /// **'Saved to favourites'**
  String get savedToFavourites;

  /// No description provided for @removedFromFavourites.
  ///
  /// In en, this message translates to:
  /// **'Removed from favourites'**
  String get removedFromFavourites;

  /// No description provided for @shareTemplatePreview.
  ///
  /// In en, this message translates to:
  /// **'Share template preview'**
  String get shareTemplatePreview;

  /// No description provided for @designPreview.
  ///
  /// In en, this message translates to:
  /// **'Design preview'**
  String get designPreview;

  /// No description provided for @original.
  ///
  /// In en, this message translates to:
  /// **'Original'**
  String get original;

  /// No description provided for @alternate.
  ///
  /// In en, this message translates to:
  /// **'Alternate'**
  String get alternate;

  /// No description provided for @photoWillReplace.
  ///
  /// In en, this message translates to:
  /// **'Your photo will replace the sample image.'**
  String get photoWillReplace;

  /// No description provided for @specifications.
  ///
  /// In en, this message translates to:
  /// **'Specifications'**
  String get specifications;

  /// No description provided for @specOrientation.
  ///
  /// In en, this message translates to:
  /// **'Orientation'**
  String get specOrientation;

  /// No description provided for @specShape.
  ///
  /// In en, this message translates to:
  /// **'Shape'**
  String get specShape;

  /// No description provided for @specPhotoLayout.
  ///
  /// In en, this message translates to:
  /// **'Photo layout'**
  String get specPhotoLayout;

  /// No description provided for @specDesignStyle.
  ///
  /// In en, this message translates to:
  /// **'Design style'**
  String get specDesignStyle;

  /// No description provided for @specBorder.
  ///
  /// In en, this message translates to:
  /// **'Border'**
  String get specBorder;

  /// No description provided for @whatsIncluded.
  ///
  /// In en, this message translates to:
  /// **'What\'s included'**
  String get whatsIncluded;

  /// No description provided for @youMightAlsoLike.
  ///
  /// In en, this message translates to:
  /// **'You might also like'**
  String get youMightAlsoLike;

  /// No description provided for @unlockPremium.
  ///
  /// In en, this message translates to:
  /// **'Unlock Premium'**
  String get unlockPremium;

  /// No description provided for @useThisTemplate.
  ///
  /// In en, this message translates to:
  /// **'Use This Template'**
  String get useThisTemplate;

  /// No description provided for @exploreFreeTemplates.
  ///
  /// In en, this message translates to:
  /// **'Explore Free Templates'**
  String get exploreFreeTemplates;

  /// No description provided for @postmarkStudio.
  ///
  /// In en, this message translates to:
  /// **'Postmark Studio'**
  String get postmarkStudio;

  /// No description provided for @unlockAllDesigns.
  ///
  /// In en, this message translates to:
  /// **'Unlock all stamp designs'**
  String get unlockAllDesigns;

  /// No description provided for @unlockAllDesignsBody.
  ///
  /// In en, this message translates to:
  /// **'Get unlimited access to every collectible template, signature border, and curated travel edition.'**
  String get unlockAllDesignsBody;

  /// No description provided for @unlockAndUse.
  ///
  /// In en, this message translates to:
  /// **'Unlock & Use This Template'**
  String get unlockAndUse;

  /// No description provided for @planYearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get planYearly;

  /// No description provided for @planMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get planMonthly;

  /// No description provided for @planWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get planWeekly;

  /// No description provided for @pricePerYear.
  ///
  /// In en, this message translates to:
  /// **'{price} / yr'**
  String pricePerYear(String price);

  /// No description provided for @pricePerMonth.
  ///
  /// In en, this message translates to:
  /// **'{price} / mo'**
  String pricePerMonth(String price);

  /// No description provided for @pricePerWeek.
  ///
  /// In en, this message translates to:
  /// **'{price} / wk'**
  String pricePerWeek(String price);

  /// No description provided for @designCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 design} other{{n} designs}}'**
  String designCount(int n);

  /// No description provided for @newStamp.
  ///
  /// In en, this message translates to:
  /// **'New Stamp'**
  String get newStamp;

  /// No description provided for @chooseYourPhoto.
  ///
  /// In en, this message translates to:
  /// **'Choose your photo.'**
  String get chooseYourPhoto;

  /// No description provided for @chooseYourPhotoBody.
  ///
  /// In en, this message translates to:
  /// **'Pick a moment you\'d love to turn into a stamp.'**
  String get chooseYourPhotoBody;

  /// No description provided for @yourSelectedTemplate.
  ///
  /// In en, this message translates to:
  /// **'Your selected template'**
  String get yourSelectedTemplate;

  /// No description provided for @change.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get change;

  /// No description provided for @chooseFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from Gallery'**
  String get chooseFromGallery;

  /// No description provided for @selectFromPhotos.
  ///
  /// In en, this message translates to:
  /// **'Select from your photos'**
  String get selectFromPhotos;

  /// No description provided for @takeAPhoto.
  ///
  /// In en, this message translates to:
  /// **'Take a Photo'**
  String get takeAPhoto;

  /// No description provided for @captureNewMoment.
  ///
  /// In en, this message translates to:
  /// **'Capture a new moment'**
  String get captureNewMoment;

  /// No description provided for @recentPhotos.
  ///
  /// In en, this message translates to:
  /// **'Recent photos'**
  String get recentPhotos;

  /// No description provided for @recent.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get recent;

  /// No description provided for @albums.
  ///
  /// In en, this message translates to:
  /// **'Albums'**
  String get albums;

  /// No description provided for @photos.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get photos;

  /// No description provided for @screenshots.
  ///
  /// In en, this message translates to:
  /// **'Screenshots'**
  String get screenshots;

  /// No description provided for @noPhotosYet.
  ///
  /// In en, this message translates to:
  /// **'No photos yet.'**
  String get noPhotosYet;

  /// No description provided for @noPhotosYetBody.
  ///
  /// In en, this message translates to:
  /// **'Choose a photo from your device or capture a new moment.'**
  String get noPhotosYetBody;

  /// No description provided for @selectedPhoto.
  ///
  /// In en, this message translates to:
  /// **'Selected photo'**
  String get selectedPhoto;

  /// No description provided for @removeSelectedPhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove selected photo'**
  String get removeSelectedPhoto;

  /// No description provided for @photoStaysOnDevice.
  ///
  /// In en, this message translates to:
  /// **'Your photo stays on your device.'**
  String get photoStaysOnDevice;

  /// No description provided for @photoAlbums.
  ///
  /// In en, this message translates to:
  /// **'Photo albums'**
  String get photoAlbums;

  /// No description provided for @chooseMorePhotos.
  ///
  /// In en, this message translates to:
  /// **'Choose more photos'**
  String get chooseMorePhotos;

  /// No description provided for @photoSize.
  ///
  /// In en, this message translates to:
  /// **'{width} × {height} · {format}'**
  String photoSize(String width, String height, String format);

  /// No description provided for @photoCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 photo} other{{n} photos}}'**
  String photoCount(int n);

  /// No description provided for @photoTile.
  ///
  /// In en, this message translates to:
  /// **'Photo {n}'**
  String photoTile(int n);

  /// No description provided for @closeCamera.
  ///
  /// In en, this message translates to:
  /// **'Close camera'**
  String get closeCamera;

  /// No description provided for @flash.
  ///
  /// In en, this message translates to:
  /// **'Flash'**
  String get flash;

  /// No description provided for @auto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get auto;

  /// No description provided for @on.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get on;

  /// No description provided for @off.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get off;

  /// No description provided for @toggleGrid.
  ///
  /// In en, this message translates to:
  /// **'Toggle composition grid'**
  String get toggleGrid;

  /// No description provided for @moreCameraOptions.
  ///
  /// In en, this message translates to:
  /// **'More camera options'**
  String get moreCameraOptions;

  /// No description provided for @timer.
  ///
  /// In en, this message translates to:
  /// **'Timer'**
  String get timer;

  /// No description provided for @grid.
  ///
  /// In en, this message translates to:
  /// **'Grid'**
  String get grid;

  /// No description provided for @aspectRatio.
  ///
  /// In en, this message translates to:
  /// **'Aspect ratio'**
  String get aspectRatio;

  /// No description provided for @cameraSettings.
  ///
  /// In en, this message translates to:
  /// **'Camera Settings'**
  String get cameraSettings;

  /// No description provided for @cameraAccessNeeded.
  ///
  /// In en, this message translates to:
  /// **'Camera access needed'**
  String get cameraAccessNeeded;

  /// No description provided for @cameraAccessNeededBody.
  ///
  /// In en, this message translates to:
  /// **'Allow camera permission to capture a photograph for your stamp.'**
  String get cameraAccessNeededBody;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get tryAgain;

  /// No description provided for @useGallery.
  ///
  /// In en, this message translates to:
  /// **'Use Gallery'**
  String get useGallery;

  /// No description provided for @openPhotoSelection.
  ///
  /// In en, this message translates to:
  /// **'Open Photo Selection'**
  String get openPhotoSelection;

  /// No description provided for @capturePhoto.
  ///
  /// In en, this message translates to:
  /// **'Capture photo'**
  String get capturePhoto;

  /// No description provided for @switchCamera.
  ///
  /// In en, this message translates to:
  /// **'Switch front or rear camera'**
  String get switchCamera;

  /// No description provided for @photoMode.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get photoMode;

  /// No description provided for @portraitMode.
  ///
  /// In en, this message translates to:
  /// **'Portrait'**
  String get portraitMode;

  /// No description provided for @cameraFailed.
  ///
  /// In en, this message translates to:
  /// **'The photo could not be taken. Try again.'**
  String get cameraFailed;

  /// No description provided for @labelValue.
  ///
  /// In en, this message translates to:
  /// **'{label}: {value}'**
  String labelValue(String label, String value);

  /// No description provided for @retake.
  ///
  /// In en, this message translates to:
  /// **'Retake'**
  String get retake;

  /// No description provided for @editPhoto.
  ///
  /// In en, this message translates to:
  /// **'Edit Photo'**
  String get editPhoto;

  /// No description provided for @replace.
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get replace;

  /// No description provided for @replacePhoto.
  ///
  /// In en, this message translates to:
  /// **'Replace Photo'**
  String get replacePhoto;

  /// No description provided for @takeNewPhoto.
  ///
  /// In en, this message translates to:
  /// **'Take a New Photo'**
  String get takeNewPhoto;

  /// No description provided for @stampShape.
  ///
  /// In en, this message translates to:
  /// **'Stamp Shape'**
  String get stampShape;

  /// No description provided for @stampSize.
  ///
  /// In en, this message translates to:
  /// **'Stamp Size'**
  String get stampSize;

  /// No description provided for @shapePortrait.
  ///
  /// In en, this message translates to:
  /// **'Portrait'**
  String get shapePortrait;

  /// No description provided for @shapeLandscape.
  ///
  /// In en, this message translates to:
  /// **'Landscape'**
  String get shapeLandscape;

  /// No description provided for @shapeSquare.
  ///
  /// In en, this message translates to:
  /// **'Square'**
  String get shapeSquare;

  /// No description provided for @shapeCircle.
  ///
  /// In en, this message translates to:
  /// **'Circle'**
  String get shapeCircle;

  /// No description provided for @sizeSmall.
  ///
  /// In en, this message translates to:
  /// **'Small'**
  String get sizeSmall;

  /// No description provided for @sizeMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get sizeMedium;

  /// No description provided for @sizeLarge.
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get sizeLarge;

  /// No description provided for @sizeInMm.
  ///
  /// In en, this message translates to:
  /// **'{width}×{height} mm'**
  String sizeInMm(String width, String height);

  /// No description provided for @chooseAStyle.
  ///
  /// In en, this message translates to:
  /// **'Choose a Style'**
  String get chooseAStyle;

  /// No description provided for @seeAllTitle.
  ///
  /// In en, this message translates to:
  /// **'See All'**
  String get seeAllTitle;

  /// No description provided for @continueToEditor.
  ///
  /// In en, this message translates to:
  /// **'Continue to Editor'**
  String get continueToEditor;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @crop.
  ///
  /// In en, this message translates to:
  /// **'Crop'**
  String get crop;

  /// No description provided for @rotate.
  ///
  /// In en, this message translates to:
  /// **'Rotate'**
  String get rotate;

  /// No description provided for @flip.
  ///
  /// In en, this message translates to:
  /// **'Flip'**
  String get flip;

  /// No description provided for @brightness.
  ///
  /// In en, this message translates to:
  /// **'Brightness'**
  String get brightness;

  /// No description provided for @contrast.
  ///
  /// In en, this message translates to:
  /// **'Contrast'**
  String get contrast;

  /// No description provided for @saturation.
  ///
  /// In en, this message translates to:
  /// **'Saturation'**
  String get saturation;

  /// No description provided for @timerSeconds.
  ///
  /// In en, this message translates to:
  /// **'{n}s'**
  String timerSeconds(int n);

  /// No description provided for @stampSetup.
  ///
  /// In en, this message translates to:
  /// **'Stamp Setup'**
  String get stampSetup;

  /// No description provided for @makeItYours.
  ///
  /// In en, this message translates to:
  /// **'Make It Yours'**
  String get makeItYours;

  /// No description provided for @shapeYourStamp.
  ///
  /// In en, this message translates to:
  /// **'Shape your stamp.'**
  String get shapeYourStamp;

  /// No description provided for @shapeYourStampBody.
  ///
  /// In en, this message translates to:
  /// **'Choose a format that gives your memory its own character.'**
  String get shapeYourStampBody;

  /// No description provided for @livePreview.
  ///
  /// In en, this message translates to:
  /// **'Live Preview'**
  String get livePreview;

  /// No description provided for @chooseYourShape.
  ///
  /// In en, this message translates to:
  /// **'Choose your shape'**
  String get chooseYourShape;

  /// No description provided for @selectYourSize.
  ///
  /// In en, this message translates to:
  /// **'Select your size'**
  String get selectYourSize;

  /// No description provided for @customSize.
  ///
  /// In en, this message translates to:
  /// **'Custom size'**
  String get customSize;

  /// No description provided for @sizeSmallHint.
  ///
  /// In en, this message translates to:
  /// **'Compact'**
  String get sizeSmallHint;

  /// No description provided for @sizeMediumHint.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get sizeMediumHint;

  /// No description provided for @sizeLargeHint.
  ///
  /// In en, this message translates to:
  /// **'More detail'**
  String get sizeLargeHint;

  /// No description provided for @photoFraming.
  ///
  /// In en, this message translates to:
  /// **'Photo framing'**
  String get photoFraming;

  /// No description provided for @adjustPhoto.
  ///
  /// In en, this message translates to:
  /// **'Adjust photo'**
  String get adjustPhoto;

  /// No description provided for @adjustPhotoHint.
  ///
  /// In en, this message translates to:
  /// **'Drag or pinch the photo to position it'**
  String get adjustPhotoHint;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @fillFrame.
  ///
  /// In en, this message translates to:
  /// **'Fill Frame'**
  String get fillFrame;

  /// No description provided for @fillFrameHint.
  ///
  /// In en, this message translates to:
  /// **'Edge to edge'**
  String get fillFrameHint;

  /// No description provided for @fitPhoto.
  ///
  /// In en, this message translates to:
  /// **'Fit Photo'**
  String get fitPhoto;

  /// No description provided for @fitPhotoHint.
  ///
  /// In en, this message translates to:
  /// **'Full image'**
  String get fitPhotoHint;

  /// No description provided for @detailShape.
  ///
  /// In en, this message translates to:
  /// **'Shape'**
  String get detailShape;

  /// No description provided for @detailSize.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get detailSize;

  /// No description provided for @detailRatio.
  ///
  /// In en, this message translates to:
  /// **'Ratio'**
  String get detailRatio;

  /// No description provided for @detailExport.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get detailExport;

  /// No description provided for @printAndWeb.
  ///
  /// In en, this message translates to:
  /// **'Print & Web'**
  String get printAndWeb;

  /// No description provided for @templateDefaultsRestored.
  ///
  /// In en, this message translates to:
  /// **'Restored template defaults'**
  String get templateDefaultsRestored;

  /// No description provided for @premiumCustomDimensions.
  ///
  /// In en, this message translates to:
  /// **'Premium Custom Dimensions'**
  String get premiumCustomDimensions;

  /// No description provided for @customStampSize.
  ///
  /// In en, this message translates to:
  /// **'Custom stamp size'**
  String get customStampSize;

  /// No description provided for @lockRatio.
  ///
  /// In en, this message translates to:
  /// **'Lock ratio'**
  String get lockRatio;

  /// No description provided for @width.
  ///
  /// In en, this message translates to:
  /// **'Width'**
  String get width;

  /// No description provided for @height.
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get height;

  /// No description provided for @recommendedRange.
  ///
  /// In en, this message translates to:
  /// **'Recommended range: {min} – {max} {unit}.'**
  String recommendedRange(String min, String max, String unit);

  /// No description provided for @widthOutOfRange.
  ///
  /// In en, this message translates to:
  /// **'Width must be {min} – {max} {unit}.'**
  String widthOutOfRange(String min, String max, String unit);

  /// No description provided for @heightOutOfRange.
  ///
  /// In en, this message translates to:
  /// **'Height must be {min} – {max} {unit}.'**
  String heightOutOfRange(String min, String max, String unit);

  /// No description provided for @applySize.
  ///
  /// In en, this message translates to:
  /// **'Apply Size'**
  String get applySize;

  /// No description provided for @customSizeApplied.
  ///
  /// In en, this message translates to:
  /// **'Custom size applied'**
  String get customSizeApplied;

  /// No description provided for @editor.
  ///
  /// In en, this message translates to:
  /// **'Editor'**
  String get editor;

  /// No description provided for @closeEditor.
  ///
  /// In en, this message translates to:
  /// **'Close editor'**
  String get closeEditor;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo last edit'**
  String get undo;

  /// No description provided for @redo.
  ///
  /// In en, this message translates to:
  /// **'Redo edit'**
  String get redo;

  /// No description provided for @lightWorkspace.
  ///
  /// In en, this message translates to:
  /// **'Light editor workspace'**
  String get lightWorkspace;

  /// No description provided for @darkWorkspace.
  ///
  /// In en, this message translates to:
  /// **'Dark editor workspace'**
  String get darkWorkspace;

  /// No description provided for @moreEditorOptions.
  ///
  /// In en, this message translates to:
  /// **'More editor options'**
  String get moreEditorOptions;

  /// No description provided for @zoomIn.
  ///
  /// In en, this message translates to:
  /// **'Zoom in'**
  String get zoomIn;

  /// No description provided for @zoomOut.
  ///
  /// In en, this message translates to:
  /// **'Zoom out'**
  String get zoomOut;

  /// No description provided for @fit.
  ///
  /// In en, this message translates to:
  /// **'Fit'**
  String get fit;

  /// No description provided for @layers.
  ///
  /// In en, this message translates to:
  /// **'Layers'**
  String get layers;

  /// No description provided for @showGuides.
  ///
  /// In en, this message translates to:
  /// **'Show guides'**
  String get showGuides;

  /// No description provided for @hideGuides.
  ///
  /// In en, this message translates to:
  /// **'Hide guides'**
  String get hideGuides;

  /// No description provided for @resetDesign.
  ///
  /// In en, this message translates to:
  /// **'Reset design'**
  String get resetDesign;

  /// No description provided for @saveDraft.
  ///
  /// In en, this message translates to:
  /// **'Save Draft'**
  String get saveDraft;

  /// No description provided for @saveDraftMenu.
  ///
  /// In en, this message translates to:
  /// **'Save draft'**
  String get saveDraftMenu;

  /// No description provided for @draftSaved.
  ///
  /// In en, this message translates to:
  /// **'Draft saved locally'**
  String get draftSaved;

  /// No description provided for @selectPhotoLayer.
  ///
  /// In en, this message translates to:
  /// **'Select photograph layer'**
  String get selectPhotoLayer;

  /// No description provided for @selectCaptionLayer.
  ///
  /// In en, this message translates to:
  /// **'Edit caption text'**
  String get selectCaptionLayer;

  /// No description provided for @editCaption.
  ///
  /// In en, this message translates to:
  /// **'Edit caption'**
  String get editCaption;

  /// No description provided for @toolPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get toolPhoto;

  /// No description provided for @toolFrame.
  ///
  /// In en, this message translates to:
  /// **'Frame'**
  String get toolFrame;

  /// No description provided for @toolBorder.
  ///
  /// In en, this message translates to:
  /// **'Border'**
  String get toolBorder;

  /// No description provided for @toolBackground.
  ///
  /// In en, this message translates to:
  /// **'Background'**
  String get toolBackground;

  /// No description provided for @toolText.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get toolText;

  /// No description provided for @toolElements.
  ///
  /// In en, this message translates to:
  /// **'Elements'**
  String get toolElements;

  /// No description provided for @toolEffects.
  ///
  /// In en, this message translates to:
  /// **'Effects'**
  String get toolEffects;

  /// No description provided for @toolLayout.
  ///
  /// In en, this message translates to:
  /// **'Layout'**
  String get toolLayout;

  /// No description provided for @photoAdjustments.
  ///
  /// In en, this message translates to:
  /// **'Photo Adjustments'**
  String get photoAdjustments;

  /// No description provided for @restoreOriginal.
  ///
  /// In en, this message translates to:
  /// **'Restore original'**
  String get restoreOriginal;

  /// No description provided for @photoRestored.
  ///
  /// In en, this message translates to:
  /// **'Photo restored'**
  String get photoRestored;

  /// No description provided for @flipHorizontal.
  ///
  /// In en, this message translates to:
  /// **'Flip H'**
  String get flipHorizontal;

  /// No description provided for @flipVertical.
  ///
  /// In en, this message translates to:
  /// **'Flip V'**
  String get flipVertical;

  /// No description provided for @warmth.
  ///
  /// In en, this message translates to:
  /// **'Warmth'**
  String get warmth;

  /// No description provided for @stampFrame.
  ///
  /// In en, this message translates to:
  /// **'Stamp Frame'**
  String get stampFrame;

  /// No description provided for @frameClassic.
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get frameClassic;

  /// No description provided for @frameMinimal.
  ///
  /// In en, this message translates to:
  /// **'Minimal'**
  String get frameMinimal;

  /// No description provided for @frameDouble.
  ///
  /// In en, this message translates to:
  /// **'Double'**
  String get frameDouble;

  /// No description provided for @frameOrnate.
  ///
  /// In en, this message translates to:
  /// **'Ornate'**
  String get frameOrnate;

  /// No description provided for @perforatedBorder.
  ///
  /// In en, this message translates to:
  /// **'Perforated Border'**
  String get perforatedBorder;

  /// No description provided for @edgeStyle.
  ///
  /// In en, this message translates to:
  /// **'Edge style'**
  String get edgeStyle;

  /// No description provided for @edgeClassic.
  ///
  /// In en, this message translates to:
  /// **'Classic Perf'**
  String get edgeClassic;

  /// No description provided for @edgeFine.
  ///
  /// In en, this message translates to:
  /// **'Fine Perf'**
  String get edgeFine;

  /// No description provided for @edgeScalloped.
  ///
  /// In en, this message translates to:
  /// **'Scalloped'**
  String get edgeScalloped;

  /// No description provided for @edgeStraight.
  ///
  /// In en, this message translates to:
  /// **'Straight'**
  String get edgeStraight;

  /// No description provided for @stampPaperColour.
  ///
  /// In en, this message translates to:
  /// **'Stamp Paper Colour'**
  String get stampPaperColour;

  /// No description provided for @artworkOnly.
  ///
  /// In en, this message translates to:
  /// **'Artwork only'**
  String get artworkOnly;

  /// No description provided for @paperWhite.
  ///
  /// In en, this message translates to:
  /// **'White paper'**
  String get paperWhite;

  /// No description provided for @paperIvory.
  ///
  /// In en, this message translates to:
  /// **'Warm ivory paper'**
  String get paperIvory;

  /// No description provided for @paperBlush.
  ///
  /// In en, this message translates to:
  /// **'Pale blush paper'**
  String get paperBlush;

  /// No description provided for @paperPeach.
  ///
  /// In en, this message translates to:
  /// **'Warm peach paper'**
  String get paperPeach;

  /// No description provided for @paperSage.
  ///
  /// In en, this message translates to:
  /// **'Muted sage paper'**
  String get paperSage;

  /// No description provided for @paperButter.
  ///
  /// In en, this message translates to:
  /// **'Butter yellow paper'**
  String get paperButter;

  /// No description provided for @typographyCaptions.
  ///
  /// In en, this message translates to:
  /// **'Typography & Captions'**
  String get typographyCaptions;

  /// No description provided for @cycleCaption.
  ///
  /// In en, this message translates to:
  /// **'Cycle caption'**
  String get cycleCaption;

  /// No description provided for @fontSerif.
  ///
  /// In en, this message translates to:
  /// **'Instrument Serif'**
  String get fontSerif;

  /// No description provided for @fontSans.
  ///
  /// In en, this message translates to:
  /// **'Manrope'**
  String get fontSans;

  /// No description provided for @fontItalic.
  ///
  /// In en, this message translates to:
  /// **'Editorial Italic'**
  String get fontItalic;

  /// No description provided for @postalDetails.
  ///
  /// In en, this message translates to:
  /// **'Postal Details & Stickers'**
  String get postalDetails;

  /// No description provided for @tapToToggle.
  ///
  /// In en, this message translates to:
  /// **'Tap to toggle'**
  String get tapToToggle;

  /// No description provided for @postmarkSeal.
  ///
  /// In en, this message translates to:
  /// **'Postmark Seal'**
  String get postmarkSeal;

  /// No description provided for @destinationBadge.
  ///
  /// In en, this message translates to:
  /// **'Destination Badge'**
  String get destinationBadge;

  /// No description provided for @botanicalPack.
  ///
  /// In en, this message translates to:
  /// **'Botanical Pack'**
  String get botanicalPack;

  /// No description provided for @photoEffects.
  ///
  /// In en, this message translates to:
  /// **'Photo Effects'**
  String get photoEffects;

  /// No description provided for @photoOnly.
  ///
  /// In en, this message translates to:
  /// **'Photo only'**
  String get photoOnly;

  /// No description provided for @effectNatural.
  ///
  /// In en, this message translates to:
  /// **'Natural'**
  String get effectNatural;

  /// No description provided for @effectWarm.
  ///
  /// In en, this message translates to:
  /// **'Warm Film'**
  String get effectWarm;

  /// No description provided for @effectVintage.
  ///
  /// In en, this message translates to:
  /// **'Soft Vintage'**
  String get effectVintage;

  /// No description provided for @effectMatte.
  ///
  /// In en, this message translates to:
  /// **'Matte'**
  String get effectMatte;

  /// No description provided for @effectBw.
  ///
  /// In en, this message translates to:
  /// **'B&W'**
  String get effectBw;

  /// No description provided for @compositionLayout.
  ///
  /// In en, this message translates to:
  /// **'Composition Layout'**
  String get compositionLayout;

  /// No description provided for @preservesPhoto.
  ///
  /// In en, this message translates to:
  /// **'Preserves photo'**
  String get preservesPhoto;

  /// No description provided for @layoutClassic.
  ///
  /// In en, this message translates to:
  /// **'Classic Postage'**
  String get layoutClassic;

  /// No description provided for @layoutFull.
  ///
  /// In en, this message translates to:
  /// **'Full Photo'**
  String get layoutFull;

  /// No description provided for @layoutEditorial.
  ///
  /// In en, this message translates to:
  /// **'Editorial'**
  String get layoutEditorial;

  /// No description provided for @stampLayers.
  ///
  /// In en, this message translates to:
  /// **'Stamp layers'**
  String get stampLayers;

  /// No description provided for @layerPostmark.
  ///
  /// In en, this message translates to:
  /// **'Postmark Decoration'**
  String get layerPostmark;

  /// No description provided for @layerTitle.
  ///
  /// In en, this message translates to:
  /// **'Title & Date'**
  String get layerTitle;

  /// No description provided for @layerFrame.
  ///
  /// In en, this message translates to:
  /// **'Inner Frame'**
  String get layerFrame;

  /// No description provided for @layerPhoto.
  ///
  /// In en, this message translates to:
  /// **'Main Photo'**
  String get layerPhoto;

  /// No description provided for @layerPaper.
  ///
  /// In en, this message translates to:
  /// **'Paper Background'**
  String get layerPaper;

  /// No description provided for @showLayer.
  ///
  /// In en, this message translates to:
  /// **'Show {name}'**
  String showLayer(String name);

  /// No description provided for @hideLayer.
  ///
  /// In en, this message translates to:
  /// **'Hide {name}'**
  String hideLayer(String name);

  /// No description provided for @styleCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} style} other{{n} styles}}'**
  String styleCount(int n);

  /// No description provided for @saveStamp.
  ///
  /// In en, this message translates to:
  /// **'Save Stamp'**
  String get saveStamp;

  /// No description provided for @saving.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get saving;

  /// No description provided for @stampName.
  ///
  /// In en, this message translates to:
  /// **'Stamp name'**
  String get stampName;

  /// No description provided for @stampNameHint.
  ///
  /// In en, this message translates to:
  /// **'Give your stamp a name'**
  String get stampNameHint;

  /// No description provided for @clearStampName.
  ///
  /// In en, this message translates to:
  /// **'Clear stamp name'**
  String get clearStampName;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// No description provided for @addLocation.
  ///
  /// In en, this message translates to:
  /// **'Add location'**
  String get addLocation;

  /// No description provided for @saveToCollection.
  ///
  /// In en, this message translates to:
  /// **'Save to collection'**
  String get saveToCollection;

  /// No description provided for @newCollection.
  ///
  /// In en, this message translates to:
  /// **'New collection'**
  String get newCollection;

  /// No description provided for @collectionName.
  ///
  /// In en, this message translates to:
  /// **'Collection name'**
  String get collectionName;

  /// No description provided for @collectionNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., Summer 2026'**
  String get collectionNameHint;

  /// No description provided for @createCollectionButton.
  ///
  /// In en, this message translates to:
  /// **'Create Collection'**
  String get createCollectionButton;

  /// No description provided for @untitledStamp.
  ///
  /// In en, this message translates to:
  /// **'Untitled Stamp'**
  String get untitledStamp;

  /// No description provided for @createdNamed.
  ///
  /// In en, this message translates to:
  /// **'Created \"{name}\"'**
  String createdNamed(String name);

  /// No description provided for @savedTo.
  ///
  /// In en, this message translates to:
  /// **'Saved to {name}'**
  String savedTo(String name);

  /// No description provided for @stampSavedLocally.
  ///
  /// In en, this message translates to:
  /// **'Stamp saved locally'**
  String get stampSavedLocally;

  /// No description provided for @stampNotSaved.
  ///
  /// In en, this message translates to:
  /// **'The stamp could not be saved. Try again.'**
  String get stampNotSaved;

  /// No description provided for @collectionNotCreated.
  ///
  /// In en, this message translates to:
  /// **'The collection could not be created. Try again.'**
  String get collectionNotCreated;

  /// No description provided for @myCollections.
  ///
  /// In en, this message translates to:
  /// **'My Collections'**
  String get myCollections;

  /// No description provided for @createNewCollection.
  ///
  /// In en, this message translates to:
  /// **'Create new collection'**
  String get createNewCollection;

  /// No description provided for @searchCollections.
  ///
  /// In en, this message translates to:
  /// **'Search collections'**
  String get searchCollections;

  /// No description provided for @gridView.
  ///
  /// In en, this message translates to:
  /// **'Grid view'**
  String get gridView;

  /// No description provided for @listView.
  ///
  /// In en, this message translates to:
  /// **'List view'**
  String get listView;

  /// No description provided for @sortCollections.
  ///
  /// In en, this message translates to:
  /// **'Sort collections'**
  String get sortCollections;

  /// No description provided for @sortRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get sortRecent;

  /// No description provided for @sortRecentLong.
  ///
  /// In en, this message translates to:
  /// **'Recently Updated'**
  String get sortRecentLong;

  /// No description provided for @sortNewest.
  ///
  /// In en, this message translates to:
  /// **'Newest'**
  String get sortNewest;

  /// No description provided for @sortAlphabetical.
  ///
  /// In en, this message translates to:
  /// **'Alphabetical'**
  String get sortAlphabetical;

  /// No description provided for @sortAlphabeticalShort.
  ///
  /// In en, this message translates to:
  /// **'A–Z'**
  String get sortAlphabeticalShort;

  /// No description provided for @noAlbumsTitle.
  ///
  /// In en, this message translates to:
  /// **'Give your memories a home.'**
  String get noAlbumsTitle;

  /// No description provided for @noAlbumsBody.
  ///
  /// In en, this message translates to:
  /// **'Group your favourite stamps into personal albums.'**
  String get noAlbumsBody;

  /// No description provided for @noAlbumsMatch.
  ///
  /// In en, this message translates to:
  /// **'No collections match \"{text}\".'**
  String noAlbumsMatch(String text);

  /// No description provided for @unsorted.
  ///
  /// In en, this message translates to:
  /// **'Unsorted'**
  String get unsorted;

  /// No description provided for @unsortedBody.
  ///
  /// In en, this message translates to:
  /// **'Waiting for an album'**
  String get unsortedBody;

  /// No description provided for @organize.
  ///
  /// In en, this message translates to:
  /// **'Organize'**
  String get organize;

  /// No description provided for @collectionOptions.
  ///
  /// In en, this message translates to:
  /// **'Collection options for {name}'**
  String collectionOptions(String name);

  /// No description provided for @favourited.
  ///
  /// In en, this message translates to:
  /// **'Favourited'**
  String get favourited;

  /// No description provided for @rename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get rename;

  /// No description provided for @changeCover.
  ///
  /// In en, this message translates to:
  /// **'Change cover'**
  String get changeCover;

  /// No description provided for @favourite.
  ///
  /// In en, this message translates to:
  /// **'Favourite'**
  String get favourite;

  /// No description provided for @removeFavourite.
  ///
  /// In en, this message translates to:
  /// **'Remove favourite'**
  String get removeFavourite;

  /// No description provided for @deleteAlbum.
  ///
  /// In en, this message translates to:
  /// **'Delete album'**
  String get deleteAlbum;

  /// No description provided for @addedToFavourites.
  ///
  /// In en, this message translates to:
  /// **'Added \"{name}\" to favourites'**
  String addedToFavourites(String name);

  /// No description provided for @renamedTo.
  ///
  /// In en, this message translates to:
  /// **'Renamed to \"{name}\"'**
  String renamedTo(String name);

  /// No description provided for @updatedCover.
  ///
  /// In en, this message translates to:
  /// **'Updated cover for \"{name}\"'**
  String updatedCover(String name);

  /// No description provided for @newCollectionTitle.
  ///
  /// In en, this message translates to:
  /// **'New Collection'**
  String get newCollectionTitle;

  /// No description provided for @renameCollection.
  ///
  /// In en, this message translates to:
  /// **'Rename Collection'**
  String get renameCollection;

  /// No description provided for @saveName.
  ///
  /// In en, this message translates to:
  /// **'Save Name'**
  String get saveName;

  /// No description provided for @albumName.
  ///
  /// In en, this message translates to:
  /// **'Album name'**
  String get albumName;

  /// No description provided for @albumNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Summer Postcards'**
  String get albumNameHint;

  /// No description provided for @coverPalette.
  ///
  /// In en, this message translates to:
  /// **'Cover palette'**
  String get coverPalette;

  /// No description provided for @tintBlush.
  ///
  /// In en, this message translates to:
  /// **'Blush tint'**
  String get tintBlush;

  /// No description provided for @tintSage.
  ///
  /// In en, this message translates to:
  /// **'Sage tint'**
  String get tintSage;

  /// No description provided for @tintButter.
  ///
  /// In en, this message translates to:
  /// **'Butter tint'**
  String get tintButter;

  /// No description provided for @tintPaper.
  ///
  /// In en, this message translates to:
  /// **'Paper tint'**
  String get tintPaper;

  /// No description provided for @untitledAlbum.
  ///
  /// In en, this message translates to:
  /// **'Untitled Album'**
  String get untitledAlbum;

  /// No description provided for @changeCoverTitle.
  ///
  /// In en, this message translates to:
  /// **'Change Cover'**
  String get changeCoverTitle;

  /// No description provided for @giveAlbumName.
  ///
  /// In en, this message translates to:
  /// **'Give your album a name'**
  String get giveAlbumName;

  /// No description provided for @coverStyle.
  ///
  /// In en, this message translates to:
  /// **'Cover style'**
  String get coverStyle;

  /// No description provided for @useYourOwnPhoto.
  ///
  /// In en, this message translates to:
  /// **'Use your own photo'**
  String get useYourOwnPhoto;

  /// No description provided for @addDescription.
  ///
  /// In en, this message translates to:
  /// **'Add description (optional)'**
  String get addDescription;

  /// No description provided for @descriptionHint.
  ///
  /// In en, this message translates to:
  /// **'Optional note about this album'**
  String get descriptionHint;

  /// No description provided for @coverFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose a photograph from Gallery'**
  String get coverFromGallery;

  /// No description provided for @coverCycle.
  ///
  /// In en, this message translates to:
  /// **'Cycle built-in album cover design'**
  String get coverCycle;

  /// No description provided for @coverPhotoUpdated.
  ///
  /// In en, this message translates to:
  /// **'Cover photo updated'**
  String get coverPhotoUpdated;

  /// No description provided for @albumNotSaved.
  ///
  /// In en, this message translates to:
  /// **'The change could not be saved. Try again.'**
  String get albumNotSaved;

  /// No description provided for @coverClassic.
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get coverClassic;

  /// No description provided for @coverTravel.
  ///
  /// In en, this message translates to:
  /// **'Travel'**
  String get coverTravel;

  /// No description provided for @coverMinimal.
  ///
  /// In en, this message translates to:
  /// **'Minimal'**
  String get coverMinimal;

  /// No description provided for @coverFloral.
  ///
  /// In en, this message translates to:
  /// **'Floral'**
  String get coverFloral;

  /// No description provided for @coverArtistic.
  ///
  /// In en, this message translates to:
  /// **'Artistic'**
  String get coverArtistic;

  /// No description provided for @coverVintage.
  ///
  /// In en, this message translates to:
  /// **'Vintage'**
  String get coverVintage;

  /// No description provided for @justNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get justNow;

  /// No description provided for @minutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{n}m ago'**
  String minutesAgo(int n);

  /// No description provided for @hoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{n}h ago'**
  String hoursAgo(int n);

  /// No description provided for @daysAgo.
  ///
  /// In en, this message translates to:
  /// **'{n}d ago'**
  String daysAgo(int n);

  /// No description provided for @weeksAgo.
  ///
  /// In en, this message translates to:
  /// **'{n}w ago'**
  String weeksAgo(int n);

  /// No description provided for @monthsAgo.
  ///
  /// In en, this message translates to:
  /// **'{n}mo ago'**
  String monthsAgo(int n);

  /// No description provided for @yearsAgo.
  ///
  /// In en, this message translates to:
  /// **'{n}y ago'**
  String yearsAgo(int n);

  /// No description provided for @albumDeleted.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0{Album deleted} =1{Album deleted · 1 stamp moved to Unsorted} other{Album deleted · {n} stamps moved to Unsorted}}'**
  String albumDeleted(int n);

  /// No description provided for @collectionMenu.
  ///
  /// In en, this message translates to:
  /// **'Collection options'**
  String get collectionMenu;

  /// No description provided for @editCollection.
  ///
  /// In en, this message translates to:
  /// **'Edit collection'**
  String get editCollection;

  /// No description provided for @renameCollectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Rename collection'**
  String get renameCollectionTitle;

  /// No description provided for @deleteCollection.
  ///
  /// In en, this message translates to:
  /// **'Delete collection'**
  String get deleteCollection;

  /// No description provided for @collectionCoverUpdated.
  ///
  /// In en, this message translates to:
  /// **'Collection cover updated'**
  String get collectionCoverUpdated;

  /// No description provided for @albumDeletedKept.
  ///
  /// In en, this message translates to:
  /// **'Album deleted · stamps kept in library'**
  String get albumDeletedKept;

  /// No description provided for @stampsHeading.
  ///
  /// In en, this message translates to:
  /// **'Stamps'**
  String get stampsHeading;

  /// No description provided for @sortStamps.
  ///
  /// In en, this message translates to:
  /// **'Sort stamps'**
  String get sortStamps;

  /// No description provided for @sortOldest.
  ///
  /// In en, this message translates to:
  /// **'Oldest'**
  String get sortOldest;

  /// No description provided for @sortName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get sortName;

  /// No description provided for @nothingCollected.
  ///
  /// In en, this message translates to:
  /// **'Nothing collected yet.'**
  String get nothingCollected;

  /// No description provided for @addStamp.
  ///
  /// In en, this message translates to:
  /// **'Add Stamp'**
  String get addStamp;

  /// No description provided for @stampOptions.
  ///
  /// In en, this message translates to:
  /// **'Options for {name}'**
  String stampOptions(String name);

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @moveToAnother.
  ///
  /// In en, this message translates to:
  /// **'Move to another collection'**
  String get moveToAnother;

  /// No description provided for @moveToCollectionMenu.
  ///
  /// In en, this message translates to:
  /// **'Move to Collection'**
  String get moveToCollectionMenu;

  /// No description provided for @moveToCollection.
  ///
  /// In en, this message translates to:
  /// **'Move to collection'**
  String get moveToCollection;

  /// No description provided for @duplicate.
  ///
  /// In en, this message translates to:
  /// **'Duplicate'**
  String get duplicate;

  /// No description provided for @removeFromCollection.
  ///
  /// In en, this message translates to:
  /// **'Remove from collection'**
  String get removeFromCollection;

  /// No description provided for @deleteStamp.
  ///
  /// In en, this message translates to:
  /// **'Delete stamp'**
  String get deleteStamp;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @deleteAlbumTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete album?'**
  String get deleteAlbumTitle;

  /// No description provided for @deleteAlbumBody.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0{This album has no stamps.} =1{Its 1 stamp is not deleted. It moves to Unsorted.} other{Its {n} stamps are not deleted. They move to Unsorted.}}'**
  String deleteAlbumBody(int n);

  /// No description provided for @deleteStampTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete stamp?'**
  String get deleteStampTitle;

  /// No description provided for @deleteStampBody.
  ///
  /// In en, this message translates to:
  /// **'This permanently deletes the stamp from your library.'**
  String get deleteStampBody;

  /// No description provided for @removeStampBody.
  ///
  /// In en, this message translates to:
  /// **'This permanently removes the stamp from your library.'**
  String get removeStampBody;

  /// No description provided for @duplicated.
  ///
  /// In en, this message translates to:
  /// **'Duplicated \"{name}\"'**
  String duplicated(String name);

  /// No description provided for @removedFromAlbum.
  ///
  /// In en, this message translates to:
  /// **'Removed \"{name}\" from album · stamp kept'**
  String removedFromAlbum(String name);

  /// No description provided for @deletedNamed.
  ///
  /// In en, this message translates to:
  /// **'Deleted \"{name}\"'**
  String deletedNamed(String name);

  /// No description provided for @stampDeleted.
  ///
  /// In en, this message translates to:
  /// **'Stamp deleted'**
  String get stampDeleted;

  /// No description provided for @movedTo.
  ///
  /// In en, this message translates to:
  /// **'Moved to {name}'**
  String movedTo(String name);

  /// No description provided for @renameStamp.
  ///
  /// In en, this message translates to:
  /// **'Rename stamp'**
  String get renameStamp;

  /// No description provided for @toggleFavourite.
  ///
  /// In en, this message translates to:
  /// **'Toggle favourite'**
  String get toggleFavourite;

  /// No description provided for @stampAddedToFavourites.
  ///
  /// In en, this message translates to:
  /// **'Added to favourites'**
  String get stampAddedToFavourites;

  /// No description provided for @moreOptionsMenu.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get moreOptionsMenu;

  /// No description provided for @openFullScreen.
  ///
  /// In en, this message translates to:
  /// **'Open full-screen stamp preview'**
  String get openFullScreen;

  /// No description provided for @closeFullScreen.
  ///
  /// In en, this message translates to:
  /// **'Close full-screen preview'**
  String get closeFullScreen;

  /// No description provided for @zoomStamp.
  ///
  /// In en, this message translates to:
  /// **'Zoom stamp'**
  String get zoomStamp;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @shareStamp.
  ///
  /// In en, this message translates to:
  /// **'Share stamp'**
  String get shareStamp;

  /// No description provided for @instagramStory.
  ///
  /// In en, this message translates to:
  /// **'Instagram Story'**
  String get instagramStory;

  /// No description provided for @instagramPost.
  ///
  /// In en, this message translates to:
  /// **'Instagram Post'**
  String get instagramPost;

  /// No description provided for @moreApps.
  ///
  /// In en, this message translates to:
  /// **'More apps'**
  String get moreApps;

  /// No description provided for @removeLabel.
  ///
  /// In en, this message translates to:
  /// **'Remove POSTMARK label'**
  String get removeLabel;

  /// No description provided for @savedToGallery.
  ///
  /// In en, this message translates to:
  /// **'Saved to device gallery'**
  String get savedToGallery;

  /// No description provided for @imageUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Image file unavailable'**
  String get imageUnavailable;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @accentColour.
  ///
  /// In en, this message translates to:
  /// **'Accent Colour'**
  String get accentColour;

  /// No description provided for @accentCoral.
  ///
  /// In en, this message translates to:
  /// **'Warm Coral'**
  String get accentCoral;

  /// No description provided for @accentLavender.
  ///
  /// In en, this message translates to:
  /// **'Lavender'**
  String get accentLavender;

  /// No description provided for @accentSage.
  ///
  /// In en, this message translates to:
  /// **'Sage'**
  String get accentSage;

  /// No description provided for @accentButter.
  ///
  /// In en, this message translates to:
  /// **'Butter'**
  String get accentButter;

  /// No description provided for @accentRose.
  ///
  /// In en, this message translates to:
  /// **'Rose'**
  String get accentRose;

  /// No description provided for @accentTeal.
  ///
  /// In en, this message translates to:
  /// **'Teal'**
  String get accentTeal;

  /// No description provided for @themeApplied.
  ///
  /// In en, this message translates to:
  /// **'{name} theme applied'**
  String themeApplied(String name);

  /// No description provided for @editorAppearance.
  ///
  /// In en, this message translates to:
  /// **'Editor Appearance'**
  String get editorAppearance;

  /// No description provided for @editorAppearanceNote.
  ///
  /// In en, this message translates to:
  /// **'Applies to Stamp Editor only'**
  String get editorAppearanceNote;

  /// No description provided for @lightMode.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get lightMode;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get darkMode;

  /// No description provided for @editorSetLight.
  ///
  /// In en, this message translates to:
  /// **'Editor set to light mode'**
  String get editorSetLight;

  /// No description provided for @editorSetDark.
  ///
  /// In en, this message translates to:
  /// **'Editor set to dark mode'**
  String get editorSetDark;

  /// No description provided for @storageAndBackup.
  ///
  /// In en, this message translates to:
  /// **'Storage & Backup'**
  String get storageAndBackup;

  /// No description provided for @backupAndRestore.
  ///
  /// In en, this message translates to:
  /// **'Backup & Restore'**
  String get backupAndRestore;

  /// No description provided for @googleDrive.
  ///
  /// In en, this message translates to:
  /// **'Google Drive'**
  String get googleDrive;

  /// No description provided for @localStorage.
  ///
  /// In en, this message translates to:
  /// **'Local Storage'**
  String get localStorage;

  /// No description provided for @calculating.
  ///
  /// In en, this message translates to:
  /// **'Calculating...'**
  String get calculating;

  /// No description provided for @storageUsed.
  ///
  /// In en, this message translates to:
  /// **'{size} used'**
  String storageUsed(String size);

  /// No description provided for @storageRefreshed.
  ///
  /// In en, this message translates to:
  /// **'Local storage usage refreshed'**
  String get storageRefreshed;

  /// No description provided for @preferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get preferences;

  /// No description provided for @hapticFeedback.
  ///
  /// In en, this message translates to:
  /// **'Haptic Feedback'**
  String get hapticFeedback;

  /// No description provided for @hapticsOn.
  ///
  /// In en, this message translates to:
  /// **'Haptic feedback enabled'**
  String get hapticsOn;

  /// No description provided for @hapticsOff.
  ///
  /// In en, this message translates to:
  /// **'Haptic feedback disabled'**
  String get hapticsOff;

  /// No description provided for @exportFormat.
  ///
  /// In en, this message translates to:
  /// **'Default Export Format'**
  String get exportFormat;

  /// No description provided for @exportFormatSet.
  ///
  /// In en, this message translates to:
  /// **'Default export: {format}'**
  String exportFormatSet(String format);

  /// No description provided for @autoSaveDrafts.
  ///
  /// In en, this message translates to:
  /// **'Auto-Save Drafts'**
  String get autoSaveDrafts;

  /// No description provided for @autoSaveOn.
  ///
  /// In en, this message translates to:
  /// **'Auto-save drafts enabled'**
  String get autoSaveOn;

  /// No description provided for @autoSaveOff.
  ///
  /// In en, this message translates to:
  /// **'Auto-save drafts disabled'**
  String get autoSaveOff;

  /// No description provided for @appLanguage.
  ///
  /// In en, this message translates to:
  /// **'App Language'**
  String get appLanguage;

  /// No description provided for @languageSet.
  ///
  /// In en, this message translates to:
  /// **'Language: {name}'**
  String languageSet(String name);

  /// No description provided for @postmarkPremium.
  ///
  /// In en, this message translates to:
  /// **'POSTMARK Premium'**
  String get postmarkPremium;

  /// No description provided for @managePremium.
  ///
  /// In en, this message translates to:
  /// **'Manage Premium'**
  String get managePremium;

  /// No description provided for @aboutAndSupport.
  ///
  /// In en, this message translates to:
  /// **'About & Support'**
  String get aboutAndSupport;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @termsOfService.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get termsOfService;

  /// No description provided for @contactSupport.
  ///
  /// In en, this message translates to:
  /// **'Contact Support'**
  String get contactSupport;

  /// No description provided for @ratePostmark.
  ///
  /// In en, this message translates to:
  /// **'Rate POSTMARK'**
  String get ratePostmark;

  /// No description provided for @appVersionLabel.
  ///
  /// In en, this message translates to:
  /// **'App Version'**
  String get appVersionLabel;

  /// No description provided for @versionValue.
  ///
  /// In en, this message translates to:
  /// **'v{version}'**
  String versionValue(String version);

  /// No description provided for @sizeBytes.
  ///
  /// In en, this message translates to:
  /// **'{n} B'**
  String sizeBytes(String n);

  /// No description provided for @sizeKilobytes.
  ///
  /// In en, this message translates to:
  /// **'{n} KB'**
  String sizeKilobytes(String n);

  /// No description provided for @sizeMegabytes.
  ///
  /// In en, this message translates to:
  /// **'{n} MB'**
  String sizeMegabytes(String n);

  /// No description provided for @sizeGigabytes.
  ///
  /// In en, this message translates to:
  /// **'{n} GB'**
  String sizeGigabytes(String n);

  /// No description provided for @notConnected.
  ///
  /// In en, this message translates to:
  /// **'Not connected'**
  String get notConnected;

  /// No description provided for @driveConnected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get driveConnected;

  /// No description provided for @connectDrive.
  ///
  /// In en, this message translates to:
  /// **'Connect Drive'**
  String get connectDrive;

  /// No description provided for @disconnect.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get disconnect;

  /// No description provided for @driveNowConnected.
  ///
  /// In en, this message translates to:
  /// **'Google Drive connected'**
  String get driveNowConnected;

  /// No description provided for @driveNowDisconnected.
  ///
  /// In en, this message translates to:
  /// **'Google Drive disconnected'**
  String get driveNowDisconnected;

  /// No description provided for @driveNotSetUp.
  ///
  /// In en, this message translates to:
  /// **'Google Drive backup isn\'t available in this version yet.'**
  String get driveNotSetUp;

  /// No description provided for @driveOffline.
  ///
  /// In en, this message translates to:
  /// **'No internet connection. Try again when you are online.'**
  String get driveOffline;

  /// No description provided for @driveFull.
  ///
  /// In en, this message translates to:
  /// **'Your Google Drive is full.'**
  String get driveFull;

  /// No description provided for @driveAccessLost.
  ///
  /// In en, this message translates to:
  /// **'Google Drive needs your permission. Connect it again.'**
  String get driveAccessLost;

  /// No description provided for @driveUnknown.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong with Google Drive. Try again later.'**
  String get driveUnknown;

  /// No description provided for @appDataBackup.
  ///
  /// In en, this message translates to:
  /// **'App Data Backup'**
  String get appDataBackup;

  /// No description provided for @lastBackup.
  ///
  /// In en, this message translates to:
  /// **'Last backup'**
  String get lastBackup;

  /// No description provided for @never.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get never;

  /// No description provided for @backupSize.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get backupSize;

  /// No description provided for @backupStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get backupStatus;

  /// No description provided for @notBackedUp.
  ///
  /// In en, this message translates to:
  /// **'Not backed up'**
  String get notBackedUp;

  /// No description provided for @backupSuccess.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get backupSuccess;

  /// No description provided for @backUpNow.
  ///
  /// In en, this message translates to:
  /// **'Back Up Now'**
  String get backUpNow;

  /// No description provided for @backingUp.
  ///
  /// In en, this message translates to:
  /// **'Backing up...'**
  String get backingUp;

  /// percent is already formatted: 40%
  ///
  /// In en, this message translates to:
  /// **'Backing up... {percent}'**
  String backingUpPercent(String percent);

  /// No description provided for @backupFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get backupFailed;

  /// No description provided for @backupSaved.
  ///
  /// In en, this message translates to:
  /// **'Backup saved to Google Drive'**
  String get backupSaved;

  /// No description provided for @backupSavedWithout.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{Backup saved without 1 stamp whose photo is missing} other{Backup saved without {n} stamps whose photos are missing}}'**
  String backupSavedWithout(int n);

  /// No description provided for @connectDriveFirst.
  ///
  /// In en, this message translates to:
  /// **'Connect Google Drive first to back up'**
  String get connectDriveFirst;

  /// No description provided for @automaticBackup.
  ///
  /// In en, this message translates to:
  /// **'Automatic Backup'**
  String get automaticBackup;

  /// No description provided for @automaticBackupOn.
  ///
  /// In en, this message translates to:
  /// **'Automatic backup enabled'**
  String get automaticBackupOn;

  /// No description provided for @automaticBackupOff.
  ///
  /// In en, this message translates to:
  /// **'Automatic backup disabled'**
  String get automaticBackupOff;

  /// No description provided for @frequency.
  ///
  /// In en, this message translates to:
  /// **'Frequency'**
  String get frequency;

  /// No description provided for @daily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get daily;

  /// No description provided for @weekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get weekly;

  /// No description provided for @frequencySet.
  ///
  /// In en, this message translates to:
  /// **'Backup frequency: {name}'**
  String frequencySet(String name);

  /// No description provided for @previousBackups.
  ///
  /// In en, this message translates to:
  /// **'Previous Backups'**
  String get previousBackups;

  /// No description provided for @backupCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 backup} other{{n} backups}}'**
  String backupCount(int n);

  /// No description provided for @noBackupsYet.
  ///
  /// In en, this message translates to:
  /// **'No backups yet.'**
  String get noBackupsYet;

  /// No description provided for @backupActions.
  ///
  /// In en, this message translates to:
  /// **'Backup actions'**
  String get backupActions;

  /// No description provided for @backupOptions.
  ///
  /// In en, this message translates to:
  /// **'Backup Options'**
  String get backupOptions;

  /// No description provided for @backupDeleted.
  ///
  /// In en, this message translates to:
  /// **'Backup deleted'**
  String get backupDeleted;

  /// No description provided for @restoreBackup.
  ///
  /// In en, this message translates to:
  /// **'Restore Backup'**
  String get restoreBackup;

  /// No description provided for @restoreBackupBody.
  ///
  /// In en, this message translates to:
  /// **'Restore this backup? Your current local collection will be replaced.'**
  String get restoreBackupBody;

  /// No description provided for @restoringBackup.
  ///
  /// In en, this message translates to:
  /// **'Restoring stamps & collections...'**
  String get restoringBackup;

  /// No description provided for @phoneFull.
  ///
  /// In en, this message translates to:
  /// **'There isn\'t enough free space on this phone.'**
  String get phoneFull;

  /// No description provided for @backupTooNew.
  ///
  /// In en, this message translates to:
  /// **'Update POSTMARK to restore this backup'**
  String get backupTooNew;

  /// No description provided for @backupDamaged.
  ///
  /// In en, this message translates to:
  /// **'This backup is damaged and can\'t be restored. Your collection is unchanged.'**
  String get backupDamaged;

  /// No description provided for @backupBusy.
  ///
  /// In en, this message translates to:
  /// **'Please wait until the backup is done.'**
  String get backupBusy;

  /// No description provided for @backupRestored.
  ///
  /// In en, this message translates to:
  /// **'Collection restored successfully'**
  String get backupRestored;

  /// No description provided for @closePremium.
  ///
  /// In en, this message translates to:
  /// **'Close Premium'**
  String get closePremium;

  /// No description provided for @premiumHeadline.
  ///
  /// In en, this message translates to:
  /// **'Make every\nmemory extraordinary.'**
  String get premiumHeadline;

  /// No description provided for @premiumSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Unlock exclusive designs and more creative freedom.'**
  String get premiumSubtitle;

  /// No description provided for @benefitTemplates.
  ///
  /// In en, this message translates to:
  /// **'Exclusive Templates'**
  String get benefitTemplates;

  /// No description provided for @benefitTemplatesNote.
  ///
  /// In en, this message translates to:
  /// **'Full premium stamp library.'**
  String get benefitTemplatesNote;

  /// No description provided for @benefitDesigns.
  ///
  /// In en, this message translates to:
  /// **'Advanced Designs'**
  String get benefitDesigns;

  /// No description provided for @benefitDesignsNote.
  ///
  /// In en, this message translates to:
  /// **'Special frames & textures.'**
  String get benefitDesignsNote;

  /// No description provided for @benefitFreedom.
  ///
  /// In en, this message translates to:
  /// **'Creative Freedom'**
  String get benefitFreedom;

  /// No description provided for @benefitFreedomNote.
  ///
  /// In en, this message translates to:
  /// **'Custom sizes & typography.'**
  String get benefitFreedomNote;

  /// No description provided for @benefitExport.
  ///
  /// In en, this message translates to:
  /// **'Hi-Res Export'**
  String get benefitExport;

  /// No description provided for @benefitExportNote.
  ///
  /// In en, this message translates to:
  /// **'Larger, sharper stamp images.'**
  String get benefitExportNote;

  /// No description provided for @bestValue.
  ///
  /// In en, this message translates to:
  /// **'Best Value'**
  String get bestValue;

  /// No description provided for @yearlyAccess.
  ///
  /// In en, this message translates to:
  /// **'Annual recurring access'**
  String get yearlyAccess;

  /// No description provided for @monthlyAccess.
  ///
  /// In en, this message translates to:
  /// **'Monthly recurring access'**
  String get monthlyAccess;

  /// No description provided for @weeklyAccess.
  ///
  /// In en, this message translates to:
  /// **'Weekly recurring access'**
  String get weeklyAccess;

  /// No description provided for @yearlyBilling.
  ///
  /// In en, this message translates to:
  /// **'Recurring annual billing via Google Play. Cancel anytime.'**
  String get yearlyBilling;

  /// No description provided for @monthlyBilling.
  ///
  /// In en, this message translates to:
  /// **'Recurring monthly billing via Google Play. Cancel anytime.'**
  String get monthlyBilling;

  /// No description provided for @weeklyBilling.
  ///
  /// In en, this message translates to:
  /// **'Recurring weekly billing via Google Play. Cancel anytime.'**
  String get weeklyBilling;

  /// No description provided for @openingBilling.
  ///
  /// In en, this message translates to:
  /// **'Opening Google Play Billing ({plan})'**
  String openingBilling(String plan);

  /// No description provided for @checkingPurchases.
  ///
  /// In en, this message translates to:
  /// **'Checking Google Play purchases...'**
  String get checkingPurchases;

  /// No description provided for @restorePurchases.
  ///
  /// In en, this message translates to:
  /// **'Restore Purchases'**
  String get restorePurchases;

  /// No description provided for @currentPlan.
  ///
  /// In en, this message translates to:
  /// **'Current plan'**
  String get currentPlan;

  /// No description provided for @premiumWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome to POSTMARK Premium'**
  String get premiumWelcome;

  /// No description provided for @premiumRestored.
  ///
  /// In en, this message translates to:
  /// **'Your Premium is active'**
  String get premiumRestored;

  /// No description provided for @planChanged.
  ///
  /// In en, this message translates to:
  /// **'Your plan is now {plan}'**
  String planChanged(String plan);

  /// No description provided for @alreadyYourPlan.
  ///
  /// In en, this message translates to:
  /// **'This is already your plan'**
  String get alreadyYourPlan;

  /// No description provided for @haveCode.
  ///
  /// In en, this message translates to:
  /// **'Have a code?'**
  String get haveCode;

  /// No description provided for @reviewCode.
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get reviewCode;

  /// No description provided for @wrongCode.
  ///
  /// In en, this message translates to:
  /// **'This code is not right. Check it and try again.'**
  String get wrongCode;

  /// No description provided for @reviewAccessOn.
  ///
  /// In en, this message translates to:
  /// **'Premium is on (review access)'**
  String get reviewAccessOn;

  /// No description provided for @turnOff.
  ///
  /// In en, this message translates to:
  /// **'Turn off'**
  String get turnOff;

  /// No description provided for @reviewAccessOff.
  ///
  /// In en, this message translates to:
  /// **'Review access is off'**
  String get reviewAccessOff;

  /// No description provided for @noPurchasesFound.
  ///
  /// In en, this message translates to:
  /// **'No purchases found'**
  String get noPurchasesFound;

  /// No description provided for @purchasePending.
  ///
  /// In en, this message translates to:
  /// **'Your payment is pending. Premium unlocks when it arrives.'**
  String get purchasePending;

  /// No description provided for @purchaseFailed.
  ///
  /// In en, this message translates to:
  /// **'The purchase did not go through. You can try again.'**
  String get purchaseFailed;

  /// No description provided for @storeUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Google Play is not available right now. Please try again later.'**
  String get storeUnavailable;

  /// No description provided for @terms.
  ///
  /// In en, this message translates to:
  /// **'Terms'**
  String get terms;

  /// No description provided for @dateAndTime.
  ///
  /// In en, this message translates to:
  /// **'{date} · {time}'**
  String dateAndTime(String date, String time);

  /// No description provided for @dateAndPlace.
  ///
  /// In en, this message translates to:
  /// **'{date} · {place}'**
  String dateAndPlace(String date, String place);

  /// No description provided for @twoParts.
  ///
  /// In en, this message translates to:
  /// **'{first} · {second}'**
  String twoParts(String first, String second);

  /// No description provided for @copyName.
  ///
  /// In en, this message translates to:
  /// **'{name} (Copy)'**
  String copyName(String name);

  /// No description provided for @newAlbumTag.
  ///
  /// In en, this message translates to:
  /// **'NEW'**
  String get newAlbumTag;

  /// No description provided for @albumTagFallback.
  ///
  /// In en, this message translates to:
  /// **'ALBUM'**
  String get albumTagFallback;

  /// No description provided for @sliderValue.
  ///
  /// In en, this message translates to:
  /// **'{label} {value}'**
  String sliderValue(String label, String value);

  /// No description provided for @albumRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get albumRecent;

  /// No description provided for @albumCamera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get albumCamera;

  /// No description provided for @albumFavourites.
  ///
  /// In en, this message translates to:
  /// **'Favourites'**
  String get albumFavourites;

  /// No description provided for @albumDownloads.
  ///
  /// In en, this message translates to:
  /// **'Downloads'**
  String get albumDownloads;

  /// No description provided for @photoNotOpened.
  ///
  /// In en, this message translates to:
  /// **'This photo can\'t be opened. Try another one.'**
  String get photoNotOpened;

  /// No description provided for @noRoomForPhoto.
  ///
  /// In en, this message translates to:
  /// **'There is no room for this photo. Free some space and try again.'**
  String get noRoomForPhoto;

  /// No description provided for @continueDraft.
  ///
  /// In en, this message translates to:
  /// **'Continue your draft?'**
  String get continueDraft;

  /// No description provided for @draftOrNew.
  ///
  /// In en, this message translates to:
  /// **'You have an unfinished stamp. Starting a new one deletes it.'**
  String get draftOrNew;

  /// No description provided for @draftOrEdit.
  ///
  /// In en, this message translates to:
  /// **'You have an unfinished stamp. Editing this one deletes it.'**
  String get draftOrEdit;

  /// No description provided for @draftOrStartOver.
  ///
  /// In en, this message translates to:
  /// **'You have unsaved changes to this stamp. Starting over deletes them.'**
  String get draftOrStartOver;

  /// No description provided for @startNew.
  ///
  /// In en, this message translates to:
  /// **'Start new'**
  String get startNew;

  /// No description provided for @editThisOne.
  ///
  /// In en, this message translates to:
  /// **'Edit this one'**
  String get editThisOne;

  /// No description provided for @startOver.
  ///
  /// In en, this message translates to:
  /// **'Start over'**
  String get startOver;

  /// No description provided for @draftNotSaved.
  ///
  /// In en, this message translates to:
  /// **'The draft could not be saved. Free some space and try again.'**
  String get draftNotSaved;

  /// No description provided for @effectVivid.
  ///
  /// In en, this message translates to:
  /// **'Vivid'**
  String get effectVivid;

  /// No description provided for @effectCinema.
  ///
  /// In en, this message translates to:
  /// **'Cinema'**
  String get effectCinema;

  /// No description provided for @effectCoolMist.
  ///
  /// In en, this message translates to:
  /// **'Cool Mist'**
  String get effectCoolMist;

  /// No description provided for @effectRose.
  ///
  /// In en, this message translates to:
  /// **'Rose'**
  String get effectRose;

  /// No description provided for @effectSepia.
  ///
  /// In en, this message translates to:
  /// **'Sepia'**
  String get effectSepia;

  /// No description provided for @effectDusk.
  ///
  /// In en, this message translates to:
  /// **'Dusk'**
  String get effectDusk;

  /// No description provided for @saveChangesTitle.
  ///
  /// In en, this message translates to:
  /// **'Save your changes?'**
  String get saveChangesTitle;

  /// No description provided for @saveChangesBody.
  ///
  /// In en, this message translates to:
  /// **'They are not kept as a draft yet.'**
  String get saveChangesBody;

  /// No description provided for @discard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discard;

  /// No description provided for @madeWithPostmark.
  ///
  /// In en, this message translates to:
  /// **'Made with POSTMARK'**
  String get madeWithPostmark;

  /// No description provided for @preparingImage.
  ///
  /// In en, this message translates to:
  /// **'Preparing your stamp…'**
  String get preparingImage;

  /// No description provided for @galleryRefused.
  ///
  /// In en, this message translates to:
  /// **'To save stamps, allow POSTMARK to add photos in your phone\'s settings.'**
  String get galleryRefused;

  /// No description provided for @noRoomForStamp.
  ///
  /// In en, this message translates to:
  /// **'There is no room for this stamp. Free some space and try again.'**
  String get noRoomForStamp;

  /// No description provided for @imageNotMade.
  ///
  /// In en, this message translates to:
  /// **'This picture couldn\'t be made. Try again.'**
  String get imageNotMade;

  /// No description provided for @bookView.
  ///
  /// In en, this message translates to:
  /// **'Book view'**
  String get bookView;

  /// No description provided for @previousPage.
  ///
  /// In en, this message translates to:
  /// **'Previous page'**
  String get previousPage;

  /// No description provided for @nextPage.
  ///
  /// In en, this message translates to:
  /// **'Next page'**
  String get nextPage;

  /// No description provided for @openingOf.
  ///
  /// In en, this message translates to:
  /// **'{n} / {total}'**
  String openingOf(String n, String total);

  /// No description provided for @openingLabel.
  ///
  /// In en, this message translates to:
  /// **'Pages {n} of {total}'**
  String openingLabel(String n, String total);

  /// No description provided for @bookPage.
  ///
  /// In en, this message translates to:
  /// **'Page {n}'**
  String bookPage(String n);

  /// No description provided for @titlePage.
  ///
  /// In en, this message translates to:
  /// **'Title page'**
  String get titlePage;

  /// No description provided for @bookImprint.
  ///
  /// In en, this message translates to:
  /// **'{stamps} · {years}'**
  String bookImprint(String stamps, String years);

  /// No description provided for @yearRange.
  ///
  /// In en, this message translates to:
  /// **'{from}–{to}'**
  String yearRange(String from, String to);

  /// No description provided for @styleArtistic.
  ///
  /// In en, this message translates to:
  /// **'Artistic'**
  String get styleArtistic;

  /// No description provided for @styleMemories.
  ///
  /// In en, this message translates to:
  /// **'Memories'**
  String get styleMemories;

  /// No description provided for @styleCute.
  ///
  /// In en, this message translates to:
  /// **'Cute'**
  String get styleCute;

  /// No description provided for @styleSpecialMoments.
  ///
  /// In en, this message translates to:
  /// **'Special Moments'**
  String get styleSpecialMoments;

  /// No description provided for @styleNature.
  ///
  /// In en, this message translates to:
  /// **'Nature'**
  String get styleNature;

  /// No description provided for @styleDecorative.
  ///
  /// In en, this message translates to:
  /// **'Decorative'**
  String get styleDecorative;

  /// No description provided for @styleModern.
  ///
  /// In en, this message translates to:
  /// **'Modern'**
  String get styleModern;

  /// No description provided for @styleWarm.
  ///
  /// In en, this message translates to:
  /// **'Warm'**
  String get styleWarm;

  /// No description provided for @styleEditorial.
  ///
  /// In en, this message translates to:
  /// **'Editorial'**
  String get styleEditorial;

  /// No description provided for @styleClean.
  ///
  /// In en, this message translates to:
  /// **'Clean'**
  String get styleClean;

  /// No description provided for @shapeRectangular.
  ///
  /// In en, this message translates to:
  /// **'Rectangular'**
  String get shapeRectangular;

  /// No description provided for @orientationVertical.
  ///
  /// In en, this message translates to:
  /// **'Vertical'**
  String get orientationVertical;

  /// No description provided for @orientationHorizontal.
  ///
  /// In en, this message translates to:
  /// **'Horizontal'**
  String get orientationHorizontal;

  /// No description provided for @layoutFramed.
  ///
  /// In en, this message translates to:
  /// **'Framed'**
  String get layoutFramed;

  /// No description provided for @layoutFullFrame.
  ///
  /// In en, this message translates to:
  /// **'Full-frame'**
  String get layoutFullFrame;

  /// No description provided for @layoutDoubleFrame.
  ///
  /// In en, this message translates to:
  /// **'Double-frame'**
  String get layoutDoubleFrame;

  /// No description provided for @borderPerforated.
  ///
  /// In en, this message translates to:
  /// **'Perforated'**
  String get borderPerforated;

  /// No description provided for @featureBorder.
  ///
  /// In en, this message translates to:
  /// **'Perforated border'**
  String get featureBorder;

  /// No description provided for @featurePostmark.
  ///
  /// In en, this message translates to:
  /// **'Postmark decoration'**
  String get featurePostmark;

  /// No description provided for @featureDate.
  ///
  /// In en, this message translates to:
  /// **'Custom date'**
  String get featureDate;

  /// No description provided for @featureText.
  ///
  /// In en, this message translates to:
  /// **'Editable text'**
  String get featureText;

  /// No description provided for @featurePhoto.
  ///
  /// In en, this message translates to:
  /// **'Photo replacement'**
  String get featurePhoto;

  /// No description provided for @featureSerif.
  ///
  /// In en, this message translates to:
  /// **'Serif caption'**
  String get featureSerif;

  /// No description provided for @featureTravelType.
  ///
  /// In en, this message translates to:
  /// **'Travel typography'**
  String get featureTravelType;

  /// No description provided for @featureAtelierType.
  ///
  /// In en, this message translates to:
  /// **'Atelier typography'**
  String get featureAtelierType;

  /// No description provided for @sortPopular.
  ///
  /// In en, this message translates to:
  /// **'Popular'**
  String get sortPopular;

  /// No description provided for @sortRecentlyAdded.
  ///
  /// In en, this message translates to:
  /// **'Recently Added'**
  String get sortRecentlyAdded;

  /// No description provided for @templateCollection.
  ///
  /// In en, this message translates to:
  /// **'{category} Collection'**
  String templateCollection(String category);

  /// No description provided for @aboutSundayMemories.
  ///
  /// In en, this message translates to:
  /// **'Warm weekend mornings, sunlit café tables, and quiet timeless framing.'**
  String get aboutSundayMemories;

  /// No description provided for @aboutSomewhereBeautiful.
  ///
  /// In en, this message translates to:
  /// **'Made for the places, journeys and moments you never want to forget.'**
  String get aboutSomewhereBeautiful;

  /// No description provided for @aboutLittleBlooms.
  ///
  /// In en, this message translates to:
  /// **'Fresh stems and soft light, pressed gently onto the page.'**
  String get aboutLittleBlooms;

  /// No description provided for @aboutModernMoments.
  ///
  /// In en, this message translates to:
  /// **'Clean lines and open space for the everyday scenes you love.'**
  String get aboutModernMoments;

  /// No description provided for @aboutDearSummer.
  ///
  /// In en, this message translates to:
  /// **'Long days, salty hair and the friends who made them golden.'**
  String get aboutDearSummer;

  /// No description provided for @aboutGoldenHour.
  ///
  /// In en, this message translates to:
  /// **'Soft evening light framed by fine editorial rules and gallery proportions.'**
  String get aboutGoldenHour;

  /// No description provided for @aboutPressedLinen.
  ///
  /// In en, this message translates to:
  /// **'Quiet greens on soft linen, for slow and simple days.'**
  String get aboutPressedLinen;

  /// No description provided for @aboutEveningToast.
  ///
  /// In en, this message translates to:
  /// **'Candlelit tables and raised glasses, kept for years to come.'**
  String get aboutEveningToast;

  /// No description provided for @aboutWildflowerPost.
  ///
  /// In en, this message translates to:
  /// **'A walk through tall grass, sent home with love.'**
  String get aboutWildflowerPost;

  /// No description provided for @aboutSomewhereNew.
  ///
  /// In en, this message translates to:
  /// **'Clean alpine air, open roads, and crisp postage markings for your next trip.'**
  String get aboutSomewhereNew;

  /// No description provided for @aboutVintageAir.
  ///
  /// In en, this message translates to:
  /// **'Sun-faded tones from the golden days of air mail.'**
  String get aboutVintageAir;

  /// No description provided for @aboutCoastalPost.
  ///
  /// In en, this message translates to:
  /// **'Bright steps, blue water and a postcard from the shore.'**
  String get aboutCoastalPost;

  /// No description provided for @aboutBotanical.
  ///
  /// In en, this message translates to:
  /// **'A pressed-flower page for gardens, markets and bouquets.'**
  String get aboutBotanical;

  /// No description provided for @aboutCleanFrame.
  ///
  /// In en, this message translates to:
  /// **'Just your photo, a fine line and plenty of room to breathe.'**
  String get aboutCleanFrame;

  /// No description provided for @aboutAtelier.
  ///
  /// In en, this message translates to:
  /// **'Gallery tones and warm paper for your most striking photos.'**
  String get aboutAtelier;

  /// No description provided for @aboutKeepsake.
  ///
  /// In en, this message translates to:
  /// **'For the evenings you will still be talking about next year.'**
  String get aboutKeepsake;

  /// No description provided for @linkUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This isn\'t available in this version yet.'**
  String get linkUnavailable;

  /// No description provided for @linkNotOpened.
  ///
  /// In en, this message translates to:
  /// **'This page could not be opened. Try again.'**
  String get linkNotOpened;

  /// No description provided for @supportAddress.
  ///
  /// In en, this message translates to:
  /// **'Write to us at {address}'**
  String supportAddress(String address);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'bn',
    'de',
    'en',
    'es',
    'fr',
    'hi',
    'id',
    'it',
    'ja',
    'ko',
    'nl',
    'pl',
    'pt',
    'ru',
    'th',
    'tr',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hant':
            return AppLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bn':
      return AppLocalizationsBn();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'th':
      return AppLocalizationsTh();
    case 'tr':
      return AppLocalizationsTr();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
