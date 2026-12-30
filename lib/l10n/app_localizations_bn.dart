// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appTitle => 'Postmark';

  @override
  String get brandName => 'POSTMARK';

  @override
  String get cancel => 'বাতিল';

  @override
  String get save => 'সেভ করুন';

  @override
  String get close => 'বন্ধ করুন';

  @override
  String get back => 'ফিরে যান';

  @override
  String get premium => 'প্রিমিয়াম';

  @override
  String get navHome => 'হোম';

  @override
  String get navExplore => 'খুঁজুন';

  @override
  String get navCreate => 'তৈরি';

  @override
  String get navCollection => 'সংগ্রহ';

  @override
  String get navSettings => 'সেটিংস';

  @override
  String get createNewStamp => 'নতুন ডাকটিকিট তৈরি করুন';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get skip => 'এড়িয়ে যান';

  @override
  String get continueLabel => 'চালিয়ে যান';

  @override
  String get getStarted => 'শুরু করুন';

  @override
  String get tagline => 'মুহূর্তগুলো স্মরণীয় করুন।';

  @override
  String get preparingMemories => 'আপনার স্মৃতি প্রস্তুত হচ্ছে';

  @override
  String onboardingStep(int step, int total) {
    return 'পৃষ্ঠা $step / $total';
  }

  @override
  String get onboarding1Title => 'আপনার ছবি,\nএবার ডাকটিকিট।';

  @override
  String get onboarding1Body =>
      'প্রিয় মুহূর্তগুলোকে ছোট্ট সুন্দর স্মারকে বদলে দিন। নিজের মতো স্টাইলে নিজের ডাকটিকিট তৈরি করুন।';

  @override
  String get onboarding2Title => 'ছোট ছোট মুহূর্ত।\nসুন্দর করে গোছানো।';

  @override
  String get onboarding2Body =>
      'নিজের অ্যালবাম বানান, প্রিয় ডাকটিকিট সাজান আর রাখার মতো স্মৃতির সংগ্রহ গড়ুন।';

  @override
  String get onboarding3Title => 'আপনার স্মৃতি,\nসবসময় আপনারই।';

  @override
  String get onboarding3Body =>
      'ডাকটিকিট আপনার ফোনেই থাকে। Google Drive-এ ব্যাকআপ নিন এবং দরকার হলে ফিরিয়ে আনুন।';

  @override
  String get travelCollection => 'ভ্রমণ সংগ্রহ';

  @override
  String get momentsAndPlaces => 'মুহূর্ত ও জায়গা';

  @override
  String memoriesCount(String n) {
    return '$nটি স্মৃতি';
  }

  @override
  String get travels => 'ভ্রমণগুলো';

  @override
  String get family => 'পরিবার';

  @override
  String get moments => 'মুহূর্ত';

  @override
  String get privateAlbum => 'ব্যক্তিগত অ্যালবাম';

  @override
  String get onDevice => 'ফোনে';

  @override
  String get backup => 'ব্যাকআপ';

  @override
  String get restore => 'ফিরিয়ে আনুন';

  @override
  String get storedOnDevice => 'আপনার ফোনে রাখা। ব্যাকআপ আপনি যখন চান।';

  @override
  String get yourMemoryStudio => 'আপনার স্মৃতির স্টুডিও';

  @override
  String get homeTitle => 'স্মরণীয় কিছু তৈরি করুন।';

  @override
  String get homeSubtitle => 'প্রিয় ছবিকে সংগ্রহে রাখার মতো ডাকটিকিট বানান।';

  @override
  String get nextMemoryAwaits => 'আপনার পরের স্মৃতি অপেক্ষায়।';

  @override
  String get createStamp => 'ডাকটিকিট তৈরি';

  @override
  String get exploreTemplates => 'টেমপ্লেট দেখুন';

  @override
  String get findYourStyle => 'নিজের স্টাইল খুঁজুন';

  @override
  String get seeAll => 'সব দেখুন';

  @override
  String get viewAll => 'সব দেখান';

  @override
  String get yourCollection => 'আপনার সংগ্রহ';

  @override
  String get memoriesWillLiveHere => 'আপনার স্মৃতি এখানে থাকবে।';

  @override
  String get createCollection => 'সংগ্রহ তৈরি করুন';

  @override
  String get styleVintage => 'ভিনটেজ';

  @override
  String get styleTravel => 'ভ্রমণ';

  @override
  String get styleFloral => 'ফুলেল';

  @override
  String get styleMinimal => 'মিনিমাল';

  @override
  String albumCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি অ্যালবাম',
      one: '$nটি অ্যালবাম',
    );
    return '$_temp0';
  }

  @override
  String stampCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি ডাকটিকিট',
      one: '$nটি ডাকটিকিট',
    );
    return '$_temp0';
  }

  @override
  String unsortedStampCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'অ্যালবাম ছাড়া $nটি ডাকটিকিট',
      one: 'অ্যালবাম ছাড়া $nটি ডাকটিকিট',
    );
    return '$_temp0';
  }

  @override
  String albumsAndStamps(String albums, String stamps) {
    return '$albums · $stamps';
  }

  @override
  String get stampLibrary => 'ডাকটিকিটের লাইব্রেরি';

  @override
  String get exploreTitle => 'নিজের স্টাইল খুঁজুন।';

  @override
  String get exploreSubtitle => 'প্রতিটি ছোট স্মৃতির জন্য সুন্দর ডিজাইন।';

  @override
  String get searchTemplatesHint => 'স্টাইল, থিম খুঁজুন...';

  @override
  String get searchTemplatesLabel => 'ডাকটিকিটের স্টাইল ও থিম খুঁজুন';

  @override
  String get clearSearch => 'খোঁজা মুছুন';

  @override
  String get filterAll => 'সব';

  @override
  String get free => 'ফ্রি';

  @override
  String get filter => 'ফিল্টার';

  @override
  String get editorsPick => 'সম্পাদকের পছন্দ';

  @override
  String get editorsPickTitle => 'সব জায়গার ছোট্ট একটি টুকরো';

  @override
  String get editorsPickBody => 'ভ্রমণ থেকে অনুপ্রাণিত সুন্দর একটি সংগ্রহ।';

  @override
  String get exploreCollection => 'সংগ্রহ দেখুন';

  @override
  String get exploreDesigns => 'ডিজাইন দেখুন';

  @override
  String get noStampsFound => 'কোনো ডাকটিকিট পাওয়া যায়নি।';

  @override
  String get noStampsFoundBody => 'অন্য কিছু খুঁজুন বা অন্য স্টাইল দেখুন।';

  @override
  String get freshlyAdded => 'সদ্য যোগ হয়েছে';

  @override
  String get freshlyAddedBody => 'আপনার পরের স্মৃতির জন্য নতুন ডিজাইন।';

  @override
  String get newLabel => 'নতুন';

  @override
  String get filterAndSort => 'ফিল্টার ও সাজানো';

  @override
  String get format => 'ফরম্যাট';

  @override
  String get style => 'স্টাইল';

  @override
  String get sortBy => 'সাজান';

  @override
  String get clearAll => 'সব মুছুন';

  @override
  String get apply => 'প্রয়োগ করুন';

  @override
  String get template => 'টেমপ্লেট';

  @override
  String get addToFavourites => 'প্রিয়তে যোগ করুন';

  @override
  String get removeFromFavourites => 'প্রিয় থেকে সরান';

  @override
  String get savedToFavourites => 'প্রিয়তে সেভ হয়েছে';

  @override
  String get removedFromFavourites => 'প্রিয় থেকে সরানো হয়েছে';

  @override
  String get shareTemplatePreview => 'টেমপ্লেটের প্রিভিউ শেয়ার করুন';

  @override
  String get designPreview => 'ডিজাইনের প্রিভিউ';

  @override
  String get original => 'মূল';

  @override
  String get alternate => 'বিকল্প';

  @override
  String get photoWillReplace => 'নমুনা ছবির জায়গায় আপনার ছবি বসবে।';

  @override
  String get specifications => 'বিবরণ';

  @override
  String get specOrientation => 'দিক';

  @override
  String get specShape => 'আকৃতি';

  @override
  String get specPhotoLayout => 'ছবির বিন্যাস';

  @override
  String get specDesignStyle => 'ডিজাইনের স্টাইল';

  @override
  String get specBorder => 'প্রান্ত';

  @override
  String get whatsIncluded => 'যা যা আছে';

  @override
  String get youMightAlsoLike => 'এগুলোও ভালো লাগতে পারে';

  @override
  String get unlockPremium => 'প্রিমিয়াম খুলুন';

  @override
  String get useThisTemplate => 'এই টেমপ্লেট নিন';

  @override
  String get exploreFreeTemplates => 'ফ্রি টেমপ্লেট দেখুন';

  @override
  String get postmarkStudio => 'Postmark Studio';

  @override
  String get unlockAllDesigns => 'সব ডিজাইন খুলুন';

  @override
  String get unlockAllDesignsBody =>
      'সব টেমপ্লেট, বিশেষ প্রান্ত আর বাছাই করা ভ্রমণ সংস্করণ সীমাহীনভাবে ব্যবহার করুন।';

  @override
  String get unlockAndUse => 'খুলে এই টেমপ্লেট নিন';

  @override
  String get planYearly => 'বার্ষিক';

  @override
  String get planMonthly => 'মাসিক';

  @override
  String get planWeekly => 'সাপ্তাহিক';

  @override
  String pricePerYear(String price) {
    return '$price / বছর';
  }

  @override
  String pricePerMonth(String price) {
    return '$price / মাস';
  }

  @override
  String pricePerWeek(String price) {
    return '$price / সপ্তাহ';
  }

  @override
  String designCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি ডিজাইন',
      one: '$nটি ডিজাইন',
    );
    return '$_temp0';
  }

  @override
  String get newStamp => 'নতুন ডাকটিকিট';

  @override
  String get chooseYourPhoto => 'আপনার ছবি বাছুন।';

  @override
  String get chooseYourPhotoBody =>
      'যে মুহূর্তকে ডাকটিকিট বানাতে চান সেটি বাছুন।';

  @override
  String get yourSelectedTemplate => 'আপনার বাছাই করা টেমপ্লেট';

  @override
  String get change => 'বদলান';

  @override
  String get chooseFromGallery => 'গ্যালারি থেকে বাছুন';

  @override
  String get selectFromPhotos => 'আপনার ছবি থেকে বাছুন';

  @override
  String get takeAPhoto => 'ছবি তুলুন';

  @override
  String get captureNewMoment => 'নতুন মুহূর্ত ধরে রাখুন';

  @override
  String get recentPhotos => 'সাম্প্রতিক ছবি';

  @override
  String get recent => 'সাম্প্রতিক';

  @override
  String get albums => 'অ্যালবাম';

  @override
  String get photos => 'ছবিগুলো';

  @override
  String get screenshots => 'স্ক্রিনশট';

  @override
  String get noPhotosYet => 'এখনও কোনো ছবি নেই।';

  @override
  String get noPhotosYetBody => 'ফোন থেকে ছবি বাছুন বা নতুন মুহূর্ত ধরে রাখুন।';

  @override
  String get selectedPhoto => 'বাছাই করা ছবি';

  @override
  String get removeSelectedPhoto => 'বাছাই করা ছবি সরান';

  @override
  String get photoStaysOnDevice => 'আপনার ছবি আপনার ফোনেই থাকে।';

  @override
  String get photoAlbums => 'ছবির অ্যালবাম';

  @override
  String get chooseMorePhotos => 'আরও ছবি বাছুন';

  @override
  String photoSize(String width, String height, String format) {
    return '$width × $height · $format';
  }

  @override
  String photoCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি ছবি',
      one: '$nটি ছবি',
    );
    return '$_temp0';
  }

  @override
  String photoTile(int n) {
    return 'ছবি $n';
  }

  @override
  String get closeCamera => 'ক্যামেরা বন্ধ করুন';

  @override
  String get flash => 'ফ্ল্যাশ';

  @override
  String get auto => 'অটো';

  @override
  String get on => 'চালু';

  @override
  String get off => 'বন্ধ';

  @override
  String get toggleGrid => 'গ্রিড দেখান বা লুকান';

  @override
  String get moreCameraOptions => 'ক্যামেরার আরও বিকল্প';

  @override
  String get timer => 'টাইমার';

  @override
  String get grid => 'গ্রিড';

  @override
  String get aspectRatio => 'অনুপাত';

  @override
  String get cameraSettings => 'ক্যামেরা সেটিংস';

  @override
  String get cameraAccessNeeded => 'ক্যামেরার অনুমতি দরকার';

  @override
  String get cameraAccessNeededBody =>
      'ডাকটিকিটের জন্য ছবি তুলতে ক্যামেরার অনুমতি দিন।';

  @override
  String get tryAgain => 'আবার চেষ্টা করুন';

  @override
  String get useGallery => 'গ্যালারি ব্যবহার করুন';

  @override
  String get openPhotoSelection => 'ছবি বাছাই খুলুন';

  @override
  String get capturePhoto => 'ছবি তুলে নিন';

  @override
  String get switchCamera => 'সামনের বা পেছনের ক্যামেরা বদলান';

  @override
  String get photoMode => 'ছবি';

  @override
  String get portraitMode => 'পোর্ট্রেট';

  @override
  String get cameraFailed => 'ছবি তোলা যায়নি। আবার চেষ্টা করুন।';

  @override
  String labelValue(String label, String value) {
    return '$label: $value';
  }

  @override
  String get retake => 'আবার তুলুন';

  @override
  String get editPhoto => 'ছবি সম্পাদনা';

  @override
  String get replace => 'বদলে দিন';

  @override
  String get replacePhoto => 'ছবি বদলান';

  @override
  String get takeNewPhoto => 'নতুন ছবি তুলুন';

  @override
  String get stampShape => 'ডাকটিকিটের আকৃতি';

  @override
  String get stampSize => 'ডাকটিকিটের মাপ';

  @override
  String get shapePortrait => 'লম্বালম্বি';

  @override
  String get shapeLandscape => 'আড়াআড়ি';

  @override
  String get shapeSquare => 'চৌকো';

  @override
  String get shapeCircle => 'গোল';

  @override
  String get sizeSmall => 'ছোট';

  @override
  String get sizeMedium => 'মাঝারি';

  @override
  String get sizeLarge => 'বড়';

  @override
  String sizeInMm(String width, String height) {
    return '$width×$height মিমি';
  }

  @override
  String get chooseAStyle => 'স্টাইল বাছুন';

  @override
  String get seeAllTitle => 'সব দেখুন';

  @override
  String get continueToEditor => 'এডিটরে যান';

  @override
  String get reset => 'রিসেট';

  @override
  String get crop => 'ছাঁটুন';

  @override
  String get rotate => 'ঘোরান';

  @override
  String get flip => 'উল্টান';

  @override
  String get brightness => 'উজ্জ্বলতা';

  @override
  String get contrast => 'কনট্রাস্ট';

  @override
  String get saturation => 'রঙের গাঢ়তা';

  @override
  String timerSeconds(int n) {
    return '$n সে';
  }

  @override
  String get stampSetup => 'ডাকটিকিট সেটআপ';

  @override
  String get makeItYours => 'নিজের করে নিন';

  @override
  String get shapeYourStamp => 'ডাকটিকিটকে রূপ দিন।';

  @override
  String get shapeYourStampBody =>
      'এমন ফরম্যাট বাছুন যা আপনার স্মৃতিকে নিজস্ব চরিত্র দেয়।';

  @override
  String get livePreview => 'লাইভ প্রিভিউ';

  @override
  String get chooseYourShape => 'আকৃতি বাছুন';

  @override
  String get selectYourSize => 'মাপ বাছুন';

  @override
  String get customSize => 'নিজের মাপ';

  @override
  String get sizeSmallHint => 'ছোটখাটো';

  @override
  String get sizeMediumHint => 'প্রস্তাবিত';

  @override
  String get sizeLargeHint => 'বেশি খুঁটিনাটি';

  @override
  String get photoFraming => 'ছবির ফ্রেমিং';

  @override
  String get adjustPhoto => 'ছবি ঠিক করুন';

  @override
  String get adjustPhotoHint => 'জায়গামতো বসাতে ছবি টানুন বা পিঞ্চ করুন';

  @override
  String get done => 'হয়ে গেছে';

  @override
  String get fillFrame => 'ফ্রেম ভরুন';

  @override
  String get fillFrameHint => 'প্রান্ত থেকে প্রান্ত';

  @override
  String get fitPhoto => 'পুরো ছবি';

  @override
  String get fitPhotoHint => 'সম্পূর্ণ ছবি';

  @override
  String get detailShape => 'আকৃতি';

  @override
  String get detailSize => 'মাপ';

  @override
  String get detailRatio => 'অনুপাত';

  @override
  String get detailExport => 'এক্সপোর্ট';

  @override
  String get printAndWeb => 'প্রিন্ট ও ওয়েব';

  @override
  String get templateDefaultsRestored => 'টেমপ্লেটের সেটিংস ফিরে এসেছে';

  @override
  String get premiumCustomDimensions => 'প্রিমিয়াম নিজস্ব মাপ';

  @override
  String get customStampSize => 'ডাকটিকিটের নিজস্ব মাপ';

  @override
  String get lockRatio => 'অনুপাত লক';

  @override
  String get width => 'প্রস্থ';

  @override
  String get height => 'উচ্চতা';

  @override
  String recommendedRange(String min, String max, String unit) {
    return 'প্রস্তাবিত সীমা: $min – $max $unit।';
  }

  @override
  String widthOutOfRange(String min, String max, String unit) {
    return 'প্রস্থ $min – $max $unit হতে হবে।';
  }

  @override
  String heightOutOfRange(String min, String max, String unit) {
    return 'উচ্চতা $min – $max $unit হতে হবে।';
  }

  @override
  String get applySize => 'মাপ প্রয়োগ করুন';

  @override
  String get customSizeApplied => 'নিজের মাপ প্রয়োগ হয়েছে';

  @override
  String get editor => 'এডিটর';

  @override
  String get closeEditor => 'এডিটর বন্ধ করুন';

  @override
  String get undo => 'শেষ বদল ফিরিয়ে নিন';

  @override
  String get redo => 'বদল আবার করুন';

  @override
  String get lightWorkspace => 'হালকা কাজের জায়গা';

  @override
  String get darkWorkspace => 'গাঢ় কাজের জায়গা';

  @override
  String get moreEditorOptions => 'এডিটরের আরও বিকল্প';

  @override
  String get zoomIn => 'বড় করুন';

  @override
  String get zoomOut => 'ছোট করুন';

  @override
  String get fit => 'ফিট';

  @override
  String get layers => 'স্তর';

  @override
  String get showGuides => 'গাইড দেখান';

  @override
  String get hideGuides => 'গাইড লুকান';

  @override
  String get resetDesign => 'ডিজাইন রিসেট করুন';

  @override
  String get saveDraft => 'খসড়া সেভ করুন';

  @override
  String get saveDraftMenu => 'খসড়া সেভ করুন';

  @override
  String get draftSaved => 'খসড়া ফোনে সেভ হয়েছে';

  @override
  String get selectPhotoLayer => 'ছবির স্তর বাছুন';

  @override
  String get selectCaptionLayer => 'ক্যাপশনের লেখা বদলান';

  @override
  String get editCaption => 'ক্যাপশন বদলান';

  @override
  String get toolPhoto => 'ছবি';

  @override
  String get toolFrame => 'ফ্রেম';

  @override
  String get toolBorder => 'প্রান্ত';

  @override
  String get toolBackground => 'পটভূমি';

  @override
  String get toolText => 'লেখা';

  @override
  String get toolElements => 'উপাদান';

  @override
  String get toolEffects => 'ইফেক্ট';

  @override
  String get toolLayout => 'বিন্যাস';

  @override
  String get photoAdjustments => 'ছবির সমন্বয়';

  @override
  String get restoreOriginal => 'মূল অবস্থায় ফেরান';

  @override
  String get photoRestored => 'ছবি মূল অবস্থায় ফিরেছে';

  @override
  String get flipHorizontal => 'আড়ে উল্টান';

  @override
  String get flipVertical => 'লম্বে উল্টান';

  @override
  String get warmth => 'উষ্ণতা';

  @override
  String get stampFrame => 'ডাকটিকিটের ফ্রেম';

  @override
  String get frameClassic => 'ক্লাসিক';

  @override
  String get frameMinimal => 'মিনিমাল';

  @override
  String get frameDouble => 'দ্বৈত';

  @override
  String get frameOrnate => 'অলংকৃত';

  @override
  String get perforatedBorder => 'ছিদ্রযুক্ত প্রান্ত';

  @override
  String get edgeStyle => 'প্রান্তের স্টাইল';

  @override
  String get edgeClassic => 'ক্লাসিক ছিদ্র';

  @override
  String get edgeFine => 'সূক্ষ্ম ছিদ্র';

  @override
  String get edgeScalloped => 'ঢেউখেলানো';

  @override
  String get edgeStraight => 'সোজা';

  @override
  String get stampPaperColour => 'ডাকটিকিটের কাগজের রং';

  @override
  String get artworkOnly => 'শুধু ডিজাইন';

  @override
  String get paperWhite => 'সাদা কাগজ';

  @override
  String get paperIvory => 'উষ্ণ আইভরি কাগজ';

  @override
  String get paperBlush => 'হালকা গোলাপি কাগজ';

  @override
  String get paperPeach => 'উষ্ণ পীচ কাগজ';

  @override
  String get paperSage => 'মৃদু সেজ কাগজ';

  @override
  String get paperButter => 'মাখন হলুদ কাগজ';

  @override
  String get typographyCaptions => 'অক্ষর ও ক্যাপশন';

  @override
  String get cycleCaption => 'ক্যাপশন পাল্টান';

  @override
  String get fontSerif => 'Instrument Serif';

  @override
  String get fontSans => 'Manrope';

  @override
  String get fontItalic => 'এডিটোরিয়াল ইটালিক';

  @override
  String get postalDetails => 'ডাকের খুঁটিনাটি ও স্টিকার';

  @override
  String get tapToToggle => 'চালু বা বন্ধ করতে ছুঁন';

  @override
  String get postmarkSeal => 'ডাকের সিল';

  @override
  String get destinationBadge => 'গন্তব্যের ব্যাজ';

  @override
  String get botanicalPack => 'উদ্ভিদ প্যাক';

  @override
  String get photoEffects => 'ছবির ইফেক্ট';

  @override
  String get photoOnly => 'শুধু ছবি';

  @override
  String get effectNatural => 'স্বাভাবিক';

  @override
  String get effectWarm => 'উষ্ণ ফিল্ম';

  @override
  String get effectVintage => 'মৃদু ভিনটেজ';

  @override
  String get effectMatte => 'ম্যাট';

  @override
  String get effectBw => 'সাদা-কালো';

  @override
  String get compositionLayout => 'কম্পোজিশন বিন্যাস';

  @override
  String get preservesPhoto => 'ছবি একই থাকে';

  @override
  String get layoutClassic => 'ক্লাসিক ডাকটিকিট';

  @override
  String get layoutFull => 'পুরো ফটো';

  @override
  String get layoutEditorial => 'এডিটোরিয়াল';

  @override
  String get stampLayers => 'ডাকটিকিটের স্তর';

  @override
  String get layerPostmark => 'ডাকের সিলের সজ্জা';

  @override
  String get layerTitle => 'শিরোনাম ও তারিখ';

  @override
  String get layerFrame => 'ভেতরের ফ্রেম';

  @override
  String get layerPhoto => 'মূল ছবি';

  @override
  String get layerPaper => 'কাগজের পটভূমি';

  @override
  String showLayer(String name) {
    return '$name দেখান';
  }

  @override
  String hideLayer(String name) {
    return '$name লুকান';
  }

  @override
  String styleCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি স্টাইল',
      one: '$nটি স্টাইল',
    );
    return '$_temp0';
  }

  @override
  String get saveStamp => 'ডাকটিকিট সেভ করুন';

  @override
  String get saving => 'সেভ হচ্ছে...';

  @override
  String get stampName => 'ডাকটিকিটের নাম';

  @override
  String get stampNameHint => 'ডাকটিকিটের একটি নাম দিন';

  @override
  String get clearStampName => 'ডাকটিকিটের নাম মুছুন';

  @override
  String get date => 'তারিখ';

  @override
  String get location => 'জায়গা';

  @override
  String get addLocation => 'জায়গা যোগ করুন';

  @override
  String get saveToCollection => 'সংগ্রহে সেভ করুন';

  @override
  String get newCollection => 'নতুন সংগ্রহ';

  @override
  String get collectionName => 'সংগ্রহের নাম';

  @override
  String get collectionNameHint => 'যেমন, গ্রীষ্ম 2026';

  @override
  String get createCollectionButton => 'সংগ্রহ তৈরি করুন';

  @override
  String get untitledStamp => 'নামহীন ডাকটিকিট';

  @override
  String createdNamed(String name) {
    return '“$name” তৈরি হয়েছে';
  }

  @override
  String savedTo(String name) {
    return '$name-এ সেভ হয়েছে';
  }

  @override
  String get stampSavedLocally => 'ডাকটিকিট ফোনে সেভ হয়েছে';

  @override
  String get stampNotSaved => 'ডাকটিকিট সেভ করা যায়নি। আবার চেষ্টা করুন।';

  @override
  String get collectionNotCreated =>
      'সংগ্রহ তৈরি করা যায়নি। আবার চেষ্টা করুন।';

  @override
  String get myCollections => 'আমার সংগ্রহ';

  @override
  String get createNewCollection => 'নতুন সংগ্রহ তৈরি করুন';

  @override
  String get searchCollections => 'সংগ্রহ খুঁজুন';

  @override
  String get gridView => 'গ্রিডে দেখুন';

  @override
  String get listView => 'তালিকায় দেখুন';

  @override
  String get sortCollections => 'সংগ্রহ সাজান';

  @override
  String get sortRecent => 'সাম্প্রতিক';

  @override
  String get sortRecentLong => 'সম্প্রতি বদলানো';

  @override
  String get sortNewest => 'সবচেয়ে নতুন';

  @override
  String get sortAlphabetical => 'বর্ণানুক্রমে';

  @override
  String get sortAlphabeticalShort => 'A–Z';

  @override
  String get noAlbumsTitle => 'স্মৃতিগুলোকে একটি ঘর দিন।';

  @override
  String get noAlbumsBody =>
      'প্রিয় ডাকটিকিটগুলো নিজের অ্যালবামে গুছিয়ে রাখুন।';

  @override
  String noAlbumsMatch(String text) {
    return '“$text”-এর সাথে মেলে এমন সংগ্রহ নেই।';
  }

  @override
  String get unsorted => 'অ্যালবাম ছাড়া';

  @override
  String get unsortedBody => 'অ্যালবামের অপেক্ষায়';

  @override
  String get organize => 'গোছান';

  @override
  String collectionOptions(String name) {
    return '$name সংগ্রহের বিকল্প';
  }

  @override
  String get favourited => 'প্রিয়';

  @override
  String get rename => 'নাম বদলান';

  @override
  String get changeCover => 'কভার বদলান';

  @override
  String get favourite => 'প্রিয় করুন';

  @override
  String get removeFavourite => 'প্রিয় সরান';

  @override
  String get deleteAlbum => 'অ্যালবাম মুছুন';

  @override
  String addedToFavourites(String name) {
    return '“$name” প্রিয়তে যোগ হয়েছে';
  }

  @override
  String renamedTo(String name) {
    return 'নতুন নাম: “$name”';
  }

  @override
  String updatedCover(String name) {
    return '“$name”-এর কভার বদলেছে';
  }

  @override
  String get newCollectionTitle => 'নতুন সংগ্রহ';

  @override
  String get renameCollection => 'সংগ্রহের নাম বদলান';

  @override
  String get saveName => 'নাম সেভ করুন';

  @override
  String get albumName => 'অ্যালবামের নাম';

  @override
  String get albumNameHint => 'যেমন গ্রীষ্মের পোস্টকার্ড';

  @override
  String get coverPalette => 'কভারের রং';

  @override
  String get tintBlush => 'গোলাপি আভা';

  @override
  String get tintSage => 'সেজ আভা';

  @override
  String get tintButter => 'মাখন আভা';

  @override
  String get tintPaper => 'কাগজ আভা';

  @override
  String get untitledAlbum => 'নামহীন অ্যালবাম';

  @override
  String get changeCoverTitle => 'কভার বদলান';

  @override
  String get giveAlbumName => 'অ্যালবামের একটি নাম দিন';

  @override
  String get coverStyle => 'কভারের স্টাইল';

  @override
  String get useYourOwnPhoto => 'নিজের ছবি ব্যবহার করুন';

  @override
  String get addDescription => 'বিবরণ যোগ করুন (ঐচ্ছিক)';

  @override
  String get descriptionHint => 'এই অ্যালবাম নিয়ে ঐচ্ছিক নোট';

  @override
  String get coverFromGallery => 'গ্যালারি থেকে একটি ছবি বাছুন';

  @override
  String get coverCycle => 'তৈরি কভার পাল্টান';

  @override
  String get coverPhotoUpdated => 'কভারের ছবি বদলেছে';

  @override
  String get albumNotSaved => 'বদল সেভ করা যায়নি। আবার চেষ্টা করুন।';

  @override
  String get coverClassic => 'ক্লাসিক';

  @override
  String get coverTravel => 'ভ্রমণ';

  @override
  String get coverMinimal => 'মিনিমাল';

  @override
  String get coverFloral => 'ফুলেল';

  @override
  String get coverArtistic => 'শৈল্পিক';

  @override
  String get coverVintage => 'ভিনটেজ';

  @override
  String get justNow => 'এইমাত্র';

  @override
  String minutesAgo(int n) {
    return '$n মি আগে';
  }

  @override
  String hoursAgo(int n) {
    return '$n ঘ আগে';
  }

  @override
  String daysAgo(int n) {
    return '$n দিন আগে';
  }

  @override
  String weeksAgo(int n) {
    return '$n সপ্তাহ আগে';
  }

  @override
  String monthsAgo(int n) {
    return '$n মাস আগে';
  }

  @override
  String yearsAgo(int n) {
    return '$n বছর আগে';
  }

  @override
  String albumDeleted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'অ্যালবাম মোছা হয়েছে · $nটি ডাকটিকিট “অ্যালবাম ছাড়া”-তে গেছে',
      one: 'অ্যালবাম মোছা হয়েছে · $nটি ডাকটিকিট “অ্যালবাম ছাড়া”-তে গেছে',
      zero: 'অ্যালবাম মোছা হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String get collectionMenu => 'সংগ্রহের বিকল্প';

  @override
  String get editCollection => 'সংগ্রহ সম্পাদনা';

  @override
  String get renameCollectionTitle => 'সংগ্রহের নাম বদলান';

  @override
  String get deleteCollection => 'সংগ্রহ মুছুন';

  @override
  String get collectionCoverUpdated => 'সংগ্রহের কভার বদলেছে';

  @override
  String get albumDeletedKept => 'অ্যালবাম মোছা হয়েছে · ডাকটিকিট রয়ে গেছে';

  @override
  String get stampsHeading => 'ডাকটিকিট';

  @override
  String get sortStamps => 'ডাকটিকিট সাজান';

  @override
  String get sortOldest => 'সবচেয়ে পুরোনো';

  @override
  String get sortName => 'নাম';

  @override
  String get nothingCollected => 'এখনও এখানে কিছু নেই।';

  @override
  String get addStamp => 'ডাকটিকিট যোগ';

  @override
  String stampOptions(String name) {
    return '$name-এর বিকল্প';
  }

  @override
  String get edit => 'সম্পাদনা';

  @override
  String get moveToAnother => 'অন্য সংগ্রহে সরান';

  @override
  String get moveToCollectionMenu => 'সংগ্রহে সরান';

  @override
  String get moveToCollection => 'সংগ্রহে সরান';

  @override
  String get duplicate => 'কপি করুন';

  @override
  String get removeFromCollection => 'সংগ্রহ থেকে সরান';

  @override
  String get deleteStamp => 'ডাকটিকিট মুছুন';

  @override
  String get delete => 'মুছুন';

  @override
  String get deleteAlbumTitle => 'অ্যালবাম মুছবেন?';

  @override
  String deleteAlbumBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'এর $nটি ডাকটিকিট মুছবে না, “অ্যালবাম ছাড়া”-তে যাবে।',
      one: 'এর $nটি ডাকটিকিট মুছবে না, “অ্যালবাম ছাড়া”-তে যাবে।',
      zero: 'এই অ্যালবামে কোনো ডাকটিকিট নেই।',
    );
    return '$_temp0';
  }

  @override
  String get deleteStampTitle => 'ডাকটিকিট মুছবেন?';

  @override
  String get deleteStampBody => 'ডাকটিকিটটি লাইব্রেরি থেকে চিরতরে মুছে যাবে।';

  @override
  String get removeStampBody => 'ডাকটিকিটটি লাইব্রেরি থেকে চিরতরে সরে যাবে।';

  @override
  String duplicated(String name) {
    return '“$name” কপি হয়েছে';
  }

  @override
  String removedFromAlbum(String name) {
    return '“$name” অ্যালবাম থেকে সরানো হয়েছে · ডাকটিকিট আছে';
  }

  @override
  String deletedNamed(String name) {
    return '“$name” মোছা হয়েছে';
  }

  @override
  String get stampDeleted => 'ডাকটিকিট মোছা হয়েছে';

  @override
  String movedTo(String name) {
    return '$name-এ সরানো হয়েছে';
  }

  @override
  String get renameStamp => 'ডাকটিকিটের নাম বদলান';

  @override
  String get toggleFavourite => 'প্রিয় চালু বা বন্ধ করুন';

  @override
  String get stampAddedToFavourites => 'প্রিয়তে যোগ হয়েছে';

  @override
  String get moreOptionsMenu => 'আরও বিকল্প';

  @override
  String get openFullScreen => 'পুরো স্ক্রিনে ডাকটিকিট দেখুন';

  @override
  String get closeFullScreen => 'পুরো স্ক্রিন বন্ধ করুন';

  @override
  String get zoomStamp => 'ডাকটিকিট বড় করে দেখুন';

  @override
  String get share => 'শেয়ার';

  @override
  String get shareStamp => 'ডাকটিকিট শেয়ার করুন';

  @override
  String get instagramStory => 'Instagram স্টোরি';

  @override
  String get instagramPost => 'Instagram পোস্ট';

  @override
  String get moreApps => 'আরও অ্যাপ';

  @override
  String get removeLabel => 'POSTMARK লেবেল সরান';

  @override
  String get savedToGallery => 'গ্যালারিতে সেভ হয়েছে';

  @override
  String get imageUnavailable => 'ছবির ফাইল পাওয়া যায়নি';

  @override
  String get settingsTitle => 'সেটিংস';

  @override
  String get appearance => 'চেহারা';

  @override
  String get accentColour => 'মূল রং';

  @override
  String get accentCoral => 'উষ্ণ প্রবাল';

  @override
  String get accentLavender => 'ল্যাভেন্ডার';

  @override
  String get accentSage => 'সেজ';

  @override
  String get accentButter => 'মাখন';

  @override
  String get accentRose => 'গোলাপি';

  @override
  String get accentTeal => 'নীলচে সবুজ';

  @override
  String themeApplied(String name) {
    return '$name থিম প্রয়োগ হয়েছে';
  }

  @override
  String get editorAppearance => 'এডিটরের চেহারা';

  @override
  String get editorAppearanceNote => 'শুধু ডাকটিকিট এডিটরের জন্য';

  @override
  String get lightMode => 'হালকা';

  @override
  String get darkMode => 'গাঢ়';

  @override
  String get editorSetLight => 'এডিটর এখন হালকা মোডে';

  @override
  String get editorSetDark => 'এডিটর এখন গাঢ় মোডে';

  @override
  String get storageAndBackup => 'স্টোরেজ ও ব্যাকআপ';

  @override
  String get backupAndRestore => 'ব্যাকআপ ও ফেরানো';

  @override
  String get googleDrive => 'Google Drive';

  @override
  String get localStorage => 'ফোনের স্টোরেজ';

  @override
  String get calculating => 'হিসাব হচ্ছে...';

  @override
  String storageUsed(String size) {
    return '$size ব্যবহৃত';
  }

  @override
  String get storageRefreshed => 'স্টোরেজের হিসাব নতুন করা হয়েছে';

  @override
  String get preferences => 'পছন্দ';

  @override
  String get hapticFeedback => 'স্পর্শে কম্পন';

  @override
  String get hapticsOn => 'স্পর্শে কম্পন চালু হয়েছে';

  @override
  String get hapticsOff => 'স্পর্শে কম্পন বন্ধ হয়েছে';

  @override
  String get exportFormat => 'এক্সপোর্ট ফরম্যাট';

  @override
  String exportFormatSet(String format) {
    return 'ডিফল্ট এক্সপোর্ট: $format';
  }

  @override
  String get autoSaveDrafts => 'খসড়া নিজে থেকে সেভ';

  @override
  String get autoSaveOn => 'খসড়া নিজে থেকে সেভ হবে';

  @override
  String get autoSaveOff => 'খসড়া নিজে থেকে সেভ হবে না';

  @override
  String get appLanguage => 'অ্যাপের ভাষা';

  @override
  String languageSet(String name) {
    return 'ভাষা: $name';
  }

  @override
  String get postmarkPremium => 'POSTMARK Premium';

  @override
  String get managePremium => 'প্রিমিয়াম ব্যবস্থাপনা';

  @override
  String get aboutAndSupport => 'পরিচিতি ও সহায়তা';

  @override
  String get privacyPolicy => 'গোপনীয়তা নীতি';

  @override
  String get termsOfService => 'সেবার শর্তাবলি';

  @override
  String get contactSupport => 'সহায়তায় যোগাযোগ';

  @override
  String get ratePostmark => 'POSTMARK-কে রেটিং দিন';

  @override
  String get appVersionLabel => 'অ্যাপের ভার্সন';

  @override
  String versionValue(String version) {
    return 'v$version';
  }

  @override
  String sizeBytes(String n) {
    return '$n B';
  }

  @override
  String sizeKilobytes(String n) {
    return '$n KB';
  }

  @override
  String sizeMegabytes(String n) {
    return '$n MB';
  }

  @override
  String sizeGigabytes(String n) {
    return '$n GB';
  }

  @override
  String get notConnected => 'যুক্ত নয়';

  @override
  String get driveConnected => 'যুক্ত আছে';

  @override
  String get connectDrive => 'Drive যুক্ত করুন';

  @override
  String get disconnect => 'বিচ্ছিন্ন করুন';

  @override
  String get driveNowConnected => 'Google Drive যুক্ত হয়েছে';

  @override
  String get driveNowDisconnected => 'Google Drive বিচ্ছিন্ন হয়েছে';

  @override
  String get driveNotSetUp => 'এই ভার্সনে Google Drive ব্যাকআপ এখনও নেই।';

  @override
  String get driveOffline => 'ইন্টারনেট নেই। অনলাইনে এসে আবার চেষ্টা করুন।';

  @override
  String get driveFull => 'আপনার Google Drive ভরে গেছে।';

  @override
  String get driveAccessLost =>
      'Google Drive-এর আপনার অনুমতি দরকার। আবার যুক্ত করুন।';

  @override
  String get driveUnknown =>
      'Google Drive-এ সমস্যা হয়েছে। পরে আবার চেষ্টা করুন।';

  @override
  String get appDataBackup => 'অ্যাপের ডেটার ব্যাকআপ';

  @override
  String get lastBackup => 'শেষ ব্যাকআপ';

  @override
  String get never => 'কখনও না';

  @override
  String get backupSize => 'মাপ';

  @override
  String get backupStatus => 'অবস্থা';

  @override
  String get notBackedUp => 'ব্যাকআপ নেই';

  @override
  String get backupSuccess => 'সফল';

  @override
  String get backUpNow => 'এখনই ব্যাকআপ নিন';

  @override
  String get backingUp => 'ব্যাকআপ হচ্ছে...';

  @override
  String backingUpPercent(String percent) {
    return 'ব্যাকআপ হচ্ছে... $percent';
  }

  @override
  String get backupFailed => 'ব্যর্থ';

  @override
  String get backupSaved => 'ব্যাকআপ Google Drive-এ সেভ হয়েছে';

  @override
  String backupSavedWithout(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি ডাকটিকিট বাদে ব্যাকআপ হয়েছে, ছবি পাওয়া যায়নি',
      one: '$nটি ডাকটিকিট বাদে ব্যাকআপ হয়েছে, ছবি পাওয়া যায়নি',
    );
    return '$_temp0';
  }

  @override
  String get connectDriveFirst => 'ব্যাকআপ নিতে আগে Google Drive যুক্ত করুন';

  @override
  String get automaticBackup => 'স্বয়ংক্রিয় ব্যাকআপ';

  @override
  String get automaticBackupOn => 'স্বয়ংক্রিয় ব্যাকআপ চালু হয়েছে';

  @override
  String get automaticBackupOff => 'স্বয়ংক্রিয় ব্যাকআপ বন্ধ হয়েছে';

  @override
  String get frequency => 'কত ঘন ঘন';

  @override
  String get daily => 'প্রতিদিন';

  @override
  String get weekly => 'সাপ্তাহিক';

  @override
  String frequencySet(String name) {
    return 'ব্যাকআপ কত ঘন ঘন: $name';
  }

  @override
  String get previousBackups => 'আগের ব্যাকআপ';

  @override
  String backupCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি ব্যাকআপ',
      one: '$nটি ব্যাকআপ',
    );
    return '$_temp0';
  }

  @override
  String get noBackupsYet => 'এখনও কোনো ব্যাকআপ নেই।';

  @override
  String get backupActions => 'ব্যাকআপের কাজ';

  @override
  String get backupOptions => 'ব্যাকআপের বিকল্প';

  @override
  String get backupDeleted => 'ব্যাকআপ মোছা হয়েছে';

  @override
  String get restoreBackup => 'ব্যাকআপ ফিরিয়ে আনুন';

  @override
  String get restoreBackupBody =>
      'এই ব্যাকআপ ফিরিয়ে আনবেন? আপনার এখনকার সংগ্রহ বদলে যাবে।';

  @override
  String get restoringBackup => 'ডাকটিকিট ও সংগ্রহ ফেরানো হচ্ছে...';

  @override
  String get phoneFull => 'এই ফোনে যথেষ্ট খালি জায়গা নেই।';

  @override
  String get backupTooNew => 'এই ব্যাকআপ ফেরাতে POSTMARK আপডেট করুন';

  @override
  String get backupDamaged =>
      'এই ব্যাকআপ নষ্ট, ফেরানো যাবে না। আপনার সংগ্রহ আগের মতোই আছে।';

  @override
  String get backupBusy => 'ব্যাকআপ শেষ হওয়া পর্যন্ত অপেক্ষা করুন।';

  @override
  String get backupRestored => 'সংগ্রহ ফিরে এসেছে';

  @override
  String get closePremium => 'প্রিমিয়াম বন্ধ করুন';

  @override
  String get premiumHeadline => 'প্রতিটি স্মৃতি\nঅসাধারণ করুন।';

  @override
  String get premiumSubtitle => 'বিশেষ ডিজাইন আর আরও সৃজনশীল স্বাধীনতা পান।';

  @override
  String get benefitTemplates => 'বিশেষ টেমপ্লেট';

  @override
  String get benefitTemplatesNote => 'পুরো প্রিমিয়াম লাইব্রেরি।';

  @override
  String get benefitDesigns => 'উন্নত ডিজাইন';

  @override
  String get benefitDesignsNote => 'বিশেষ ফ্রেম ও টেক্সচার।';

  @override
  String get benefitFreedom => 'সৃজনশীল স্বাধীনতা';

  @override
  String get benefitFreedomNote => 'নিজের মাপ ও বিন্যাস।';

  @override
  String get benefitExport => 'হাই-রেজ এক্সপোর্ট';

  @override
  String get benefitExportNote => 'আরও বড়, আরও স্পষ্ট ছবি।';

  @override
  String get bestValue => 'সেরা দাম';

  @override
  String get yearlyAccess => 'প্রতি বছর নবায়ন হয়';

  @override
  String get monthlyAccess => 'প্রতি মাসে নবায়ন হয়';

  @override
  String get weeklyAccess => 'প্রতি সপ্তাহে নবায়ন হয়';

  @override
  String get yearlyBilling =>
      'Google Play দিয়ে প্রতি বছর পেমেন্ট। যেকোনো সময় বাতিল করুন।';

  @override
  String get monthlyBilling =>
      'Google Play দিয়ে প্রতি মাসে পেমেন্ট। যেকোনো সময় বাতিল করুন।';

  @override
  String get weeklyBilling =>
      'Google Play দিয়ে প্রতি সপ্তাহে পেমেন্ট। যেকোনো সময় বাতিল করুন।';

  @override
  String openingBilling(String plan) {
    return 'Google Play পেমেন্ট খুলছে ($plan)';
  }

  @override
  String get checkingPurchases => 'Google Play কেনাকাটা দেখা হচ্ছে...';

  @override
  String get restorePurchases => 'কেনাকাটা ফিরিয়ে আনুন';

  @override
  String get currentPlan => 'এখনকার প্ল্যান';

  @override
  String get premiumWelcome => 'POSTMARK Premium-এ স্বাগতম';

  @override
  String get premiumRestored => 'আপনার প্রিমিয়াম চালু আছে';

  @override
  String planChanged(String plan) {
    return 'আপনার প্ল্যান এখন: $plan';
  }

  @override
  String get alreadyYourPlan => 'এটিই আপনার প্ল্যান';

  @override
  String get haveCode => 'কোড আছে?';

  @override
  String get reviewCode => 'কোড';

  @override
  String get wrongCode => 'কোডটি ঠিক নয়। দেখে আবার চেষ্টা করুন।';

  @override
  String get reviewAccessOn => 'Premium চালু আছে (পর্যালোচনার জন্য)';

  @override
  String get turnOff => 'বন্ধ করুন';

  @override
  String get reviewAccessOff => 'পর্যালোচনার অ্যাক্সেস বন্ধ হয়েছে';

  @override
  String get noPurchasesFound => 'কোনো কেনাকাটা পাওয়া যায়নি';

  @override
  String get purchasePending =>
      'আপনার পেমেন্ট বাকি আছে। পৌঁছালে প্রিমিয়াম খুলবে।';

  @override
  String get purchaseFailed => 'কেনা সম্পূর্ণ হয়নি। আবার চেষ্টা করতে পারেন।';

  @override
  String get storeUnavailable =>
      'Google Play এখন পাওয়া যাচ্ছে না। পরে আবার চেষ্টা করুন।';

  @override
  String get terms => 'শর্তাবলি';

  @override
  String dateAndTime(String date, String time) {
    return '$date · $time';
  }

  @override
  String dateAndPlace(String date, String place) {
    return '$date · $place';
  }

  @override
  String twoParts(String first, String second) {
    return '$first · $second';
  }

  @override
  String copyName(String name) {
    return '$name (কপি)';
  }

  @override
  String get newAlbumTag => 'নতুন';

  @override
  String get albumTagFallback => 'অ্যালবাম';

  @override
  String sliderValue(String label, String value) {
    return '$label $value';
  }

  @override
  String get albumRecent => 'সাম্প্রতিক';

  @override
  String get albumCamera => 'ক্যামেরা';

  @override
  String get albumFavourites => 'প্রিয়';

  @override
  String get albumDownloads => 'ডাউনলোড';

  @override
  String get photoNotOpened => 'এই ছবি খোলা যাচ্ছে না। অন্য একটি বাছুন।';

  @override
  String get noRoomForPhoto =>
      'এই ছবির জন্য জায়গা নেই। জায়গা খালি করে আবার চেষ্টা করুন।';

  @override
  String get continueDraft => 'খসড়া চালিয়ে যাবেন?';

  @override
  String get draftOrNew =>
      'একটি ডাকটিকিট অসমাপ্ত আছে। নতুন শুরু করলে সেটি মুছে যাবে।';

  @override
  String get draftOrEdit =>
      'একটি ডাকটিকিট অসমাপ্ত আছে। এটি সম্পাদনা করলে সেটি মুছে যাবে।';

  @override
  String get draftOrStartOver =>
      'এই ডাকটিকিটে সেভ না করা বদল আছে। আবার শুরু করলে সেগুলো মুছে যাবে।';

  @override
  String get startNew => 'নতুন শুরু করুন';

  @override
  String get editThisOne => 'এটি সম্পাদনা করুন';

  @override
  String get startOver => 'আবার শুরু করুন';

  @override
  String get draftNotSaved =>
      'খসড়া সেভ করা যায়নি। জায়গা খালি করে আবার চেষ্টা করুন।';

  @override
  String get effectVivid => 'উজ্জ্বল';

  @override
  String get effectCinema => 'সিনেমা';

  @override
  String get effectCoolMist => 'ঠান্ডা কুয়াশা';

  @override
  String get effectRose => 'গোলাপি';

  @override
  String get effectSepia => 'সেপিয়া';

  @override
  String get effectDusk => 'গোধূলি';

  @override
  String get saveChangesTitle => 'বদলগুলো সেভ করবেন?';

  @override
  String get saveChangesBody => 'এগুলো এখনও খসড়ায় রাখা হয়নি।';

  @override
  String get discard => 'বাদ দিন';

  @override
  String get madeWithPostmark => 'POSTMARK দিয়ে তৈরি';

  @override
  String get preparingImage => 'আপনার ডাকটিকিট প্রস্তুত হচ্ছে…';

  @override
  String get galleryRefused =>
      'ডাকটিকিট সেভ করতে ফোনের সেটিংসে POSTMARK-কে ছবি যোগ করার অনুমতি দিন।';

  @override
  String get noRoomForStamp =>
      'এই ডাকটিকিটের জন্য জায়গা নেই। জায়গা খালি করে আবার চেষ্টা করুন।';

  @override
  String get imageNotMade => 'ছবিটি তৈরি করা যায়নি। আবার চেষ্টা করুন।';

  @override
  String get bookView => 'বইয়ের মতো দেখুন';

  @override
  String get previousPage => 'আগের পৃষ্ঠা';

  @override
  String get nextPage => 'পরের পৃষ্ঠা';

  @override
  String openingOf(String n, String total) {
    return '$n / $total';
  }

  @override
  String openingLabel(String n, String total) {
    return 'পৃষ্ঠা $n / $total';
  }

  @override
  String bookPage(String n) {
    return 'পৃষ্ঠা $n';
  }

  @override
  String get titlePage => 'শিরোনাম পৃষ্ঠা';

  @override
  String bookImprint(String stamps, String years) {
    return '$stamps · $years';
  }

  @override
  String yearRange(String from, String to) {
    return '$from–$to';
  }

  @override
  String get styleArtistic => 'শৈল্পিক';

  @override
  String get styleMemories => 'স্মৃতি';

  @override
  String get styleCute => 'মিষ্টি';

  @override
  String get styleSpecialMoments => 'বিশেষ মুহূর্ত';

  @override
  String get styleNature => 'প্রকৃতি';

  @override
  String get styleDecorative => 'সজ্জিত';

  @override
  String get styleModern => 'আধুনিক';

  @override
  String get styleWarm => 'উষ্ণ';

  @override
  String get styleEditorial => 'এডিটোরিয়াল';

  @override
  String get styleClean => 'পরিচ্ছন্ন';

  @override
  String get shapeRectangular => 'আয়তাকার';

  @override
  String get orientationVertical => 'খাড়া';

  @override
  String get orientationHorizontal => 'অনুভূমিক';

  @override
  String get layoutFramed => 'ফ্রেমসহ';

  @override
  String get layoutFullFrame => 'ফ্রেমজোড়া';

  @override
  String get layoutDoubleFrame => 'দ্বৈত ফ্রেম';

  @override
  String get borderPerforated => 'ছিদ্রযুক্ত';

  @override
  String get featureBorder => 'ছিদ্রযুক্ত প্রান্ত';

  @override
  String get featurePostmark => 'ডাকের সিলের সজ্জা';

  @override
  String get featureDate => 'নিজের তারিখ';

  @override
  String get featureText => 'বদলানো যায় এমন লেখা';

  @override
  String get featurePhoto => 'ছবি বদলানো যায়';

  @override
  String get featureSerif => 'সেরিফ ক্যাপশন';

  @override
  String get featureTravelType => 'ভ্রমণের অক্ষর';

  @override
  String get featureAtelierType => 'আতেলিয়ে অক্ষর';

  @override
  String get sortPopular => 'জনপ্রিয়';

  @override
  String get sortRecentlyAdded => 'সম্প্রতি যোগ করা';

  @override
  String templateCollection(String category) {
    return '$category সংগ্রহ';
  }

  @override
  String get aboutSundayMemories =>
      'ছুটির উষ্ণ সকাল, রোদেলা ক্যাফের টেবিল আর শান্ত, চিরন্তন ফ্রেম।';

  @override
  String get aboutSomewhereBeautiful =>
      'যে জায়গা, যাত্রা আর মুহূর্ত আপনি কখনও ভুলতে চান না, তাদের জন্য।';

  @override
  String get aboutLittleBlooms =>
      'তাজা ডাঁটা আর নরম আলো, পাতায় আলতো করে চাপা।';

  @override
  String get aboutModernMoments =>
      'প্রতিদিনের প্রিয় দৃশ্যের জন্য পরিষ্কার রেখা আর খোলা জায়গা।';

  @override
  String get aboutDearSummer =>
      'লম্বা দিন, নোনা চুল আর যে বন্ধুরা দিনগুলোকে সোনালি করেছে।';

  @override
  String get aboutGoldenHour =>
      'সন্ধ্যার নরম আলো, সূক্ষ্ম রেখা আর গ্যালারির মতো অনুপাত।';

  @override
  String get aboutPressedLinen =>
      'নরম লিনেনে শান্ত সবুজ, ধীর ও সাদামাটা দিনের জন্য।';

  @override
  String get aboutEveningToast =>
      'মোমের আলোয় টেবিল আর উঁচু করা গ্লাস, বহু বছরের জন্য রাখা।';

  @override
  String get aboutWildflowerPost =>
      'লম্বা ঘাসের ভেতর হাঁটা, ভালোবাসায় বাড়ি পাঠানো।';

  @override
  String get aboutSomewhereNew =>
      'পাহাড়ের নির্মল বাতাস, খোলা পথ আর পরের ভ্রমণের জন্য স্পষ্ট ডাকের ছাপ।';

  @override
  String get aboutVintageAir => 'বিমান ডাকের সোনালি দিনের রোদে ফিকে হওয়া রং।';

  @override
  String get aboutCoastalPost =>
      'উজ্জ্বল সিঁড়ি, নীল জল আর তীর থেকে একটি পোস্টকার্ড।';

  @override
  String get aboutBotanical =>
      'বাগান, বাজার আর তোড়ার জন্য শুকনো ফুলের একটি পাতা।';

  @override
  String get aboutCleanFrame =>
      'শুধু আপনার ছবি, একটি সূক্ষ্ম রেখা আর অনেকটা খোলা জায়গা।';

  @override
  String get aboutAtelier =>
      'সবচেয়ে নজরকাড়া ছবির জন্য গ্যালারির রং আর উষ্ণ কাগজ।';

  @override
  String get aboutKeepsake => 'যে সন্ধ্যার কথা আগামী বছরও বলবেন, তার জন্য।';

  @override
  String get linkUnavailable => 'এই ভার্সনে এখনও নেই।';

  @override
  String get linkNotOpened => 'এই পৃষ্ঠা খোলা যায়নি। আবার চেষ্টা করুন।';

  @override
  String supportAddress(String address) {
    return 'আমাদের লিখুন: $address';
  }
}
