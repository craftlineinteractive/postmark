// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'Postmark';

  @override
  String get brandName => 'POSTMARK';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get save => 'सहेजें';

  @override
  String get close => 'बंद करें';

  @override
  String get back => 'वापस';

  @override
  String get premium => 'प्रीमियम';

  @override
  String get navHome => 'होम';

  @override
  String get navExplore => 'खोजें';

  @override
  String get navCreate => 'बनाएँ';

  @override
  String get navCollection => 'संग्रह';

  @override
  String get navSettings => 'सेटिंग';

  @override
  String get createNewStamp => 'नया टिकट बनाएँ';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get skip => 'छोड़ें';

  @override
  String get continueLabel => 'जारी रखें';

  @override
  String get getStarted => 'शुरू करें';

  @override
  String get tagline => 'पलों को यादगार बनाएँ।';

  @override
  String get preparingMemories => 'आपकी यादें तैयार हो रही हैं';

  @override
  String onboardingStep(int step, int total) {
    return 'पेज $step / $total';
  }

  @override
  String get onboarding1Title => 'आपकी तस्वीरें,\nअब डाक टिकट।';

  @override
  String get onboarding1Body =>
      'अपने पसंदीदा पलों को सुंदर निशानी में बदलें। अपनी पसंद की शैली में खुद के टिकट बनाएँ।';

  @override
  String get onboarding2Title => 'छोटे पल।\nखूबसूरती से सहेजे।';

  @override
  String get onboarding2Body =>
      'अपने एल्बम बनाएँ, पसंदीदा टिकट सजाएँ और सहेजने लायक यादों का संग्रह बनाएँ।';

  @override
  String get onboarding3Title => 'आपकी यादें,\nहमेशा आपकी।';

  @override
  String get onboarding3Body =>
      'आपके टिकट आपके फ़ोन पर रहते हैं। संग्रह का Google Drive पर बैकअप लें और जब चाहें वापस लाएँ।';

  @override
  String get travelCollection => 'यात्रा संग्रह';

  @override
  String get momentsAndPlaces => 'पल और जगहें';

  @override
  String memoriesCount(String n) {
    return '$n यादें';
  }

  @override
  String get travels => 'यात्राएँ';

  @override
  String get family => 'परिवार';

  @override
  String get moments => 'पल';

  @override
  String get privateAlbum => 'निजी एल्बम';

  @override
  String get onDevice => 'फ़ोन पर';

  @override
  String get backup => 'बैकअप';

  @override
  String get restore => 'वापस लाएँ';

  @override
  String get storedOnDevice => 'आपके फ़ोन पर सहेजा गया। बैकअप जब आप चाहें।';

  @override
  String get yourMemoryStudio => 'आपका यादों का स्टूडियो';

  @override
  String get homeTitle => 'कुछ यादगार बनाएँ।';

  @override
  String get homeSubtitle =>
      'पसंदीदा तस्वीरों को संग्रह लायक टिकटों में बदलें।';

  @override
  String get nextMemoryAwaits => 'आपकी अगली याद इंतज़ार में है।';

  @override
  String get createStamp => 'टिकट बनाएँ';

  @override
  String get exploreTemplates => 'टेम्पलेट देखें';

  @override
  String get findYourStyle => 'अपनी शैली खोजें';

  @override
  String get seeAll => 'सभी देखें';

  @override
  String get viewAll => 'सब दिखाएँ';

  @override
  String get yourCollection => 'आपका संग्रह';

  @override
  String get memoriesWillLiveHere => 'आपकी यादें यहाँ रहेंगी।';

  @override
  String get createCollection => 'संग्रह बनाएँ';

  @override
  String get styleVintage => 'विंटेज';

  @override
  String get styleTravel => 'यात्रा';

  @override
  String get styleFloral => 'फूल';

  @override
  String get styleMinimal => 'सादा';

  @override
  String albumCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n एल्बम',
      one: '$n एल्बम',
    );
    return '$_temp0';
  }

  @override
  String stampCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n टिकट',
      one: '$n टिकट',
    );
    return '$_temp0';
  }

  @override
  String unsortedStampCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n बिना एल्बम के टिकट',
      one: '$n बिना एल्बम का टिकट',
    );
    return '$_temp0';
  }

  @override
  String albumsAndStamps(String albums, String stamps) {
    return '$albums · $stamps';
  }

  @override
  String get stampLibrary => 'टिकट लाइब्रेरी';

  @override
  String get exploreTitle => 'अपनी शैली खोजें।';

  @override
  String get exploreSubtitle => 'हर छोटी याद के लिए सुंदर डिज़ाइन।';

  @override
  String get searchTemplatesHint => 'शैली, थीम खोजें...';

  @override
  String get searchTemplatesLabel => 'टिकट की शैली और थीम खोजें';

  @override
  String get clearSearch => 'खोज मिटाएँ';

  @override
  String get filterAll => 'सभी';

  @override
  String get free => 'मुफ़्त';

  @override
  String get filter => 'फ़िल्टर';

  @override
  String get editorsPick => 'संपादक की पसंद';

  @override
  String get editorsPickTitle => 'हर जगह का एक छोटा टुकड़ा';

  @override
  String get editorsPickBody => 'यात्रा से प्रेरित एक सुंदर संग्रह।';

  @override
  String get exploreCollection => 'संग्रह देखें';

  @override
  String get exploreDesigns => 'डिज़ाइन देखें';

  @override
  String get noStampsFound => 'कोई टिकट नहीं मिला।';

  @override
  String get noStampsFoundBody => 'कुछ और खोजें या कोई दूसरी शैली देखें।';

  @override
  String get freshlyAdded => 'अभी जोड़े गए';

  @override
  String get freshlyAddedBody => 'आपकी अगली याद के लिए नए डिज़ाइन।';

  @override
  String get newLabel => 'नया';

  @override
  String get filterAndSort => 'फ़िल्टर और क्रम';

  @override
  String get format => 'फ़ॉर्मेट';

  @override
  String get style => 'शैली';

  @override
  String get sortBy => 'क्रम';

  @override
  String get clearAll => 'सब हटाएँ';

  @override
  String get apply => 'लागू करें';

  @override
  String get template => 'टेम्पलेट';

  @override
  String get addToFavourites => 'पसंदीदा में जोड़ें';

  @override
  String get removeFromFavourites => 'पसंदीदा से हटाएँ';

  @override
  String get savedToFavourites => 'पसंदीदा में सहेजा गया';

  @override
  String get removedFromFavourites => 'पसंदीदा से हटाया गया';

  @override
  String get shareTemplatePreview => 'टेम्पलेट की झलक शेयर करें';

  @override
  String get designPreview => 'डिज़ाइन की झलक';

  @override
  String get original => 'मूल';

  @override
  String get alternate => 'दूसरा रूप';

  @override
  String get photoWillReplace => 'नमूना तस्वीर की जगह आपकी तस्वीर आएगी।';

  @override
  String get specifications => 'विवरण';

  @override
  String get specOrientation => 'दिशा';

  @override
  String get specShape => 'आकार';

  @override
  String get specPhotoLayout => 'तस्वीर का लेआउट';

  @override
  String get specDesignStyle => 'डिज़ाइन शैली';

  @override
  String get specBorder => 'किनारा';

  @override
  String get whatsIncluded => 'इसमें क्या है';

  @override
  String get youMightAlsoLike => 'यह भी पसंद आ सकता है';

  @override
  String get unlockPremium => 'प्रीमियम खोलें';

  @override
  String get useThisTemplate => 'यह टेम्पलेट चुनें';

  @override
  String get exploreFreeTemplates => 'मुफ़्त टेम्पलेट देखें';

  @override
  String get postmarkStudio => 'Postmark Studio';

  @override
  String get unlockAllDesigns => 'सभी टिकट डिज़ाइन खोलें';

  @override
  String get unlockAllDesignsBody =>
      'हर संग्रहणीय टेम्पलेट, खास किनारों और चुने हुए यात्रा संस्करणों का असीमित उपयोग।';

  @override
  String get unlockAndUse => 'खोलें और यह टेम्पलेट चुनें';

  @override
  String get planYearly => 'सालाना';

  @override
  String get planMonthly => 'मासिक';

  @override
  String get planWeekly => 'साप्ताहिक';

  @override
  String pricePerYear(String price) {
    return '$price / साल';
  }

  @override
  String pricePerMonth(String price) {
    return '$price / माह';
  }

  @override
  String pricePerWeek(String price) {
    return '$price / सप्ताह';
  }

  @override
  String designCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n डिज़ाइन',
      one: '$n डिज़ाइन',
    );
    return '$_temp0';
  }

  @override
  String get newStamp => 'नया टिकट';

  @override
  String get chooseYourPhoto => 'अपनी तस्वीर चुनें।';

  @override
  String get chooseYourPhotoBody => 'वह पल चुनें जिसे आप टिकट बनाना चाहें।';

  @override
  String get yourSelectedTemplate => 'आपका चुना टेम्पलेट';

  @override
  String get change => 'बदलें';

  @override
  String get chooseFromGallery => 'गैलरी से चुनें';

  @override
  String get selectFromPhotos => 'अपनी तस्वीरों में से चुनें';

  @override
  String get takeAPhoto => 'तस्वीर लें';

  @override
  String get captureNewMoment => 'नया पल कैद करें';

  @override
  String get recentPhotos => 'हाल की तस्वीरें';

  @override
  String get recent => 'हाल के';

  @override
  String get albums => 'एल्बम';

  @override
  String get photos => 'तस्वीरें';

  @override
  String get screenshots => 'स्क्रीनशॉट';

  @override
  String get noPhotosYet => 'अभी कोई तस्वीर नहीं।';

  @override
  String get noPhotosYetBody => 'फ़ोन से तस्वीर चुनें या नया पल कैद करें।';

  @override
  String get selectedPhoto => 'चुनी गई तस्वीर';

  @override
  String get removeSelectedPhoto => 'चुनी गई तस्वीर हटाएँ';

  @override
  String get photoStaysOnDevice => 'आपकी तस्वीर आपके फ़ोन पर ही रहती है।';

  @override
  String get photoAlbums => 'तस्वीरों के एल्बम';

  @override
  String get chooseMorePhotos => 'और तस्वीरें चुनें';

  @override
  String photoSize(String width, String height, String format) {
    return '$width × $height · $format';
  }

  @override
  String photoCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n तस्वीरें',
      one: '$n तस्वीर',
    );
    return '$_temp0';
  }

  @override
  String photoTile(int n) {
    return 'तस्वीर $n';
  }

  @override
  String get closeCamera => 'कैमरा बंद करें';

  @override
  String get flash => 'फ़्लैश';

  @override
  String get auto => 'ऑटो';

  @override
  String get on => 'चालू';

  @override
  String get off => 'बंद';

  @override
  String get toggleGrid => 'ग्रिड दिखाएँ या छिपाएँ';

  @override
  String get moreCameraOptions => 'कैमरे के और विकल्प';

  @override
  String get timer => 'टाइमर';

  @override
  String get grid => 'ग्रिड';

  @override
  String get aspectRatio => 'अनुपात';

  @override
  String get cameraSettings => 'कैमरा सेटिंग';

  @override
  String get cameraAccessNeeded => 'कैमरे की अनुमति चाहिए';

  @override
  String get cameraAccessNeededBody =>
      'अपने टिकट के लिए तस्वीर लेने हेतु कैमरे की अनुमति दें।';

  @override
  String get tryAgain => 'फिर कोशिश करें';

  @override
  String get useGallery => 'गैलरी खोलें';

  @override
  String get openPhotoSelection => 'तस्वीर चुनना खोलें';

  @override
  String get capturePhoto => 'तस्वीर खींचें';

  @override
  String get switchCamera => 'आगे या पीछे का कैमरा बदलें';

  @override
  String get photoMode => 'तस्वीर';

  @override
  String get portraitMode => 'पोर्ट्रेट';

  @override
  String get cameraFailed => 'तस्वीर नहीं ली जा सकी। फिर कोशिश करें।';

  @override
  String labelValue(String label, String value) {
    return '$label: $value';
  }

  @override
  String get retake => 'फिर से लें';

  @override
  String get editPhoto => 'तस्वीर संपादित करें';

  @override
  String get replace => 'बदलें';

  @override
  String get replacePhoto => 'तस्वीर बदलें';

  @override
  String get takeNewPhoto => 'नई तस्वीर लें';

  @override
  String get stampShape => 'टिकट का आकार';

  @override
  String get stampSize => 'टिकट का माप';

  @override
  String get shapePortrait => 'खड़ा';

  @override
  String get shapeLandscape => 'आड़ा';

  @override
  String get shapeSquare => 'चौकोर';

  @override
  String get shapeCircle => 'गोल';

  @override
  String get sizeSmall => 'छोटा';

  @override
  String get sizeMedium => 'मध्यम';

  @override
  String get sizeLarge => 'बड़ा';

  @override
  String sizeInMm(String width, String height) {
    return '$width×$height मिमी';
  }

  @override
  String get chooseAStyle => 'शैली चुनें';

  @override
  String get seeAllTitle => 'सभी देखें';

  @override
  String get continueToEditor => 'एडिटर पर जाएँ';

  @override
  String get reset => 'रीसेट';

  @override
  String get crop => 'काटें';

  @override
  String get rotate => 'घुमाएँ';

  @override
  String get flip => 'पलटें';

  @override
  String get brightness => 'चमक';

  @override
  String get contrast => 'कंट्रास्ट';

  @override
  String get saturation => 'रंग गहराई';

  @override
  String timerSeconds(int n) {
    return '$n से';
  }

  @override
  String get stampSetup => 'टिकट सेटअप';

  @override
  String get makeItYours => 'इसे अपना बनाएँ';

  @override
  String get shapeYourStamp => 'अपने टिकट को आकार दें।';

  @override
  String get shapeYourStampBody =>
      'ऐसा फ़ॉर्मेट चुनें जो आपकी याद को अपनी पहचान दे।';

  @override
  String get livePreview => 'लाइव झलक';

  @override
  String get chooseYourShape => 'आकार चुनें';

  @override
  String get selectYourSize => 'माप चुनें';

  @override
  String get customSize => 'अपना माप';

  @override
  String get sizeSmallHint => 'छोटा सा';

  @override
  String get sizeMediumHint => 'सुझाया गया';

  @override
  String get sizeLargeHint => 'ज़्यादा बारीकी';

  @override
  String get photoFraming => 'तस्वीर की फ़्रेमिंग';

  @override
  String get adjustPhoto => 'तस्वीर ठीक करें';

  @override
  String get adjustPhotoHint => 'जगह बदलने के लिए तस्वीर खींचें या पिंच करें';

  @override
  String get done => 'हो गया';

  @override
  String get fillFrame => 'फ़्रेम भरें';

  @override
  String get fillFrameHint => 'किनारे से किनारे तक';

  @override
  String get fitPhoto => 'पूरी तस्वीर';

  @override
  String get fitPhotoHint => 'पूरी छवि';

  @override
  String get detailShape => 'आकार';

  @override
  String get detailSize => 'माप';

  @override
  String get detailRatio => 'अनुपात';

  @override
  String get detailExport => 'एक्सपोर्ट';

  @override
  String get printAndWeb => 'प्रिंट और वेब';

  @override
  String get templateDefaultsRestored => 'टेम्पलेट की सेटिंग वापस आईं';

  @override
  String get premiumCustomDimensions => 'प्रीमियम: अपने माप';

  @override
  String get customStampSize => 'टिकट का अपना माप';

  @override
  String get lockRatio => 'अनुपात लॉक करें';

  @override
  String get width => 'चौड़ाई';

  @override
  String get height => 'ऊँचाई';

  @override
  String recommendedRange(String min, String max, String unit) {
    return 'सुझाई गई सीमा: $min – $max $unit।';
  }

  @override
  String widthOutOfRange(String min, String max, String unit) {
    return 'चौड़ाई $min – $max $unit होनी चाहिए।';
  }

  @override
  String heightOutOfRange(String min, String max, String unit) {
    return 'ऊँचाई $min – $max $unit होनी चाहिए।';
  }

  @override
  String get applySize => 'माप लागू करें';

  @override
  String get customSizeApplied => 'अपना माप लागू हुआ';

  @override
  String get editor => 'एडिटर';

  @override
  String get closeEditor => 'एडिटर बंद करें';

  @override
  String get undo => 'पिछला बदलाव वापस लें';

  @override
  String get redo => 'बदलाव दोहराएँ';

  @override
  String get lightWorkspace => 'हल्का कार्यक्षेत्र';

  @override
  String get darkWorkspace => 'गहरा कार्यक्षेत्र';

  @override
  String get moreEditorOptions => 'एडिटर के और विकल्प';

  @override
  String get zoomIn => 'बड़ा करें';

  @override
  String get zoomOut => 'छोटा करें';

  @override
  String get fit => 'फ़िट';

  @override
  String get layers => 'परतें';

  @override
  String get showGuides => 'गाइड दिखाएँ';

  @override
  String get hideGuides => 'गाइड छिपाएँ';

  @override
  String get resetDesign => 'डिज़ाइन रीसेट करें';

  @override
  String get saveDraft => 'ड्राफ़्ट सहेजें';

  @override
  String get saveDraftMenu => 'ड्राफ़्ट सहेजें';

  @override
  String get draftSaved => 'ड्राफ़्ट फ़ोन पर सहेजा गया';

  @override
  String get selectPhotoLayer => 'तस्वीर की परत चुनें';

  @override
  String get selectCaptionLayer => 'कैप्शन का टेक्स्ट बदलें';

  @override
  String get editCaption => 'कैप्शन बदलें';

  @override
  String get toolPhoto => 'तस्वीर';

  @override
  String get toolFrame => 'फ़्रेम';

  @override
  String get toolBorder => 'किनारा';

  @override
  String get toolBackground => 'बैकग्राउंड';

  @override
  String get toolText => 'टेक्स्ट';

  @override
  String get toolElements => 'चीज़ें';

  @override
  String get toolEffects => 'इफ़ेक्ट';

  @override
  String get toolLayout => 'लेआउट';

  @override
  String get photoAdjustments => 'तस्वीर में बदलाव';

  @override
  String get restoreOriginal => 'मूल रूप लौटाएँ';

  @override
  String get photoRestored => 'तस्वीर मूल रूप में लौटी';

  @override
  String get flipHorizontal => 'आड़ा पलटें';

  @override
  String get flipVertical => 'खड़ा पलटें';

  @override
  String get warmth => 'गर्माहट';

  @override
  String get stampFrame => 'टिकट का फ़्रेम';

  @override
  String get frameClassic => 'क्लासिक';

  @override
  String get frameMinimal => 'सादा';

  @override
  String get frameDouble => 'दोहरा';

  @override
  String get frameOrnate => 'सजावटी';

  @override
  String get perforatedBorder => 'छिद्रित किनारा';

  @override
  String get edgeStyle => 'किनारे की शैली';

  @override
  String get edgeClassic => 'क्लासिक छिद्र';

  @override
  String get edgeFine => 'बारीक छिद्र';

  @override
  String get edgeScalloped => 'लहरदार';

  @override
  String get edgeStraight => 'सीधा';

  @override
  String get stampPaperColour => 'टिकट के कागज़ का रंग';

  @override
  String get artworkOnly => 'सिर्फ़ डिज़ाइन';

  @override
  String get paperWhite => 'सफ़ेद कागज़';

  @override
  String get paperIvory => 'हल्का हाथीदाँत कागज़';

  @override
  String get paperBlush => 'हल्का गुलाबी कागज़';

  @override
  String get paperPeach => 'आड़ू रंग का कागज़';

  @override
  String get paperSage => 'हल्का हरा कागज़';

  @override
  String get paperButter => 'मक्खनी पीला कागज़';

  @override
  String get typographyCaptions => 'अक्षर और कैप्शन';

  @override
  String get cycleCaption => 'कैप्शन बदलते जाएँ';

  @override
  String get fontSerif => 'Instrument Serif';

  @override
  String get fontSans => 'Manrope';

  @override
  String get fontItalic => 'एडिटोरियल इटैलिक';

  @override
  String get postalDetails => 'डाक विवरण और स्टिकर';

  @override
  String get tapToToggle => 'चालू या बंद करने के लिए छुएँ';

  @override
  String get postmarkSeal => 'डाक मुहर';

  @override
  String get destinationBadge => 'जगह का बैज';

  @override
  String get botanicalPack => 'वनस्पति पैक';

  @override
  String get photoEffects => 'तस्वीर के इफ़ेक्ट';

  @override
  String get photoOnly => 'सिर्फ़ तस्वीर';

  @override
  String get effectNatural => 'स्वाभाविक';

  @override
  String get effectWarm => 'वार्म फ़िल्म';

  @override
  String get effectVintage => 'हल्का विंटेज';

  @override
  String get effectMatte => 'मैट';

  @override
  String get effectBw => 'श्वेत-श्याम';

  @override
  String get compositionLayout => 'संयोजन';

  @override
  String get preservesPhoto => 'तस्वीर वैसी ही रहती है';

  @override
  String get layoutClassic => 'क्लासिक टिकट';

  @override
  String get layoutFull => 'पूरी फ़ोटो';

  @override
  String get layoutEditorial => 'एडिटोरियल';

  @override
  String get stampLayers => 'टिकट की परतें';

  @override
  String get layerPostmark => 'डाक मुहर की सजावट';

  @override
  String get layerTitle => 'शीर्षक और तारीख';

  @override
  String get layerFrame => 'भीतरी फ़्रेम';

  @override
  String get layerPhoto => 'मुख्य तस्वीर';

  @override
  String get layerPaper => 'कागज़ का बैकग्राउंड';

  @override
  String showLayer(String name) {
    return '$name दिखाएँ';
  }

  @override
  String hideLayer(String name) {
    return '$name छिपाएँ';
  }

  @override
  String styleCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n शैलियाँ',
      one: '$n शैली',
    );
    return '$_temp0';
  }

  @override
  String get saveStamp => 'टिकट सहेजें';

  @override
  String get saving => 'सहेजा जा रहा है...';

  @override
  String get stampName => 'टिकट का नाम';

  @override
  String get stampNameHint => 'अपने टिकट को नाम दें';

  @override
  String get clearStampName => 'टिकट का नाम मिटाएँ';

  @override
  String get date => 'तारीख';

  @override
  String get location => 'जगह';

  @override
  String get addLocation => 'जगह जोड़ें';

  @override
  String get saveToCollection => 'संग्रह में सहेजें';

  @override
  String get newCollection => 'नया संग्रह';

  @override
  String get collectionName => 'संग्रह का नाम';

  @override
  String get collectionNameHint => 'जैसे, गर्मी 2026';

  @override
  String get createCollectionButton => 'संग्रह बनाएँ';

  @override
  String get untitledStamp => 'बिना नाम का टिकट';

  @override
  String createdNamed(String name) {
    return '“$name” बनाया गया';
  }

  @override
  String savedTo(String name) {
    return '$name में सहेजा गया';
  }

  @override
  String get stampSavedLocally => 'टिकट फ़ोन पर सहेजा गया';

  @override
  String get stampNotSaved => 'टिकट सहेजा नहीं जा सका। फिर कोशिश करें।';

  @override
  String get collectionNotCreated => 'संग्रह नहीं बन सका। फिर कोशिश करें।';

  @override
  String get myCollections => 'मेरे संग्रह';

  @override
  String get createNewCollection => 'नया संग्रह बनाएँ';

  @override
  String get searchCollections => 'संग्रह खोजें';

  @override
  String get gridView => 'ग्रिड में देखें';

  @override
  String get listView => 'सूची में देखें';

  @override
  String get sortCollections => 'संग्रहों का क्रम';

  @override
  String get sortRecent => 'हाल के';

  @override
  String get sortRecentLong => 'हाल में बदले गए';

  @override
  String get sortNewest => 'सबसे नए';

  @override
  String get sortAlphabetical => 'वर्णक्रम';

  @override
  String get sortAlphabeticalShort => 'A–Z';

  @override
  String get noAlbumsTitle => 'अपनी यादों को घर दें।';

  @override
  String get noAlbumsBody => 'पसंदीदा टिकटों को अपने एल्बमों में रखें।';

  @override
  String noAlbumsMatch(String text) {
    return '“$text” से मेल खाता कोई संग्रह नहीं।';
  }

  @override
  String get unsorted => 'बिना एल्बम';

  @override
  String get unsortedBody => 'एल्बम के इंतज़ार में';

  @override
  String get organize => 'सजाएँ';

  @override
  String collectionOptions(String name) {
    return 'संग्रह $name के विकल्प';
  }

  @override
  String get favourited => 'पसंदीदा';

  @override
  String get rename => 'नाम बदलें';

  @override
  String get changeCover => 'कवर बदलें';

  @override
  String get favourite => 'पसंदीदा बनाएँ';

  @override
  String get removeFavourite => 'पसंदीदा हटाएँ';

  @override
  String get deleteAlbum => 'एल्बम मिटाएँ';

  @override
  String addedToFavourites(String name) {
    return '“$name” पसंदीदा में जोड़ा गया';
  }

  @override
  String renamedTo(String name) {
    return 'नया नाम: “$name”';
  }

  @override
  String updatedCover(String name) {
    return '“$name” का कवर बदला गया';
  }

  @override
  String get newCollectionTitle => 'नया संग्रह';

  @override
  String get renameCollection => 'संग्रह का नाम बदलें';

  @override
  String get saveName => 'नाम सहेजें';

  @override
  String get albumName => 'एल्बम का नाम';

  @override
  String get albumNameHint => 'जैसे गर्मी के पोस्टकार्ड';

  @override
  String get coverPalette => 'कवर के रंग';

  @override
  String get tintBlush => 'गुलाबी रंगत';

  @override
  String get tintSage => 'हरी रंगत';

  @override
  String get tintButter => 'मक्खनी रंगत';

  @override
  String get tintPaper => 'कागज़ी रंगत';

  @override
  String get untitledAlbum => 'बिना नाम का एल्बम';

  @override
  String get changeCoverTitle => 'कवर बदलें';

  @override
  String get giveAlbumName => 'अपने एल्बम को नाम दें';

  @override
  String get coverStyle => 'कवर की शैली';

  @override
  String get useYourOwnPhoto => 'अपनी तस्वीर लगाएँ';

  @override
  String get addDescription => 'विवरण जोड़ें (वैकल्पिक)';

  @override
  String get descriptionHint => 'इस एल्बम के बारे में वैकल्पिक नोट';

  @override
  String get coverFromGallery => 'गैलरी से तस्वीर चुनें';

  @override
  String get coverCycle => 'तैयार कवर बदलें';

  @override
  String get coverPhotoUpdated => 'कवर की तस्वीर बदली गई';

  @override
  String get albumNotSaved => 'बदलाव सहेजा नहीं जा सका। फिर कोशिश करें।';

  @override
  String get coverClassic => 'क्लासिक';

  @override
  String get coverTravel => 'यात्रा';

  @override
  String get coverMinimal => 'सादा';

  @override
  String get coverFloral => 'फूल';

  @override
  String get coverArtistic => 'कलात्मक';

  @override
  String get coverVintage => 'विंटेज';

  @override
  String get justNow => 'अभी';

  @override
  String minutesAgo(int n) {
    return '$n मि पहले';
  }

  @override
  String hoursAgo(int n) {
    return '$n घं पहले';
  }

  @override
  String daysAgo(int n) {
    return '$n दिन पहले';
  }

  @override
  String weeksAgo(int n) {
    return '$n सप्ताह पहले';
  }

  @override
  String monthsAgo(int n) {
    return '$n माह पहले';
  }

  @override
  String yearsAgo(int n) {
    return '$n साल पहले';
  }

  @override
  String albumDeleted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'एल्बम मिटाया गया · $n टिकट “बिना एल्बम” में गए',
      one: 'एल्बम मिटाया गया · $n टिकट “बिना एल्बम” में गया',
      zero: 'एल्बम मिटाया गया',
    );
    return '$_temp0';
  }

  @override
  String get collectionMenu => 'संग्रह के विकल्प';

  @override
  String get editCollection => 'संग्रह संपादित करें';

  @override
  String get renameCollectionTitle => 'संग्रह का नाम बदलें';

  @override
  String get deleteCollection => 'संग्रह मिटाएँ';

  @override
  String get collectionCoverUpdated => 'संग्रह का कवर बदला गया';

  @override
  String get albumDeletedKept => 'एल्बम मिटाया गया · टिकट लाइब्रेरी में हैं';

  @override
  String get stampsHeading => 'टिकट';

  @override
  String get sortStamps => 'टिकटों का क्रम';

  @override
  String get sortOldest => 'सबसे पुराने';

  @override
  String get sortName => 'नाम';

  @override
  String get nothingCollected => 'अभी यहाँ कुछ नहीं है।';

  @override
  String get addStamp => 'टिकट जोड़ें';

  @override
  String stampOptions(String name) {
    return '$name के विकल्प';
  }

  @override
  String get edit => 'संपादित करें';

  @override
  String get moveToAnother => 'दूसरे संग्रह में ले जाएँ';

  @override
  String get moveToCollectionMenu => 'संग्रह में ले जाएँ';

  @override
  String get moveToCollection => 'संग्रह में ले जाएँ';

  @override
  String get duplicate => 'कॉपी बनाएँ';

  @override
  String get removeFromCollection => 'संग्रह से हटाएँ';

  @override
  String get deleteStamp => 'टिकट मिटाएँ';

  @override
  String get delete => 'मिटाएँ';

  @override
  String get deleteAlbumTitle => 'एल्बम मिटाएँ?';

  @override
  String deleteAlbumBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'इसके $n टिकट नहीं मिटेंगे। वे “बिना एल्बम” में चले जाएँगे।',
      one: 'इसका $n टिकट नहीं मिटेगा। वह “बिना एल्बम” में चला जाएगा।',
      zero: 'इस एल्बम में कोई टिकट नहीं है।',
    );
    return '$_temp0';
  }

  @override
  String get deleteStampTitle => 'टिकट मिटाएँ?';

  @override
  String get deleteStampBody =>
      'टिकट आपकी लाइब्रेरी से हमेशा के लिए मिट जाएगा।';

  @override
  String get removeStampBody => 'टिकट आपकी लाइब्रेरी से हमेशा के लिए हट जाएगा।';

  @override
  String duplicated(String name) {
    return '“$name” की कॉपी बनी';
  }

  @override
  String removedFromAlbum(String name) {
    return '“$name” एल्बम से हटाया गया · टिकट सुरक्षित है';
  }

  @override
  String deletedNamed(String name) {
    return '“$name” मिटाया गया';
  }

  @override
  String get stampDeleted => 'टिकट मिटाया गया';

  @override
  String movedTo(String name) {
    return '$name में ले जाया गया';
  }

  @override
  String get renameStamp => 'टिकट का नाम बदलें';

  @override
  String get toggleFavourite => 'पसंदीदा चालू या बंद करें';

  @override
  String get stampAddedToFavourites => 'पसंदीदा में जोड़ा गया';

  @override
  String get moreOptionsMenu => 'और विकल्प';

  @override
  String get openFullScreen => 'टिकट पूरी स्क्रीन पर देखें';

  @override
  String get closeFullScreen => 'पूरी स्क्रीन बंद करें';

  @override
  String get zoomStamp => 'टिकट बड़ा करें';

  @override
  String get share => 'शेयर करें';

  @override
  String get shareStamp => 'टिकट शेयर करें';

  @override
  String get instagramStory => 'Instagram स्टोरी';

  @override
  String get instagramPost => 'Instagram पोस्ट';

  @override
  String get moreApps => 'और ऐप';

  @override
  String get removeLabel => 'POSTMARK लेबल हटाएँ';

  @override
  String get savedToGallery => 'गैलरी में सहेजा गया';

  @override
  String get imageUnavailable => 'तस्वीर की फ़ाइल नहीं मिली';

  @override
  String get settingsTitle => 'सेटिंग';

  @override
  String get appearance => 'रूप-रंग';

  @override
  String get accentColour => 'मुख्य रंग';

  @override
  String get accentCoral => 'गर्म मूँगा';

  @override
  String get accentLavender => 'लैवेंडर';

  @override
  String get accentSage => 'सेज';

  @override
  String get accentButter => 'मक्खनी';

  @override
  String get accentRose => 'गुलाबी';

  @override
  String get accentTeal => 'हरा-नीला';

  @override
  String themeApplied(String name) {
    return '$name थीम लागू हुई';
  }

  @override
  String get editorAppearance => 'एडिटर का रूप';

  @override
  String get editorAppearanceNote => 'सिर्फ़ टिकट एडिटर पर लागू';

  @override
  String get lightMode => 'हल्का';

  @override
  String get darkMode => 'गहरा';

  @override
  String get editorSetLight => 'एडिटर हल्के मोड में है';

  @override
  String get editorSetDark => 'एडिटर गहरे मोड में है';

  @override
  String get storageAndBackup => 'स्टोरेज और बैकअप';

  @override
  String get backupAndRestore => 'बैकअप और वापसी';

  @override
  String get googleDrive => 'Google Drive';

  @override
  String get localStorage => 'फ़ोन का स्टोरेज';

  @override
  String get calculating => 'गिनती हो रही है...';

  @override
  String storageUsed(String size) {
    return '$size इस्तेमाल में';
  }

  @override
  String get storageRefreshed => 'फ़ोन का स्टोरेज ताज़ा हुआ';

  @override
  String get preferences => 'पसंद';

  @override
  String get hapticFeedback => 'स्पर्श कंपन';

  @override
  String get hapticsOn => 'स्पर्श कंपन चालू हुआ';

  @override
  String get hapticsOff => 'स्पर्श कंपन बंद हुआ';

  @override
  String get exportFormat => 'एक्सपोर्ट फ़ॉर्मेट';

  @override
  String exportFormatSet(String format) {
    return 'डिफ़ॉल्ट एक्सपोर्ट: $format';
  }

  @override
  String get autoSaveDrafts => 'ड्राफ़्ट अपने आप सहेजें';

  @override
  String get autoSaveOn => 'ड्राफ़्ट अपने आप सहेजे जाएँगे';

  @override
  String get autoSaveOff => 'ड्राफ़्ट अपने आप नहीं सहेजे जाएँगे';

  @override
  String get appLanguage => 'ऐप की भाषा';

  @override
  String languageSet(String name) {
    return 'भाषा: $name';
  }

  @override
  String get postmarkPremium => 'POSTMARK Premium';

  @override
  String get managePremium => 'प्रीमियम प्रबंधन';

  @override
  String get aboutAndSupport => 'जानकारी और सहायता';

  @override
  String get privacyPolicy => 'निजता नीति';

  @override
  String get termsOfService => 'सेवा की शर्तें';

  @override
  String get contactSupport => 'सहायता से संपर्क';

  @override
  String get ratePostmark => 'POSTMARK को रेटिंग दें';

  @override
  String get appVersionLabel => 'ऐप का वर्शन';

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
  String get notConnected => 'जुड़ा नहीं है';

  @override
  String get driveConnected => 'जुड़ा है';

  @override
  String get connectDrive => 'Drive जोड़ें';

  @override
  String get disconnect => 'अलग करें';

  @override
  String get driveNowConnected => 'Google Drive जुड़ गया';

  @override
  String get driveNowDisconnected => 'Google Drive अलग किया गया';

  @override
  String get driveNotSetUp =>
      'इस वर्शन में Google Drive बैकअप अभी उपलब्ध नहीं है।';

  @override
  String get driveOffline => 'इंटरनेट नहीं है। ऑनलाइन होने पर फिर कोशिश करें।';

  @override
  String get driveFull => 'आपका Google Drive भर गया है।';

  @override
  String get driveAccessLost =>
      'Google Drive को आपकी अनुमति चाहिए। इसे फिर जोड़ें।';

  @override
  String get driveUnknown =>
      'Google Drive में कुछ गड़बड़ी हुई। बाद में कोशिश करें।';

  @override
  String get appDataBackup => 'ऐप डेटा का बैकअप';

  @override
  String get lastBackup => 'पिछला बैकअप';

  @override
  String get never => 'कभी नहीं';

  @override
  String get backupSize => 'माप';

  @override
  String get backupStatus => 'स्थिति';

  @override
  String get notBackedUp => 'बैकअप नहीं है';

  @override
  String get backupSuccess => 'सफल';

  @override
  String get backUpNow => 'अभी बैकअप लें';

  @override
  String get backingUp => 'बैकअप हो रहा है...';

  @override
  String backingUpPercent(String percent) {
    return 'बैकअप हो रहा है... $percent';
  }

  @override
  String get backupFailed => 'असफल';

  @override
  String get backupSaved => 'बैकअप Google Drive पर सहेजा गया';

  @override
  String backupSavedWithout(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n टिकटों के बिना बैकअप हुआ, उनकी तस्वीरें नहीं मिलीं',
      one: '$n टिकट के बिना बैकअप हुआ, उसकी तस्वीर नहीं मिली',
    );
    return '$_temp0';
  }

  @override
  String get connectDriveFirst => 'बैकअप के लिए पहले Google Drive जोड़ें';

  @override
  String get automaticBackup => 'अपने आप बैकअप';

  @override
  String get automaticBackupOn => 'अपने आप बैकअप चालू हुआ';

  @override
  String get automaticBackupOff => 'अपने आप बैकअप बंद हुआ';

  @override
  String get frequency => 'कितनी बार';

  @override
  String get daily => 'रोज़';

  @override
  String get weekly => 'साप्ताहिक';

  @override
  String frequencySet(String name) {
    return 'बैकअप कितनी बार: $name';
  }

  @override
  String get previousBackups => 'पिछले बैकअप';

  @override
  String backupCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n बैकअप',
      one: '$n बैकअप',
    );
    return '$_temp0';
  }

  @override
  String get noBackupsYet => 'अभी कोई बैकअप नहीं।';

  @override
  String get backupActions => 'बैकअप के काम';

  @override
  String get backupOptions => 'बैकअप के विकल्प';

  @override
  String get backupDeleted => 'बैकअप मिटाया गया';

  @override
  String get restoreBackup => 'बैकअप वापस लाएँ';

  @override
  String get restoreBackupBody =>
      'यह बैकअप वापस लाएँ? आपका मौजूदा संग्रह बदल जाएगा।';

  @override
  String get restoringBackup => 'टिकट और संग्रह वापस लाए जा रहे हैं...';

  @override
  String get phoneFull => 'इस फ़ोन पर पर्याप्त खाली जगह नहीं है।';

  @override
  String get backupTooNew => 'यह बैकअप वापस लाने के लिए POSTMARK अपडेट करें';

  @override
  String get backupDamaged =>
      'यह बैकअप खराब है और वापस नहीं लाया जा सकता। आपका संग्रह वैसा ही है।';

  @override
  String get backupBusy => 'बैकअप पूरा होने तक इंतज़ार करें।';

  @override
  String get backupRestored => 'संग्रह वापस आ गया';

  @override
  String get closePremium => 'प्रीमियम बंद करें';

  @override
  String get premiumHeadline => 'हर याद को\nअसाधारण बनाएँ।';

  @override
  String get premiumSubtitle => 'खास डिज़ाइन और ज़्यादा रचनात्मक आज़ादी पाएँ।';

  @override
  String get benefitTemplates => 'खास टेम्पलेट';

  @override
  String get benefitTemplatesNote => 'पूरी प्रीमियम लाइब्रेरी।';

  @override
  String get benefitDesigns => 'उन्नत डिज़ाइन';

  @override
  String get benefitDesignsNote => 'खास फ़्रेम और बनावट।';

  @override
  String get benefitFreedom => 'रचनात्मक आज़ादी';

  @override
  String get benefitFreedomNote => 'अपने माप और लेआउट।';

  @override
  String get benefitExport => 'हाई-रेज़ एक्सपोर्ट';

  @override
  String get benefitExportNote => 'बड़ी और साफ़ तस्वीरें।';

  @override
  String get bestValue => 'सबसे किफ़ायती';

  @override
  String get yearlyAccess => 'हर साल नवीनीकरण';

  @override
  String get monthlyAccess => 'हर महीने नवीनीकरण';

  @override
  String get weeklyAccess => 'हर सप्ताह नवीनीकरण';

  @override
  String get yearlyBilling => 'Google Play से हर साल भुगतान। कभी भी रद्द करें।';

  @override
  String get monthlyBilling =>
      'Google Play से हर महीने भुगतान। कभी भी रद्द करें।';

  @override
  String get weeklyBilling =>
      'Google Play से हर सप्ताह भुगतान। कभी भी रद्द करें।';

  @override
  String openingBilling(String plan) {
    return 'Google Play भुगतान खुल रहा है ($plan)';
  }

  @override
  String get checkingPurchases => 'Google Play की खरीदारी जाँची जा रही है...';

  @override
  String get restorePurchases => 'खरीदारी वापस लाएँ';

  @override
  String get currentPlan => 'मौजूदा प्लान';

  @override
  String get premiumWelcome => 'POSTMARK Premium में स्वागत है';

  @override
  String get premiumRestored => 'आपका प्रीमियम चालू है';

  @override
  String planChanged(String plan) {
    return 'अब आपका प्लान: $plan';
  }

  @override
  String get alreadyYourPlan => 'यह पहले से आपका प्लान है';

  @override
  String get haveCode => 'कोड है?';

  @override
  String get reviewCode => 'कोड';

  @override
  String get wrongCode => 'यह कोड सही नहीं है। जाँचकर फिर कोशिश करें।';

  @override
  String get reviewAccessOn => 'Premium चालू है (समीक्षा एक्सेस)';

  @override
  String get turnOff => 'बंद करें';

  @override
  String get reviewAccessOff => 'समीक्षा एक्सेस बंद है';

  @override
  String get noPurchasesFound => 'कोई खरीदारी नहीं मिली';

  @override
  String get purchasePending =>
      'आपका भुगतान बाकी है। मिलते ही प्रीमियम खुल जाएगा।';

  @override
  String get purchaseFailed =>
      'खरीदारी पूरी नहीं हुई। आप फिर कोशिश कर सकते हैं।';

  @override
  String get storeUnavailable =>
      'Google Play अभी उपलब्ध नहीं है। बाद में कोशिश करें।';

  @override
  String get terms => 'शर्तें';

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
    return '$name (कॉपी)';
  }

  @override
  String get newAlbumTag => 'नया';

  @override
  String get albumTagFallback => 'एल्बम';

  @override
  String sliderValue(String label, String value) {
    return '$label $value';
  }

  @override
  String get albumRecent => 'हाल के';

  @override
  String get albumCamera => 'कैमरा';

  @override
  String get albumFavourites => 'पसंदीदा';

  @override
  String get albumDownloads => 'डाउनलोड';

  @override
  String get photoNotOpened => 'यह तस्वीर नहीं खुल सकती। कोई दूसरी चुनें।';

  @override
  String get noRoomForPhoto =>
      'इस तस्वीर के लिए जगह नहीं है। जगह खाली करें और फिर कोशिश करें।';

  @override
  String get continueDraft => 'ड्राफ़्ट जारी रखें?';

  @override
  String get draftOrNew =>
      'आपका एक टिकट अधूरा है। नया शुरू करने पर वह मिट जाएगा।';

  @override
  String get draftOrEdit =>
      'आपका एक टिकट अधूरा है। इसे संपादित करने पर वह मिट जाएगा।';

  @override
  String get draftOrStartOver =>
      'इस टिकट में बिना सहेजे बदलाव हैं। फिर से शुरू करने पर वे मिट जाएँगे।';

  @override
  String get startNew => 'नया शुरू करें';

  @override
  String get editThisOne => 'इसे संपादित करें';

  @override
  String get startOver => 'फिर से शुरू करें';

  @override
  String get draftNotSaved =>
      'ड्राफ़्ट सहेजा नहीं जा सका। जगह खाली करें और फिर कोशिश करें।';

  @override
  String get effectVivid => 'चटकीला';

  @override
  String get effectCinema => 'सिनेमा';

  @override
  String get effectCoolMist => 'ठंडी धुंध';

  @override
  String get effectRose => 'गुलाबी';

  @override
  String get effectSepia => 'सेपिया';

  @override
  String get effectDusk => 'साँझ';

  @override
  String get saveChangesTitle => 'बदलाव सहेजें?';

  @override
  String get saveChangesBody => 'वे अभी ड्राफ़्ट में नहीं हैं।';

  @override
  String get discard => 'छोड़ दें';

  @override
  String get madeWithPostmark => 'POSTMARK से बनाया गया';

  @override
  String get preparingImage => 'आपका टिकट तैयार हो रहा है…';

  @override
  String get galleryRefused =>
      'टिकट सहेजने के लिए फ़ोन की सेटिंग में POSTMARK को तस्वीरें जोड़ने की अनुमति दें।';

  @override
  String get noRoomForStamp =>
      'इस टिकट के लिए जगह नहीं है। जगह खाली करें और फिर कोशिश करें।';

  @override
  String get imageNotMade => 'यह तस्वीर नहीं बन सकी। फिर कोशिश करें।';

  @override
  String get bookView => 'किताब की तरह देखें';

  @override
  String get previousPage => 'पिछला पेज';

  @override
  String get nextPage => 'अगला पेज';

  @override
  String openingOf(String n, String total) {
    return '$n / $total';
  }

  @override
  String openingLabel(String n, String total) {
    return 'पेज $n / $total';
  }

  @override
  String bookPage(String n) {
    return 'पेज $n';
  }

  @override
  String get titlePage => 'शीर्षक पेज';

  @override
  String bookImprint(String stamps, String years) {
    return '$stamps · $years';
  }

  @override
  String yearRange(String from, String to) {
    return '$from–$to';
  }

  @override
  String get styleArtistic => 'कलात्मक';

  @override
  String get styleMemories => 'यादें';

  @override
  String get styleCute => 'प्यारा';

  @override
  String get styleSpecialMoments => 'खास पल';

  @override
  String get styleNature => 'प्रकृति';

  @override
  String get styleDecorative => 'सजावट वाला';

  @override
  String get styleModern => 'आधुनिक';

  @override
  String get styleWarm => 'गर्माहट भरा';

  @override
  String get styleEditorial => 'एडिटोरियल';

  @override
  String get styleClean => 'साफ़';

  @override
  String get shapeRectangular => 'आयताकार';

  @override
  String get orientationVertical => 'लंबवत';

  @override
  String get orientationHorizontal => 'क्षैतिज';

  @override
  String get layoutFramed => 'फ़्रेम वाला';

  @override
  String get layoutFullFrame => 'पूरा फ़्रेम';

  @override
  String get layoutDoubleFrame => 'दोहरा फ़्रेम';

  @override
  String get borderPerforated => 'छिद्रित';

  @override
  String get featureBorder => 'छिद्रित किनारा';

  @override
  String get featurePostmark => 'डाक मुहर की सजावट';

  @override
  String get featureDate => 'अपनी तारीख';

  @override
  String get featureText => 'बदलने योग्य टेक्स्ट';

  @override
  String get featurePhoto => 'तस्वीर बदलने की सुविधा';

  @override
  String get featureSerif => 'सेरिफ़ कैप्शन';

  @override
  String get featureTravelType => 'यात्रा वाले अक्षर';

  @override
  String get featureAtelierType => 'एटेलियर अक्षर';

  @override
  String get sortPopular => 'लोकप्रिय';

  @override
  String get sortRecentlyAdded => 'हाल में जोड़े गए';

  @override
  String templateCollection(String category) {
    return '$category संग्रह';
  }

  @override
  String get aboutSundayMemories =>
      'छुट्टी की गुनगुनी सुबहें, धूप भरी कैफ़े की मेज़ें और शांत, सदाबहार फ़्रेम।';

  @override
  String get aboutSomewhereBeautiful =>
      'उन जगहों, यात्राओं और पलों के लिए जिन्हें आप कभी भूलना नहीं चाहते।';

  @override
  String get aboutLittleBlooms =>
      'ताज़ी टहनियाँ और कोमल रोशनी, पन्ने पर हौले से सजी।';

  @override
  String get aboutModernMoments =>
      'रोज़ के प्यारे दृश्यों के लिए साफ़ रेखाएँ और खुली जगह।';

  @override
  String get aboutDearSummer =>
      'लंबे दिन, खारे बाल और वे दोस्त जिन्होंने उन्हें सुनहरा बनाया।';

  @override
  String get aboutGoldenHour =>
      'शाम की कोमल रोशनी, महीन रेखाएँ और गैलरी जैसा अनुपात।';

  @override
  String get aboutPressedLinen =>
      'मुलायम लिनन पर शांत हरियाली, धीमे और सादे दिनों के लिए।';

  @override
  String get aboutEveningToast =>
      'मोमबत्ती की रोशनी वाली मेज़ें और उठे हुए गिलास, सालों के लिए सहेजे।';

  @override
  String get aboutWildflowerPost => 'ऊँची घास में एक सैर, प्यार से घर भेजी गई।';

  @override
  String get aboutSomewhereNew =>
      'पहाड़ की साफ़ हवा, खुली सड़कें और अगली यात्रा के लिए साफ़ डाक निशान।';

  @override
  String get aboutVintageAir =>
      'हवाई डाक के सुनहरे दिनों के धूप में फीके पड़े रंग।';

  @override
  String get aboutCoastalPost =>
      'चमकती सीढ़ियाँ, नीला पानी और किनारे से एक पोस्टकार्ड।';

  @override
  String get aboutBotanical =>
      'बगीचों, बाज़ारों और गुलदस्तों के लिए सूखे फूलों का पन्ना।';

  @override
  String get aboutCleanFrame =>
      'बस आपकी तस्वीर, एक महीन रेखा और ढेर सारी खुली जगह।';

  @override
  String get aboutAtelier =>
      'आपकी सबसे असरदार तस्वीरों के लिए गैलरी के रंग और गर्म कागज़।';

  @override
  String get aboutKeepsake =>
      'उन शामों के लिए जिनकी बात आप अगले साल भी करेंगे।';

  @override
  String get linkUnavailable => 'इस वर्शन में अभी उपलब्ध नहीं है।';

  @override
  String get linkNotOpened => 'यह पेज नहीं खुल सका। फिर कोशिश करें।';

  @override
  String supportAddress(String address) {
    return 'हमें यहाँ लिखें: $address';
  }
}
