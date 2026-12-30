// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'Postmark';

  @override
  String get brandName => 'POSTMARK';

  @override
  String get cancel => 'إلغاء';

  @override
  String get save => 'حفظ';

  @override
  String get close => 'إغلاق';

  @override
  String get back => 'رجوع';

  @override
  String get premium => 'بريميوم';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navExplore => 'استكشاف';

  @override
  String get navCreate => 'إنشاء';

  @override
  String get navCollection => 'المجموعة';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get createNewStamp => 'إنشاء طابع جديد';

  @override
  String percentValue(int value) {
    return '$value٪';
  }

  @override
  String get skip => 'تخطٍّ';

  @override
  String get continueLabel => 'متابعة';

  @override
  String get getStarted => 'ابدأ الآن';

  @override
  String get tagline => 'اجعل اللحظات لا تُنسى.';

  @override
  String get preparingMemories => 'جارٍ تجهيز ذكرياتك';

  @override
  String onboardingStep(int step, int total) {
    return 'الصفحة $step من $total';
  }

  @override
  String get onboarding1Title => 'صورك،\nبهيئة طوابع.';

  @override
  String get onboarding1Body =>
      'حوّل لحظاتك المفضلة إلى تذكارات صغيرة جميلة. أنشئ طوابع خاصة بك بأنماط تشبهك.';

  @override
  String get onboarding2Title => 'لحظات صغيرة.\nمجموعة بجمال.';

  @override
  String get onboarding2Body =>
      'أنشئ ألبوماتك، ونظّم طوابعك المفضلة، وكوّن مجموعة من الذكريات التي تستحق الحفظ.';

  @override
  String get onboarding3Title => 'ذكرياتك،\nلك دائمًا.';

  @override
  String get onboarding3Body =>
      'تبقى طوابعك على جهازك. انسخ مجموعتك احتياطيًا إلى Google Drive واستعدها متى شئت.';

  @override
  String get travelCollection => 'مجموعة السفر';

  @override
  String get momentsAndPlaces => 'لحظات وأماكن';

  @override
  String memoriesCount(String n) {
    return '$n ذكريات';
  }

  @override
  String get travels => 'رحلات';

  @override
  String get family => 'العائلة';

  @override
  String get moments => 'لحظات';

  @override
  String get privateAlbum => 'ألبوم خاص';

  @override
  String get onDevice => 'على الجهاز';

  @override
  String get backup => 'نسخ احتياطي';

  @override
  String get restore => 'استعادة';

  @override
  String get storedOnDevice => 'محفوظة على جهازك. وتُنسخ احتياطيًا متى أردت.';

  @override
  String get yourMemoryStudio => 'استوديو ذكرياتك';

  @override
  String get homeTitle => 'اصنع شيئًا لا يُنسى.';

  @override
  String get homeSubtitle => 'حوّل صورك المفضلة إلى طوابع للاقتناء.';

  @override
  String get nextMemoryAwaits => 'ذكراك القادمة بانتظارك.';

  @override
  String get createStamp => 'إنشاء طابع';

  @override
  String get exploreTemplates => 'استكشاف القوالب';

  @override
  String get findYourStyle => 'اعثر على أسلوبك';

  @override
  String get seeAll => 'عرض الكل';

  @override
  String get viewAll => 'إظهار الكل';

  @override
  String get yourCollection => 'مجموعتك';

  @override
  String get memoriesWillLiveHere => 'هنا ستعيش ذكرياتك.';

  @override
  String get createCollection => 'إنشاء مجموعة';

  @override
  String get styleVintage => 'عتيق';

  @override
  String get styleTravel => 'سفر';

  @override
  String get styleFloral => 'زهور';

  @override
  String get styleMinimal => 'بسيط';

  @override
  String albumCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ألبوم',
      many: '$n ألبومًا',
      few: '$n ألبومات',
      two: 'ألبومان',
      one: 'ألبوم واحد',
      zero: 'لا ألبومات',
    );
    return '$_temp0';
  }

  @override
  String stampCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n طابع',
      many: '$n طابعًا',
      few: '$n طوابع',
      two: 'طابعان',
      one: 'طابع واحد',
      zero: 'لا طوابع',
    );
    return '$_temp0';
  }

  @override
  String unsortedStampCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n طابع غير مصنف',
      many: '$n طابعًا غير مصنف',
      few: '$n طوابع غير مصنفة',
      two: 'طابعان غير مصنفين',
      one: 'طابع واحد غير مصنف',
      zero: 'لا طوابع غير مصنفة',
    );
    return '$_temp0';
  }

  @override
  String albumsAndStamps(String albums, String stamps) {
    return '$albums · $stamps';
  }

  @override
  String get stampLibrary => 'مكتبة الطوابع';

  @override
  String get exploreTitle => 'اعثر على أسلوبك.';

  @override
  String get exploreSubtitle => 'تصاميم جميلة لكل ذكرى صغيرة.';

  @override
  String get searchTemplatesHint => 'ابحث عن أنماط ومواضيع...';

  @override
  String get searchTemplatesLabel => 'البحث عن أنماط ومواضيع الطوابع';

  @override
  String get clearSearch => 'مسح البحث';

  @override
  String get filterAll => 'الكل';

  @override
  String get free => 'مجاني';

  @override
  String get filter => 'تصفية';

  @override
  String get editorsPick => 'اختيار المحرر';

  @override
  String get editorsPickTitle => 'قطعة صغيرة من كل مكان';

  @override
  String get editorsPickBody => 'مجموعة جميلة مستوحاة من السفر.';

  @override
  String get exploreCollection => 'استكشاف المجموعة';

  @override
  String get exploreDesigns => 'استكشاف التصاميم';

  @override
  String get noStampsFound => 'لم يُعثر على طوابع.';

  @override
  String get noStampsFoundBody => 'جرّب بحثًا آخر أو استكشف نمطًا آخر.';

  @override
  String get freshlyAdded => 'أُضيفت حديثًا';

  @override
  String get freshlyAddedBody => 'تصاميم جديدة لذكراك القادمة.';

  @override
  String get newLabel => 'جديد';

  @override
  String get filterAndSort => 'التصفية والترتيب';

  @override
  String get format => 'التنسيق';

  @override
  String get style => 'النمط';

  @override
  String get sortBy => 'ترتيب حسب';

  @override
  String get clearAll => 'مسح الكل';

  @override
  String get apply => 'تطبيق';

  @override
  String get template => 'القالب';

  @override
  String get addToFavourites => 'إضافة إلى المفضلة';

  @override
  String get removeFromFavourites => 'إزالة من المفضلة';

  @override
  String get savedToFavourites => 'حُفظ في المفضلة';

  @override
  String get removedFromFavourites => 'أُزيل من المفضلة';

  @override
  String get shareTemplatePreview => 'مشاركة معاينة القالب';

  @override
  String get designPreview => 'معاينة التصميم';

  @override
  String get original => 'الأصلي';

  @override
  String get alternate => 'البديل';

  @override
  String get photoWillReplace => 'ستحل صورتك محل الصورة النموذجية.';

  @override
  String get specifications => 'المواصفات';

  @override
  String get specOrientation => 'الاتجاه';

  @override
  String get specShape => 'الشكل';

  @override
  String get specPhotoLayout => 'تخطيط الصورة';

  @override
  String get specDesignStyle => 'نمط التصميم';

  @override
  String get specBorder => 'الحافة';

  @override
  String get whatsIncluded => 'ماذا يتضمن';

  @override
  String get youMightAlsoLike => 'قد يعجبك أيضًا';

  @override
  String get unlockPremium => 'فتح بريميوم';

  @override
  String get useThisTemplate => 'استخدام هذا القالب';

  @override
  String get exploreFreeTemplates => 'استكشاف القوالب المجانية';

  @override
  String get postmarkStudio => 'Postmark Studio';

  @override
  String get unlockAllDesigns => 'افتح كل تصاميم الطوابع';

  @override
  String get unlockAllDesignsBody =>
      'وصول غير محدود إلى كل القوالب والحواف المميزة وإصدارات السفر المختارة.';

  @override
  String get unlockAndUse => 'فتح القالب واستخدامه';

  @override
  String get planYearly => 'سنوي';

  @override
  String get planMonthly => 'شهري';

  @override
  String get planWeekly => 'أسبوعي';

  @override
  String pricePerYear(String price) {
    return '$price / سنة';
  }

  @override
  String pricePerMonth(String price) {
    return '$price / شهر';
  }

  @override
  String pricePerWeek(String price) {
    return '$price / أسبوع';
  }

  @override
  String designCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n تصميم',
      many: '$n تصميمًا',
      few: '$n تصاميم',
      two: 'تصميمان',
      one: 'تصميم واحد',
      zero: 'لا تصاميم',
    );
    return '$_temp0';
  }

  @override
  String get newStamp => 'طابع جديد';

  @override
  String get chooseYourPhoto => 'اختر صورتك.';

  @override
  String get chooseYourPhotoBody => 'اختر لحظة تود تحويلها إلى طابع.';

  @override
  String get yourSelectedTemplate => 'القالب الذي اخترته';

  @override
  String get change => 'تغيير';

  @override
  String get chooseFromGallery => 'اختيار من المعرض';

  @override
  String get selectFromPhotos => 'اختر من صورك';

  @override
  String get takeAPhoto => 'التقاط صورة';

  @override
  String get captureNewMoment => 'التقط لحظة جديدة';

  @override
  String get recentPhotos => 'أحدث الصور';

  @override
  String get recent => 'الأحدث';

  @override
  String get albums => 'الألبومات';

  @override
  String get photos => 'الصور';

  @override
  String get screenshots => 'لقطات الشاشة';

  @override
  String get noPhotosYet => 'لا صور بعد.';

  @override
  String get noPhotosYetBody => 'اختر صورة من جهازك أو التقط لحظة جديدة.';

  @override
  String get selectedPhoto => 'الصورة المختارة';

  @override
  String get removeSelectedPhoto => 'إزالة الصورة المختارة';

  @override
  String get photoStaysOnDevice => 'تبقى صورتك على جهازك.';

  @override
  String get photoAlbums => 'ألبومات الصور';

  @override
  String get chooseMorePhotos => 'اختيار صور أخرى';

  @override
  String photoSize(String width, String height, String format) {
    return '$width × $height · $format';
  }

  @override
  String photoCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n صورة',
      many: '$n صورة',
      few: '$n صور',
      two: 'صورتان',
      one: 'صورة واحدة',
      zero: 'لا صور',
    );
    return '$_temp0';
  }

  @override
  String photoTile(int n) {
    return 'الصورة $n';
  }

  @override
  String get closeCamera => 'إغلاق الكاميرا';

  @override
  String get flash => 'الفلاش';

  @override
  String get auto => 'تلقائي';

  @override
  String get on => 'تشغيل';

  @override
  String get off => 'إيقاف';

  @override
  String get toggleGrid => 'إظهار الشبكة أو إخفاؤها';

  @override
  String get moreCameraOptions => 'خيارات أخرى للكاميرا';

  @override
  String get timer => 'المؤقت';

  @override
  String get grid => 'الشبكة';

  @override
  String get aspectRatio => 'نسبة الأبعاد';

  @override
  String get cameraSettings => 'إعدادات الكاميرا';

  @override
  String get cameraAccessNeeded => 'يلزم الوصول إلى الكاميرا';

  @override
  String get cameraAccessNeededBody =>
      'اسمح باستخدام الكاميرا لالتقاط صورة لطابعك.';

  @override
  String get tryAgain => 'إعادة المحاولة';

  @override
  String get useGallery => 'استخدام المعرض';

  @override
  String get openPhotoSelection => 'فتح اختيار الصور';

  @override
  String get capturePhoto => 'التقاط الصورة';

  @override
  String get switchCamera => 'التبديل بين الكاميرا الأمامية والخلفية';

  @override
  String get photoMode => 'صورة';

  @override
  String get portraitMode => 'شخصي';

  @override
  String get cameraFailed => 'تعذّر التقاط الصورة. حاول مرة أخرى.';

  @override
  String labelValue(String label, String value) {
    return '$label: $value';
  }

  @override
  String get retake => 'إعادة الالتقاط';

  @override
  String get editPhoto => 'تعديل الصورة';

  @override
  String get replace => 'استبدال';

  @override
  String get replacePhoto => 'استبدال الصورة';

  @override
  String get takeNewPhoto => 'التقاط صورة جديدة';

  @override
  String get stampShape => 'شكل الطابع';

  @override
  String get stampSize => 'حجم الطابع';

  @override
  String get shapePortrait => 'عمودي';

  @override
  String get shapeLandscape => 'أفقي';

  @override
  String get shapeSquare => 'مربع';

  @override
  String get shapeCircle => 'دائرة';

  @override
  String get sizeSmall => 'صغير';

  @override
  String get sizeMedium => 'متوسط';

  @override
  String get sizeLarge => 'كبير';

  @override
  String sizeInMm(String width, String height) {
    return '$width×$height مم';
  }

  @override
  String get chooseAStyle => 'اختر نمطًا';

  @override
  String get seeAllTitle => 'عرض الكل';

  @override
  String get continueToEditor => 'المتابعة إلى المحرر';

  @override
  String get reset => 'إعادة ضبط';

  @override
  String get crop => 'قص';

  @override
  String get rotate => 'تدوير';

  @override
  String get flip => 'قلب';

  @override
  String get brightness => 'السطوع';

  @override
  String get contrast => 'التباين';

  @override
  String get saturation => 'التشبع';

  @override
  String timerSeconds(int n) {
    return '$n ث';
  }

  @override
  String get stampSetup => 'إعداد الطابع';

  @override
  String get makeItYours => 'اجعله لك';

  @override
  String get shapeYourStamp => 'شكّل طابعك.';

  @override
  String get shapeYourStampBody => 'اختر تنسيقًا يمنح ذكراك طابعها الخاص.';

  @override
  String get livePreview => 'معاينة حية';

  @override
  String get chooseYourShape => 'اختر الشكل';

  @override
  String get selectYourSize => 'اختر الحجم';

  @override
  String get customSize => 'حجم مخصص';

  @override
  String get sizeSmallHint => 'مدمج';

  @override
  String get sizeMediumHint => 'موصى به';

  @override
  String get sizeLargeHint => 'تفاصيل أكثر';

  @override
  String get photoFraming => 'تأطير الصورة';

  @override
  String get adjustPhoto => 'ضبط الصورة';

  @override
  String get adjustPhotoHint => 'اسحب الصورة أو قرّبها بإصبعين لوضعها';

  @override
  String get done => 'تم';

  @override
  String get fillFrame => 'ملء الإطار';

  @override
  String get fillFrameHint => 'من حافة إلى حافة';

  @override
  String get fitPhoto => 'احتواء الصورة';

  @override
  String get fitPhotoHint => 'الصورة كاملة';

  @override
  String get detailShape => 'الشكل';

  @override
  String get detailSize => 'الحجم';

  @override
  String get detailRatio => 'النسبة';

  @override
  String get detailExport => 'التصدير';

  @override
  String get printAndWeb => 'الطباعة والويب';

  @override
  String get templateDefaultsRestored => 'استُعيدت إعدادات القالب';

  @override
  String get premiumCustomDimensions => 'أبعاد مخصصة مع بريميوم';

  @override
  String get customStampSize => 'حجم طابع مخصص';

  @override
  String get lockRatio => 'تثبيت النسبة';

  @override
  String get width => 'العرض';

  @override
  String get height => 'الارتفاع';

  @override
  String recommendedRange(String min, String max, String unit) {
    return 'النطاق الموصى به: $min – $max $unit.';
  }

  @override
  String widthOutOfRange(String min, String max, String unit) {
    return 'يجب أن يكون العرض $min – $max $unit.';
  }

  @override
  String heightOutOfRange(String min, String max, String unit) {
    return 'يجب أن يكون الارتفاع $min – $max $unit.';
  }

  @override
  String get applySize => 'تطبيق الحجم';

  @override
  String get customSizeApplied => 'طُبّق الحجم المخصص';

  @override
  String get editor => 'المحرر';

  @override
  String get closeEditor => 'إغلاق المحرر';

  @override
  String get undo => 'التراجع عن آخر تعديل';

  @override
  String get redo => 'إعادة التعديل';

  @override
  String get lightWorkspace => 'مساحة عمل فاتحة';

  @override
  String get darkWorkspace => 'مساحة عمل داكنة';

  @override
  String get moreEditorOptions => 'خيارات أخرى للمحرر';

  @override
  String get zoomIn => 'تكبير';

  @override
  String get zoomOut => 'تصغير';

  @override
  String get fit => 'ملاءمة';

  @override
  String get layers => 'الطبقات';

  @override
  String get showGuides => 'إظهار الأدلة';

  @override
  String get hideGuides => 'إخفاء الأدلة';

  @override
  String get resetDesign => 'إعادة ضبط التصميم';

  @override
  String get saveDraft => 'حفظ المسودة';

  @override
  String get saveDraftMenu => 'حفظ المسودة';

  @override
  String get draftSaved => 'حُفظت المسودة على الجهاز';

  @override
  String get selectPhotoLayer => 'اختيار طبقة الصورة';

  @override
  String get selectCaptionLayer => 'تعديل نص التعليق';

  @override
  String get editCaption => 'تعديل التعليق';

  @override
  String get toolPhoto => 'صورة';

  @override
  String get toolFrame => 'الإطار';

  @override
  String get toolBorder => 'الحافة';

  @override
  String get toolBackground => 'الخلفية';

  @override
  String get toolText => 'النص';

  @override
  String get toolElements => 'العناصر';

  @override
  String get toolEffects => 'التأثيرات';

  @override
  String get toolLayout => 'التخطيط';

  @override
  String get photoAdjustments => 'ضبط الصورة';

  @override
  String get restoreOriginal => 'استعادة الأصل';

  @override
  String get photoRestored => 'استُعيدت الصورة';

  @override
  String get flipHorizontal => 'قلب أفقي';

  @override
  String get flipVertical => 'قلب عمودي';

  @override
  String get warmth => 'الدفء';

  @override
  String get stampFrame => 'إطار الطابع';

  @override
  String get frameClassic => 'كلاسيكي';

  @override
  String get frameMinimal => 'بسيط';

  @override
  String get frameDouble => 'مزدوج';

  @override
  String get frameOrnate => 'مزخرف';

  @override
  String get perforatedBorder => 'حافة مثقبة';

  @override
  String get edgeStyle => 'نمط الحافة';

  @override
  String get edgeClassic => 'تثقيب كلاسيكي';

  @override
  String get edgeFine => 'تثقيب دقيق';

  @override
  String get edgeScalloped => 'مموج';

  @override
  String get edgeStraight => 'مستقيم';

  @override
  String get stampPaperColour => 'لون ورق الطابع';

  @override
  String get artworkOnly => 'التصميم فقط';

  @override
  String get paperWhite => 'ورق أبيض';

  @override
  String get paperIvory => 'ورق عاجي دافئ';

  @override
  String get paperBlush => 'ورق وردي فاتح';

  @override
  String get paperPeach => 'ورق خوخي دافئ';

  @override
  String get paperSage => 'ورق أخضر هادئ';

  @override
  String get paperButter => 'ورق أصفر زبدي';

  @override
  String get typographyCaptions => 'الخطوط والتعليقات';

  @override
  String get cycleCaption => 'تبديل التعليق';

  @override
  String get fontSerif => 'Instrument Serif';

  @override
  String get fontSans => 'Manrope';

  @override
  String get fontItalic => 'مائل تحريري';

  @override
  String get postalDetails => 'تفاصيل بريدية وملصقات';

  @override
  String get tapToToggle => 'انقر للتبديل';

  @override
  String get postmarkSeal => 'ختم البريد';

  @override
  String get destinationBadge => 'شارة الوجهة';

  @override
  String get botanicalPack => 'مجموعة نباتية';

  @override
  String get photoEffects => 'تأثيرات الصورة';

  @override
  String get photoOnly => 'الصورة فقط';

  @override
  String get effectNatural => 'طبيعي';

  @override
  String get effectWarm => 'فيلم دافئ';

  @override
  String get effectVintage => 'عتيق ناعم';

  @override
  String get effectMatte => 'مطفي';

  @override
  String get effectBw => 'أبيض وأسود';

  @override
  String get compositionLayout => 'تخطيط التكوين';

  @override
  String get preservesPhoto => 'يحافظ على الصورة';

  @override
  String get layoutClassic => 'طابع كلاسيكي';

  @override
  String get layoutFull => 'صورة كاملة';

  @override
  String get layoutEditorial => 'تحريري';

  @override
  String get stampLayers => 'طبقات الطابع';

  @override
  String get layerPostmark => 'زخرفة ختم البريد';

  @override
  String get layerTitle => 'العنوان والتاريخ';

  @override
  String get layerFrame => 'الإطار الداخلي';

  @override
  String get layerPhoto => 'الصورة الرئيسية';

  @override
  String get layerPaper => 'خلفية الورق';

  @override
  String showLayer(String name) {
    return 'إظهار $name';
  }

  @override
  String hideLayer(String name) {
    return 'إخفاء $name';
  }

  @override
  String styleCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n نمط',
      many: '$n نمطًا',
      few: '$n أنماط',
      two: 'نمطان',
      one: 'نمط واحد',
      zero: 'لا أنماط',
    );
    return '$_temp0';
  }

  @override
  String get saveStamp => 'حفظ الطابع';

  @override
  String get saving => 'جارٍ الحفظ...';

  @override
  String get stampName => 'اسم الطابع';

  @override
  String get stampNameHint => 'امنح طابعك اسمًا';

  @override
  String get clearStampName => 'مسح اسم الطابع';

  @override
  String get date => 'التاريخ';

  @override
  String get location => 'المكان';

  @override
  String get addLocation => 'إضافة مكان';

  @override
  String get saveToCollection => 'حفظ في مجموعة';

  @override
  String get newCollection => 'مجموعة جديدة';

  @override
  String get collectionName => 'اسم المجموعة';

  @override
  String get collectionNameHint => 'مثلًا: صيف 2026';

  @override
  String get createCollectionButton => 'إنشاء مجموعة';

  @override
  String get untitledStamp => 'طابع بلا عنوان';

  @override
  String createdNamed(String name) {
    return 'أُنشئت «$name»';
  }

  @override
  String savedTo(String name) {
    return 'حُفظ في $name';
  }

  @override
  String get stampSavedLocally => 'حُفظ الطابع على الجهاز';

  @override
  String get stampNotSaved => 'تعذّر حفظ الطابع. حاول مرة أخرى.';

  @override
  String get collectionNotCreated => 'تعذّر إنشاء المجموعة. حاول مرة أخرى.';

  @override
  String get myCollections => 'مجموعاتي';

  @override
  String get createNewCollection => 'إنشاء مجموعة جديدة';

  @override
  String get searchCollections => 'البحث في المجموعات';

  @override
  String get gridView => 'عرض شبكي';

  @override
  String get listView => 'عرض القائمة';

  @override
  String get sortCollections => 'ترتيب المجموعات';

  @override
  String get sortRecent => 'الأحدث';

  @override
  String get sortRecentLong => 'المحدّثة مؤخرًا';

  @override
  String get sortNewest => 'الأحدث أولًا';

  @override
  String get sortAlphabetical => 'أبجدي';

  @override
  String get sortAlphabeticalShort => 'أ–ي';

  @override
  String get noAlbumsTitle => 'امنح ذكرياتك بيتًا.';

  @override
  String get noAlbumsBody => 'اجمع طوابعك المفضلة في ألبومات شخصية.';

  @override
  String noAlbumsMatch(String text) {
    return 'لا مجموعات تطابق «$text».';
  }

  @override
  String get unsorted => 'غير مصنفة';

  @override
  String get unsortedBody => 'بانتظار ألبوم';

  @override
  String get organize => 'تنظيم';

  @override
  String collectionOptions(String name) {
    return 'خيارات المجموعة $name';
  }

  @override
  String get favourited => 'مفضّل';

  @override
  String get rename => 'إعادة تسمية';

  @override
  String get changeCover => 'تغيير الغلاف';

  @override
  String get favourite => 'تفضيل';

  @override
  String get removeFavourite => 'إزالة التفضيل';

  @override
  String get deleteAlbum => 'حذف الألبوم';

  @override
  String addedToFavourites(String name) {
    return 'أُضيف «$name» إلى المفضلة';
  }

  @override
  String renamedTo(String name) {
    return 'الاسم الجديد: «$name»';
  }

  @override
  String updatedCover(String name) {
    return 'حُدّث غلاف «$name»';
  }

  @override
  String get newCollectionTitle => 'مجموعة جديدة';

  @override
  String get renameCollection => 'إعادة تسمية المجموعة';

  @override
  String get saveName => 'حفظ الاسم';

  @override
  String get albumName => 'اسم الألبوم';

  @override
  String get albumNameHint => 'مثلًا: بطاقات الصيف';

  @override
  String get coverPalette => 'ألوان الغلاف';

  @override
  String get tintBlush => 'درجة وردية';

  @override
  String get tintSage => 'درجة خضراء هادئة';

  @override
  String get tintButter => 'درجة زبدية';

  @override
  String get tintPaper => 'درجة ورقية';

  @override
  String get untitledAlbum => 'ألبوم بلا عنوان';

  @override
  String get changeCoverTitle => 'تغيير الغلاف';

  @override
  String get giveAlbumName => 'امنح ألبومك اسمًا';

  @override
  String get coverStyle => 'نمط الغلاف';

  @override
  String get useYourOwnPhoto => 'استخدام صورتك الخاصة';

  @override
  String get addDescription => 'إضافة وصف (اختياري)';

  @override
  String get descriptionHint => 'ملاحظة اختيارية عن هذا الألبوم';

  @override
  String get coverFromGallery => 'اختيار صورة من المعرض';

  @override
  String get coverCycle => 'تبديل الغلاف الجاهز';

  @override
  String get coverPhotoUpdated => 'حُدّثت صورة الغلاف';

  @override
  String get albumNotSaved => 'تعذّر حفظ التغيير. حاول مرة أخرى.';

  @override
  String get coverClassic => 'كلاسيكي';

  @override
  String get coverTravel => 'سفر';

  @override
  String get coverMinimal => 'بسيط';

  @override
  String get coverFloral => 'زهور';

  @override
  String get coverArtistic => 'فني';

  @override
  String get coverVintage => 'عتيق';

  @override
  String get justNow => 'الآن';

  @override
  String minutesAgo(int n) {
    return 'قبل $n د';
  }

  @override
  String hoursAgo(int n) {
    return 'قبل $n س';
  }

  @override
  String daysAgo(int n) {
    return 'قبل $n ي';
  }

  @override
  String weeksAgo(int n) {
    return 'قبل $n أسبوع';
  }

  @override
  String monthsAgo(int n) {
    return 'قبل $n شهر';
  }

  @override
  String yearsAgo(int n) {
    return 'قبل $n سنة';
  }

  @override
  String albumDeleted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'حُذف الألبوم · نُقل $n طابع إلى غير مصنفة',
      many: 'حُذف الألبوم · نُقل $n طابعًا إلى غير مصنفة',
      few: 'حُذف الألبوم · نُقلت $n طوابع إلى غير مصنفة',
      two: 'حُذف الألبوم · نُقل طابعان إلى غير مصنفة',
      one: 'حُذف الألبوم · نُقل طابع واحد إلى غير مصنفة',
      zero: 'حُذف الألبوم',
    );
    return '$_temp0';
  }

  @override
  String get collectionMenu => 'خيارات المجموعة';

  @override
  String get editCollection => 'تعديل المجموعة';

  @override
  String get renameCollectionTitle => 'إعادة تسمية المجموعة';

  @override
  String get deleteCollection => 'حذف المجموعة';

  @override
  String get collectionCoverUpdated => 'حُدّث غلاف المجموعة';

  @override
  String get albumDeletedKept => 'حُذف الألبوم · بقيت الطوابع في المكتبة';

  @override
  String get stampsHeading => 'الطوابع';

  @override
  String get sortStamps => 'ترتيب الطوابع';

  @override
  String get sortOldest => 'الأقدم أولًا';

  @override
  String get sortName => 'الاسم';

  @override
  String get nothingCollected => 'لا شيء هنا بعد.';

  @override
  String get addStamp => 'إضافة طابع';

  @override
  String stampOptions(String name) {
    return 'خيارات $name';
  }

  @override
  String get edit => 'تعديل';

  @override
  String get moveToAnother => 'نقل إلى مجموعة أخرى';

  @override
  String get moveToCollectionMenu => 'نقل إلى مجموعة';

  @override
  String get moveToCollection => 'نقل إلى مجموعة';

  @override
  String get duplicate => 'تكرار';

  @override
  String get removeFromCollection => 'إزالة من المجموعة';

  @override
  String get deleteStamp => 'حذف الطابع';

  @override
  String get delete => 'حذف';

  @override
  String get deleteAlbumTitle => 'حذف الألبوم؟';

  @override
  String deleteAlbumBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'لن تُحذف الطوابع الموجودة فيه ($n)، بل ستُنقل إلى غير مصنفة.',
      many: 'لن تُحذف الطوابع الموجودة فيه ($n)، بل ستُنقل إلى غير مصنفة.',
      few: 'لن تُحذف الطوابع الموجودة فيه ($n)، بل ستُنقل إلى غير مصنفة.',
      two: 'لن يُحذف الطابعان الموجودان فيه، بل سيُنقلان إلى غير مصنفة.',
      one: 'لن يُحذف الطابع الموجود فيه، بل سيُنقل إلى غير مصنفة.',
      zero: 'لا توجد طوابع في هذا الألبوم.',
    );
    return '$_temp0';
  }

  @override
  String get deleteStampTitle => 'حذف الطابع؟';

  @override
  String get deleteStampBody => 'سيُحذف الطابع نهائيًا من مكتبتك.';

  @override
  String get removeStampBody => 'سيُزال الطابع نهائيًا من مكتبتك.';

  @override
  String duplicated(String name) {
    return 'كُرّر «$name»';
  }

  @override
  String removedFromAlbum(String name) {
    return 'أُزيل «$name» من الألبوم · بقي الطابع';
  }

  @override
  String deletedNamed(String name) {
    return 'حُذف «$name»';
  }

  @override
  String get stampDeleted => 'حُذف الطابع';

  @override
  String movedTo(String name) {
    return 'نُقل إلى $name';
  }

  @override
  String get renameStamp => 'إعادة تسمية الطابع';

  @override
  String get toggleFavourite => 'تبديل المفضلة';

  @override
  String get stampAddedToFavourites => 'أُضيف إلى المفضلة';

  @override
  String get moreOptionsMenu => 'خيارات أخرى';

  @override
  String get openFullScreen => 'فتح الطابع بملء الشاشة';

  @override
  String get closeFullScreen => 'إغلاق ملء الشاشة';

  @override
  String get zoomStamp => 'تكبير الطابع';

  @override
  String get share => 'مشاركة';

  @override
  String get shareStamp => 'مشاركة الطابع';

  @override
  String get instagramStory => 'قصة Instagram';

  @override
  String get instagramPost => 'منشور Instagram';

  @override
  String get moreApps => 'تطبيقات أخرى';

  @override
  String get removeLabel => 'إزالة عبارة POSTMARK';

  @override
  String get savedToGallery => 'حُفظ في معرض الصور';

  @override
  String get imageUnavailable => 'ملف الصورة غير متاح';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get appearance => 'المظهر';

  @override
  String get accentColour => 'لون التمييز';

  @override
  String get accentCoral => 'مرجاني دافئ';

  @override
  String get accentLavender => 'خزامى';

  @override
  String get accentSage => 'مريمية';

  @override
  String get accentButter => 'زبدي';

  @override
  String get accentRose => 'وردي';

  @override
  String get accentTeal => 'أزرق مخضر';

  @override
  String themeApplied(String name) {
    return 'طُبّق لون $name';
  }

  @override
  String get editorAppearance => 'مظهر المحرر';

  @override
  String get editorAppearanceNote => 'ينطبق على محرر الطوابع فقط';

  @override
  String get lightMode => 'فاتح';

  @override
  String get darkMode => 'داكن';

  @override
  String get editorSetLight => 'المحرر الآن فاتح';

  @override
  String get editorSetDark => 'المحرر الآن داكن';

  @override
  String get storageAndBackup => 'التخزين والنسخ الاحتياطي';

  @override
  String get backupAndRestore => 'النسخ والاستعادة';

  @override
  String get googleDrive => 'Google Drive';

  @override
  String get localStorage => 'التخزين المحلي';

  @override
  String get calculating => 'جارٍ الحساب...';

  @override
  String storageUsed(String size) {
    return 'المستخدم: $size';
  }

  @override
  String get storageRefreshed => 'حُدّث التخزين المحلي';

  @override
  String get preferences => 'التفضيلات';

  @override
  String get hapticFeedback => 'الاهتزاز اللمسي';

  @override
  String get hapticsOn => 'شُغّل الاهتزاز اللمسي';

  @override
  String get hapticsOff => 'أُوقف الاهتزاز اللمسي';

  @override
  String get exportFormat => 'تنسيق التصدير الافتراضي';

  @override
  String exportFormatSet(String format) {
    return 'التصدير الافتراضي: $format';
  }

  @override
  String get autoSaveDrafts => 'حفظ المسودات تلقائيًا';

  @override
  String get autoSaveOn => 'شُغّل حفظ المسودات تلقائيًا';

  @override
  String get autoSaveOff => 'أُوقف حفظ المسودات تلقائيًا';

  @override
  String get appLanguage => 'لغة التطبيق';

  @override
  String languageSet(String name) {
    return 'اللغة: $name';
  }

  @override
  String get postmarkPremium => 'POSTMARK Premium';

  @override
  String get managePremium => 'إدارة بريميوم';

  @override
  String get aboutAndSupport => 'حول التطبيق والدعم';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String get termsOfService => 'شروط الخدمة';

  @override
  String get contactSupport => 'الاتصال بالدعم';

  @override
  String get ratePostmark => 'تقييم POSTMARK';

  @override
  String get appVersionLabel => 'إصدار التطبيق';

  @override
  String versionValue(String version) {
    return 'v$version';
  }

  @override
  String sizeBytes(String n) {
    return '$n بايت';
  }

  @override
  String sizeKilobytes(String n) {
    return '$n ك.ب';
  }

  @override
  String sizeMegabytes(String n) {
    return '$n م.ب';
  }

  @override
  String sizeGigabytes(String n) {
    return '$n غ.ب';
  }

  @override
  String get notConnected => 'غير متصل';

  @override
  String get driveConnected => 'متصل';

  @override
  String get connectDrive => 'ربط Drive';

  @override
  String get disconnect => 'قطع الاتصال';

  @override
  String get driveNowConnected => 'رُبط Google Drive';

  @override
  String get driveNowDisconnected => 'قُطع اتصال Google Drive';

  @override
  String get driveNotSetUp =>
      'النسخ الاحتياطي إلى Google Drive غير متاح بعد في هذا الإصدار.';

  @override
  String get driveOffline =>
      'لا يوجد اتصال بالإنترنت. حاول مجددًا عند الاتصال.';

  @override
  String get driveFull => 'مساحة Google Drive ممتلئة.';

  @override
  String get driveAccessLost => 'يحتاج Google Drive إلى إذنك. اربطه من جديد.';

  @override
  String get driveUnknown => 'حدث خطأ في Google Drive. حاول لاحقًا.';

  @override
  String get appDataBackup => 'نسخ بيانات التطبيق';

  @override
  String get lastBackup => 'آخر نسخة';

  @override
  String get never => 'أبدًا';

  @override
  String get backupSize => 'الحجم';

  @override
  String get backupStatus => 'الحالة';

  @override
  String get notBackedUp => 'لا نسخة';

  @override
  String get backupSuccess => 'ناجح';

  @override
  String get backUpNow => 'نسخ احتياطي الآن';

  @override
  String get backingUp => 'جارٍ النسخ الاحتياطي...';

  @override
  String backingUpPercent(String percent) {
    return 'جارٍ النسخ الاحتياطي... $percent';
  }

  @override
  String get backupFailed => 'فشل';

  @override
  String get backupSaved => 'حُفظت النسخة في Google Drive';

  @override
  String backupSavedWithout(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'حُفظت النسخة دون $n طابع صورها مفقودة',
      many: 'حُفظت النسخة دون $n طابعًا صورها مفقودة',
      few: 'حُفظت النسخة دون $n طوابع صورها مفقودة',
      two: 'حُفظت النسخة دون طابعين صورهما مفقودة',
      one: 'حُفظت النسخة دون طابع واحد صورته مفقودة',
      zero: 'حُفظت النسخة كاملة',
    );
    return '$_temp0';
  }

  @override
  String get connectDriveFirst => 'اربط Google Drive أولًا للنسخ الاحتياطي';

  @override
  String get automaticBackup => 'نسخ احتياطي تلقائي';

  @override
  String get automaticBackupOn => 'شُغّل النسخ الاحتياطي التلقائي';

  @override
  String get automaticBackupOff => 'أُوقف النسخ الاحتياطي التلقائي';

  @override
  String get frequency => 'التكرار';

  @override
  String get daily => 'يومي';

  @override
  String get weekly => 'أسبوعي';

  @override
  String frequencySet(String name) {
    return 'تكرار النسخ: $name';
  }

  @override
  String get previousBackups => 'النسخ السابقة';

  @override
  String backupCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n نسخة',
      many: '$n نسخة',
      few: '$n نسخ',
      two: 'نسختان',
      one: 'نسخة واحدة',
      zero: 'لا نسخ',
    );
    return '$_temp0';
  }

  @override
  String get noBackupsYet => 'لا نسخ احتياطية بعد.';

  @override
  String get backupActions => 'إجراءات النسخة';

  @override
  String get backupOptions => 'خيارات النسخة';

  @override
  String get backupDeleted => 'حُذفت النسخة';

  @override
  String get restoreBackup => 'استعادة النسخة';

  @override
  String get restoreBackupBody =>
      'استعادة هذه النسخة؟ ستحل محل مجموعتك الحالية.';

  @override
  String get restoringBackup => 'جارٍ استعادة الطوابع والمجموعات...';

  @override
  String get phoneFull => 'لا توجد مساحة كافية على هذا الهاتف.';

  @override
  String get backupTooNew => 'حدّث POSTMARK لاستعادة هذه النسخة';

  @override
  String get backupDamaged =>
      'هذه النسخة تالفة ولا يمكن استعادتها. لم تتغير مجموعتك.';

  @override
  String get backupBusy => 'انتظر حتى يكتمل النسخ الاحتياطي.';

  @override
  String get backupRestored => 'استُعيدت المجموعة بنجاح';

  @override
  String get closePremium => 'إغلاق بريميوم';

  @override
  String get premiumHeadline => 'اجعل كل ذكرى\nاستثنائية.';

  @override
  String get premiumSubtitle => 'افتح تصاميم حصرية ومزيدًا من حرية الإبداع.';

  @override
  String get benefitTemplates => 'قوالب حصرية';

  @override
  String get benefitTemplatesNote => 'مكتبة بريميوم كاملة.';

  @override
  String get benefitDesigns => 'تصاميم متقدمة';

  @override
  String get benefitDesignsNote => 'إطارات وخامات خاصة.';

  @override
  String get benefitFreedom => 'حرية الإبداع';

  @override
  String get benefitFreedomNote => 'أحجام وتخطيطات مخصصة.';

  @override
  String get benefitExport => 'تصدير عالي الدقة';

  @override
  String get benefitExportNote => 'صور أكبر وأوضح.';

  @override
  String get bestValue => 'أفضل قيمة';

  @override
  String get yearlyAccess => 'وصول يتجدد كل سنة';

  @override
  String get monthlyAccess => 'وصول يتجدد كل شهر';

  @override
  String get weeklyAccess => 'وصول يتجدد كل أسبوع';

  @override
  String get yearlyBilling => 'دفع سنوي متجدد عبر Google Play. ألغِ في أي وقت.';

  @override
  String get monthlyBilling =>
      'دفع شهري متجدد عبر Google Play. ألغِ في أي وقت.';

  @override
  String get weeklyBilling =>
      'دفع أسبوعي متجدد عبر Google Play. ألغِ في أي وقت.';

  @override
  String openingBilling(String plan) {
    return 'جارٍ فتح الدفع في Google Play ($plan)';
  }

  @override
  String get checkingPurchases => 'جارٍ التحقق من مشتريات Google Play...';

  @override
  String get restorePurchases => 'استعادة المشتريات';

  @override
  String get currentPlan => 'الخطة الحالية';

  @override
  String get premiumWelcome => 'مرحبًا بك في POSTMARK Premium';

  @override
  String get premiumRestored => 'اشتراك بريميوم فعّال';

  @override
  String planChanged(String plan) {
    return 'خطتك الآن: $plan';
  }

  @override
  String get alreadyYourPlan => 'هذه خطتك بالفعل';

  @override
  String get haveCode => 'هل لديك رمز؟';

  @override
  String get reviewCode => 'الرمز';

  @override
  String get wrongCode => 'هذا الرمز غير صحيح. تحقق منه وحاول مرة أخرى.';

  @override
  String get reviewAccessOn => 'ميزات Premium مفعّلة (وصول للمراجعة)';

  @override
  String get turnOff => 'إيقاف';

  @override
  String get reviewAccessOff => 'تم إيقاف وصول المراجعة';

  @override
  String get noPurchasesFound => 'لم يُعثر على مشتريات';

  @override
  String get purchasePending => 'دفعتك قيد الانتظار. يُفتح بريميوم عند وصولها.';

  @override
  String get purchaseFailed => 'لم تكتمل عملية الشراء. يمكنك المحاولة مجددًا.';

  @override
  String get storeUnavailable => 'Google Play غير متاح الآن. حاول لاحقًا.';

  @override
  String get terms => 'الشروط';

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
    return '$name (نسخة)';
  }

  @override
  String get newAlbumTag => 'جديد';

  @override
  String get albumTagFallback => 'ألبوم';

  @override
  String sliderValue(String label, String value) {
    return '$label $value';
  }

  @override
  String get albumRecent => 'الأحدث';

  @override
  String get albumCamera => 'الكاميرا';

  @override
  String get albumFavourites => 'المفضلة';

  @override
  String get albumDownloads => 'التنزيلات';

  @override
  String get photoNotOpened => 'لا يمكن فتح هذه الصورة. جرّب صورة أخرى.';

  @override
  String get noRoomForPhoto =>
      'لا مساحة لهذه الصورة. أفرغ بعض المساحة وحاول مجددًا.';

  @override
  String get continueDraft => 'متابعة مسودتك؟';

  @override
  String get draftOrNew => 'لديك طابع لم يكتمل. بدء طابع جديد سيحذفه.';

  @override
  String get draftOrEdit => 'لديك طابع لم يكتمل. تعديل هذا سيحذفه.';

  @override
  String get draftOrStartOver =>
      'في هذا الطابع تغييرات لم تُحفظ. البدء من جديد سيحذفها.';

  @override
  String get startNew => 'بدء جديد';

  @override
  String get editThisOne => 'تعديل هذا';

  @override
  String get startOver => 'البدء من جديد';

  @override
  String get draftNotSaved =>
      'تعذّر حفظ المسودة. أفرغ بعض المساحة وحاول مجددًا.';

  @override
  String get effectVivid => 'زاهٍ';

  @override
  String get effectCinema => 'سينما';

  @override
  String get effectCoolMist => 'ضباب بارد';

  @override
  String get effectRose => 'وردي';

  @override
  String get effectSepia => 'بني داكن';

  @override
  String get effectDusk => 'غسق';

  @override
  String get saveChangesTitle => 'حفظ تغييراتك؟';

  @override
  String get saveChangesBody => 'لم تُحفظ كمسودة بعد.';

  @override
  String get discard => 'تجاهل';

  @override
  String get madeWithPostmark => 'صُنع بواسطة POSTMARK';

  @override
  String get preparingImage => 'جارٍ تجهيز طابعك…';

  @override
  String get galleryRefused =>
      'لحفظ الطوابع، اسمح لتطبيق POSTMARK بإضافة الصور من إعدادات الهاتف.';

  @override
  String get noRoomForStamp =>
      'لا مساحة لهذا الطابع. أفرغ بعض المساحة وحاول مجددًا.';

  @override
  String get imageNotMade => 'تعذّر إنشاء الصورة. حاول مرة أخرى.';

  @override
  String get bookView => 'عرض الكتاب';

  @override
  String get previousPage => 'الصفحة السابقة';

  @override
  String get nextPage => 'الصفحة التالية';

  @override
  String openingOf(String n, String total) {
    return '$n / $total';
  }

  @override
  String openingLabel(String n, String total) {
    return 'الصفحات $n من $total';
  }

  @override
  String bookPage(String n) {
    return 'الصفحة $n';
  }

  @override
  String get titlePage => 'صفحة العنوان';

  @override
  String bookImprint(String stamps, String years) {
    return '$stamps · $years';
  }

  @override
  String yearRange(String from, String to) {
    return '$from–$to';
  }

  @override
  String get styleArtistic => 'فني';

  @override
  String get styleMemories => 'ذكريات';

  @override
  String get styleCute => 'لطيف';

  @override
  String get styleSpecialMoments => 'لحظات خاصة';

  @override
  String get styleNature => 'طبيعة';

  @override
  String get styleDecorative => 'زخرفي';

  @override
  String get styleModern => 'عصري';

  @override
  String get styleWarm => 'دافئ';

  @override
  String get styleEditorial => 'تحريري';

  @override
  String get styleClean => 'نقي';

  @override
  String get shapeRectangular => 'مستطيل';

  @override
  String get orientationVertical => 'رأسي';

  @override
  String get orientationHorizontal => 'عرضي';

  @override
  String get layoutFramed => 'مؤطر';

  @override
  String get layoutFullFrame => 'ملء الإطار';

  @override
  String get layoutDoubleFrame => 'إطار مزدوج';

  @override
  String get borderPerforated => 'مثقبة';

  @override
  String get featureBorder => 'حافة مثقبة';

  @override
  String get featurePostmark => 'زخرفة ختم البريد';

  @override
  String get featureDate => 'تاريخ مخصص';

  @override
  String get featureText => 'نص قابل للتعديل';

  @override
  String get featurePhoto => 'استبدال الصورة';

  @override
  String get featureSerif => 'تعليق بخط مذيّل';

  @override
  String get featureTravelType => 'خطوط السفر';

  @override
  String get featureAtelierType => 'خطوط المشغل';

  @override
  String get sortPopular => 'الأكثر رواجًا';

  @override
  String get sortRecentlyAdded => 'المضافة مؤخرًا';

  @override
  String templateCollection(String category) {
    return 'مجموعة $category';
  }

  @override
  String get aboutSundayMemories =>
      'صباحات دافئة في عطلة الأسبوع، وطاولات مقهى مشمسة، وإطار هادئ لا يشيخ.';

  @override
  String get aboutSomewhereBeautiful =>
      'للأماكن والرحلات واللحظات التي لا تريد نسيانها أبدًا.';

  @override
  String get aboutLittleBlooms =>
      'سيقان نضرة وضوء ناعم، مضغوطة برفق على الصفحة.';

  @override
  String get aboutModernMoments =>
      'خطوط نقية ومساحة رحبة لمشاهد كل يوم التي تحبها.';

  @override
  String get aboutDearSummer => 'أيام طويلة، وشعر مالح، وأصدقاء جعلوها ذهبية.';

  @override
  String get aboutGoldenHour =>
      'ضوء مساء ناعم مع خطوط رفيعة ونسب تليق بالمعارض.';

  @override
  String get aboutPressedLinen =>
      'خضرة هادئة على كتان ناعم، للأيام البطيئة البسيطة.';

  @override
  String get aboutEveningToast =>
      'موائد على ضوء الشموع وكؤوس مرفوعة، محفوظة لسنوات قادمة.';

  @override
  String get aboutWildflowerPost =>
      'نزهة بين الأعشاب الطويلة، أُرسلت إلى البيت بحب.';

  @override
  String get aboutSomewhereNew =>
      'هواء جبلي نقي وطرق مفتوحة وأختام بريد واضحة لرحلتك القادمة.';

  @override
  String get aboutVintageAir =>
      'ألوان بهتت تحت الشمس من أيام البريد الجوي الذهبية.';

  @override
  String get aboutCoastalPost =>
      'درجات مضيئة وماء أزرق وبطاقة بريدية من الشاطئ.';

  @override
  String get aboutBotanical => 'صفحة زهور مجففة للحدائق والأسواق والباقات.';

  @override
  String get aboutCleanFrame => 'صورتك فقط، وخط رفيع، ومساحة واسعة للتنفس.';

  @override
  String get aboutAtelier => 'ألوان المعارض وورق دافئ لأجمل صورك.';

  @override
  String get aboutKeepsake => 'للأمسيات التي ستظل تتحدث عنها في العام القادم.';

  @override
  String get linkUnavailable => 'غير متاح بعد في هذا الإصدار.';

  @override
  String get linkNotOpened => 'تعذّر فتح هذه الصفحة. حاول مرة أخرى.';

  @override
  String supportAddress(String address) {
    return 'راسلنا على $address';
  }
}
