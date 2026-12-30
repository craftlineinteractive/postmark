// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get appTitle => 'Postmark';

  @override
  String get brandName => 'POSTMARK';

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get save => 'บันทึก';

  @override
  String get close => 'ปิด';

  @override
  String get back => 'กลับ';

  @override
  String get premium => 'พรีเมียม';

  @override
  String get navHome => 'หน้าแรก';

  @override
  String get navExplore => 'สำรวจ';

  @override
  String get navCreate => 'สร้าง';

  @override
  String get navCollection => 'คอลเลกชัน';

  @override
  String get navSettings => 'ตั้งค่า';

  @override
  String get createNewStamp => 'สร้างแสตมป์ใหม่';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get skip => 'ข้าม';

  @override
  String get continueLabel => 'ต่อไป';

  @override
  String get getStarted => 'เริ่มเลย';

  @override
  String get tagline => 'ทำทุกช่วงเวลาให้น่าจดจำ';

  @override
  String get preparingMemories => 'กำลังเตรียมความทรงจำของคุณ';

  @override
  String onboardingStep(int step, int total) {
    return 'หน้า $step จาก $total';
  }

  @override
  String get onboarding1Title => 'ภาพของคุณ\nในรูปแบบแสตมป์';

  @override
  String get onboarding1Body =>
      'เปลี่ยนช่วงเวลาโปรดให้เป็นของที่ระลึกชิ้นเล็กแสนสวย สร้างแสตมป์ในสไตล์ที่เป็นตัวคุณ';

  @override
  String get onboarding2Title => 'ช่วงเวลาเล็ก ๆ\nสะสมไว้อย่างงดงาม';

  @override
  String get onboarding2Body =>
      'สร้างอัลบั้มของคุณเอง จัดเรียงแสตมป์โปรด และสะสมความทรงจำที่ควรค่าแก่การเก็บไว้';

  @override
  String get onboarding3Title => 'ความทรงจำของคุณ\nเป็นของคุณเสมอ';

  @override
  String get onboarding3Body =>
      'แสตมป์อยู่ในเครื่องของคุณ สำรองคอลเลกชันไว้ที่ Google Drive และกู้คืนได้ทุกเมื่อ';

  @override
  String get travelCollection => 'คอลเลกชันท่องเที่ยว';

  @override
  String get momentsAndPlaces => 'ช่วงเวลาและสถานที่';

  @override
  String memoriesCount(String n) {
    return '$n ความทรงจำ';
  }

  @override
  String get travels => 'การเดินทาง';

  @override
  String get family => 'ครอบครัว';

  @override
  String get moments => 'ช่วงเวลา';

  @override
  String get privateAlbum => 'อัลบั้มส่วนตัว';

  @override
  String get onDevice => 'ในเครื่อง';

  @override
  String get backup => 'สำรอง';

  @override
  String get restore => 'กู้คืน';

  @override
  String get storedOnDevice => 'เก็บไว้ในเครื่องของคุณ สำรองเมื่อคุณต้องการ';

  @override
  String get yourMemoryStudio => 'สตูดิโอความทรงจำของคุณ';

  @override
  String get homeTitle => 'สร้างสิ่งที่น่าจดจำ';

  @override
  String get homeSubtitle => 'เปลี่ยนภาพโปรดเป็นแสตมป์สะสม';

  @override
  String get nextMemoryAwaits => 'ความทรงจำถัดไปรอคุณอยู่';

  @override
  String get createStamp => 'สร้างแสตมป์';

  @override
  String get exploreTemplates => 'สำรวจเทมเพลต';

  @override
  String get findYourStyle => 'ค้นหาสไตล์ของคุณ';

  @override
  String get seeAll => 'ดูทั้งหมด';

  @override
  String get viewAll => 'แสดงทั้งหมด';

  @override
  String get yourCollection => 'คอลเลกชันของคุณ';

  @override
  String get memoriesWillLiveHere => 'ความทรงจำของคุณจะอยู่ที่นี่';

  @override
  String get createCollection => 'สร้างคอลเลกชัน';

  @override
  String get styleVintage => 'วินเทจ';

  @override
  String get styleTravel => 'ท่องเที่ยว';

  @override
  String get styleFloral => 'ดอกไม้';

  @override
  String get styleMinimal => 'มินิมอล';

  @override
  String albumCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n อัลบั้ม',
    );
    return '$_temp0';
  }

  @override
  String stampCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'แสตมป์ $n ดวง',
    );
    return '$_temp0';
  }

  @override
  String unsortedStampCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'แสตมป์ที่ยังไม่จัด $n ดวง',
    );
    return '$_temp0';
  }

  @override
  String albumsAndStamps(String albums, String stamps) {
    return '$albums · $stamps';
  }

  @override
  String get stampLibrary => 'คลังแสตมป์';

  @override
  String get exploreTitle => 'ค้นหาสไตล์ที่ใช่';

  @override
  String get exploreSubtitle => 'ดีไซน์สวยสำหรับทุกความทรงจำเล็ก ๆ';

  @override
  String get searchTemplatesHint => 'ค้นหาสไตล์ ธีม...';

  @override
  String get searchTemplatesLabel => 'ค้นหาสไตล์และธีมแสตมป์';

  @override
  String get clearSearch => 'ล้างการค้นหา';

  @override
  String get filterAll => 'ทั้งหมด';

  @override
  String get free => 'ฟรี';

  @override
  String get filter => 'ตัวกรอง';

  @override
  String get editorsPick => 'บรรณาธิการแนะนำ';

  @override
  String get editorsPickTitle => 'ชิ้นส่วนเล็ก ๆ จากทุกที่';

  @override
  String get editorsPickBody => 'คอลเลกชันสวยที่ได้แรงบันดาลใจจากการเดินทาง';

  @override
  String get exploreCollection => 'สำรวจคอลเลกชัน';

  @override
  String get exploreDesigns => 'สำรวจดีไซน์';

  @override
  String get noStampsFound => 'ไม่พบแสตมป์';

  @override
  String get noStampsFoundBody => 'ลองค้นหาคำอื่นหรือสำรวจสไตล์อื่น';

  @override
  String get freshlyAdded => 'เพิ่งเพิ่มใหม่';

  @override
  String get freshlyAddedBody => 'ดีไซน์ใหม่สำหรับความทรงจำถัดไป';

  @override
  String get newLabel => 'ใหม่';

  @override
  String get filterAndSort => 'กรองและเรียง';

  @override
  String get format => 'รูปแบบ';

  @override
  String get style => 'สไตล์';

  @override
  String get sortBy => 'เรียงตาม';

  @override
  String get clearAll => 'ล้างทั้งหมด';

  @override
  String get apply => 'ใช้';

  @override
  String get template => 'เทมเพลต';

  @override
  String get addToFavourites => 'เพิ่มในรายการโปรด';

  @override
  String get removeFromFavourites => 'นำออกจากรายการโปรด';

  @override
  String get savedToFavourites => 'บันทึกในรายการโปรดแล้ว';

  @override
  String get removedFromFavourites => 'นำออกจากรายการโปรดแล้ว';

  @override
  String get shareTemplatePreview => 'แชร์ตัวอย่างเทมเพลต';

  @override
  String get designPreview => 'ตัวอย่างดีไซน์';

  @override
  String get original => 'ต้นฉบับ';

  @override
  String get alternate => 'แบบอื่น';

  @override
  String get photoWillReplace => 'ภาพของคุณจะแทนที่ภาพตัวอย่าง';

  @override
  String get specifications => 'รายละเอียด';

  @override
  String get specOrientation => 'การวางแนว';

  @override
  String get specShape => 'รูปทรง';

  @override
  String get specPhotoLayout => 'เลย์เอาต์ภาพ';

  @override
  String get specDesignStyle => 'สไตล์ดีไซน์';

  @override
  String get specBorder => 'ขอบ';

  @override
  String get whatsIncluded => 'มีอะไรบ้าง';

  @override
  String get youMightAlsoLike => 'คุณอาจชอบสิ่งนี้ด้วย';

  @override
  String get unlockPremium => 'ปลดล็อกพรีเมียม';

  @override
  String get useThisTemplate => 'ใช้เทมเพลตนี้';

  @override
  String get exploreFreeTemplates => 'ดูเทมเพลตฟรี';

  @override
  String get postmarkStudio => 'Postmark Studio';

  @override
  String get unlockAllDesigns => 'ปลดล็อกทุกดีไซน์แสตมป์';

  @override
  String get unlockAllDesignsBody =>
      'ใช้ทุกเทมเพลตสะสม ขอบพิเศษ และชุดท่องเที่ยวคัดสรรได้ไม่จำกัด';

  @override
  String get unlockAndUse => 'ปลดล็อกและใช้เทมเพลตนี้';

  @override
  String get planYearly => 'รายปี';

  @override
  String get planMonthly => 'รายเดือน';

  @override
  String get planWeekly => 'รายสัปดาห์';

  @override
  String pricePerYear(String price) {
    return '$price / ปี';
  }

  @override
  String pricePerMonth(String price) {
    return '$price / เดือน';
  }

  @override
  String pricePerWeek(String price) {
    return '$price / สัปดาห์';
  }

  @override
  String designCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ดีไซน์',
    );
    return '$_temp0';
  }

  @override
  String get newStamp => 'แสตมป์ใหม่';

  @override
  String get chooseYourPhoto => 'เลือกภาพของคุณ';

  @override
  String get chooseYourPhotoBody => 'เลือกช่วงเวลาที่คุณอยากเปลี่ยนเป็นแสตมป์';

  @override
  String get yourSelectedTemplate => 'เทมเพลตที่คุณเลือก';

  @override
  String get change => 'เปลี่ยน';

  @override
  String get chooseFromGallery => 'เลือกจากแกลเลอรี';

  @override
  String get selectFromPhotos => 'เลือกจากภาพของคุณ';

  @override
  String get takeAPhoto => 'ถ่ายภาพ';

  @override
  String get captureNewMoment => 'บันทึกช่วงเวลาใหม่';

  @override
  String get recentPhotos => 'ภาพล่าสุด';

  @override
  String get recent => 'ล่าสุด';

  @override
  String get albums => 'อัลบั้ม';

  @override
  String get photos => 'รูปภาพ';

  @override
  String get screenshots => 'ภาพหน้าจอ';

  @override
  String get noPhotosYet => 'ยังไม่มีภาพ';

  @override
  String get noPhotosYetBody => 'เลือกภาพจากเครื่องหรือบันทึกช่วงเวลาใหม่';

  @override
  String get selectedPhoto => 'ภาพที่เลือก';

  @override
  String get removeSelectedPhoto => 'นำภาพที่เลือกออก';

  @override
  String get photoStaysOnDevice => 'ภาพของคุณอยู่ในเครื่องของคุณเท่านั้น';

  @override
  String get photoAlbums => 'อัลบั้มภาพ';

  @override
  String get chooseMorePhotos => 'เลือกภาพเพิ่ม';

  @override
  String photoSize(String width, String height, String format) {
    return '$width × $height · $format';
  }

  @override
  String photoCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ภาพ',
    );
    return '$_temp0';
  }

  @override
  String photoTile(int n) {
    return 'ภาพที่ $n';
  }

  @override
  String get closeCamera => 'ปิดกล้อง';

  @override
  String get flash => 'แฟลช';

  @override
  String get auto => 'อัตโนมัติ';

  @override
  String get on => 'เปิด';

  @override
  String get off => 'ปิด';

  @override
  String get toggleGrid => 'แสดงหรือซ่อนเส้นตาราง';

  @override
  String get moreCameraOptions => 'ตัวเลือกกล้องเพิ่มเติม';

  @override
  String get timer => 'ตั้งเวลา';

  @override
  String get grid => 'เส้นตาราง';

  @override
  String get aspectRatio => 'อัตราส่วนภาพ';

  @override
  String get cameraSettings => 'ตั้งค่ากล้อง';

  @override
  String get cameraAccessNeeded => 'ต้องใช้สิทธิ์กล้อง';

  @override
  String get cameraAccessNeededBody =>
      'อนุญาตให้ใช้กล้องเพื่อถ่ายภาพสำหรับแสตมป์ของคุณ';

  @override
  String get tryAgain => 'ลองอีกครั้ง';

  @override
  String get useGallery => 'ใช้แกลเลอรี';

  @override
  String get openPhotoSelection => 'เปิดการเลือกภาพ';

  @override
  String get capturePhoto => 'กดถ่ายภาพ';

  @override
  String get switchCamera => 'สลับกล้องหน้าหรือหลัง';

  @override
  String get photoMode => 'ภาพ';

  @override
  String get portraitMode => 'บุคคล';

  @override
  String get cameraFailed => 'ถ่ายภาพไม่สำเร็จ ลองอีกครั้ง';

  @override
  String labelValue(String label, String value) {
    return '$label: $value';
  }

  @override
  String get retake => 'ถ่ายใหม่';

  @override
  String get editPhoto => 'แก้ไขภาพ';

  @override
  String get replace => 'แทนที่';

  @override
  String get replacePhoto => 'เปลี่ยนภาพ';

  @override
  String get takeNewPhoto => 'ถ่ายภาพใหม่';

  @override
  String get stampShape => 'รูปทรงแสตมป์';

  @override
  String get stampSize => 'ขนาดแสตมป์';

  @override
  String get shapePortrait => 'แนวตั้ง';

  @override
  String get shapeLandscape => 'แนวนอน';

  @override
  String get shapeSquare => 'สี่เหลี่ยมจัตุรัส';

  @override
  String get shapeCircle => 'วงกลม';

  @override
  String get sizeSmall => 'เล็ก';

  @override
  String get sizeMedium => 'กลาง';

  @override
  String get sizeLarge => 'ใหญ่';

  @override
  String sizeInMm(String width, String height) {
    return '$width×$height มม.';
  }

  @override
  String get chooseAStyle => 'เลือกสไตล์';

  @override
  String get seeAllTitle => 'ดูทั้งหมด';

  @override
  String get continueToEditor => 'ไปที่ตัวแก้ไข';

  @override
  String get reset => 'รีเซ็ต';

  @override
  String get crop => 'ครอบตัด';

  @override
  String get rotate => 'หมุน';

  @override
  String get flip => 'พลิก';

  @override
  String get brightness => 'ความสว่าง';

  @override
  String get contrast => 'คอนทราสต์';

  @override
  String get saturation => 'ความอิ่มสี';

  @override
  String timerSeconds(int n) {
    return '$n วิ';
  }

  @override
  String get stampSetup => 'ตั้งค่าแสตมป์';

  @override
  String get makeItYours => 'ทำให้เป็นของคุณ';

  @override
  String get shapeYourStamp => 'กำหนดรูปทรงแสตมป์';

  @override
  String get shapeYourStampBody =>
      'เลือกรูปแบบที่ทำให้ความทรงจำของคุณมีเอกลักษณ์';

  @override
  String get livePreview => 'ตัวอย่างสด';

  @override
  String get chooseYourShape => 'เลือกรูปทรง';

  @override
  String get selectYourSize => 'เลือกขนาด';

  @override
  String get customSize => 'ขนาดกำหนดเอง';

  @override
  String get sizeSmallHint => 'กะทัดรัด';

  @override
  String get sizeMediumHint => 'แนะนำ';

  @override
  String get sizeLargeHint => 'รายละเอียดมากขึ้น';

  @override
  String get photoFraming => 'การจัดกรอบภาพ';

  @override
  String get adjustPhoto => 'ปรับภาพ';

  @override
  String get adjustPhotoHint => 'ลากหรือบีบนิ้วเพื่อจัดตำแหน่งภาพ';

  @override
  String get done => 'เสร็จ';

  @override
  String get fillFrame => 'เต็มกรอบ';

  @override
  String get fillFrameHint => 'ชิดขอบถึงขอบ';

  @override
  String get fitPhoto => 'พอดีภาพ';

  @override
  String get fitPhotoHint => 'เห็นทั้งภาพ';

  @override
  String get detailShape => 'รูปทรง';

  @override
  String get detailSize => 'ขนาด';

  @override
  String get detailRatio => 'อัตราส่วน';

  @override
  String get detailExport => 'ส่งออก';

  @override
  String get printAndWeb => 'พิมพ์และเว็บ';

  @override
  String get templateDefaultsRestored => 'คืนค่าเริ่มต้นของเทมเพลตแล้ว';

  @override
  String get premiumCustomDimensions => 'ขนาดกำหนดเองพรีเมียม';

  @override
  String get customStampSize => 'ขนาดแสตมป์กำหนดเอง';

  @override
  String get lockRatio => 'ล็อกอัตราส่วน';

  @override
  String get width => 'กว้าง';

  @override
  String get height => 'สูง';

  @override
  String recommendedRange(String min, String max, String unit) {
    return 'ช่วงที่แนะนำ: $min – $max $unit';
  }

  @override
  String widthOutOfRange(String min, String max, String unit) {
    return 'ความกว้างต้องเป็น $min – $max $unit';
  }

  @override
  String heightOutOfRange(String min, String max, String unit) {
    return 'ความสูงต้องเป็น $min – $max $unit';
  }

  @override
  String get applySize => 'ใช้ขนาดนี้';

  @override
  String get customSizeApplied => 'ใช้ขนาดกำหนดเองแล้ว';

  @override
  String get editor => 'ตัวแก้ไข';

  @override
  String get closeEditor => 'ปิดตัวแก้ไข';

  @override
  String get undo => 'เลิกทำการแก้ไขล่าสุด';

  @override
  String get redo => 'ทำซ้ำการแก้ไข';

  @override
  String get lightWorkspace => 'พื้นที่ทำงานสว่าง';

  @override
  String get darkWorkspace => 'พื้นที่ทำงานมืด';

  @override
  String get moreEditorOptions => 'ตัวเลือกตัวแก้ไขเพิ่มเติม';

  @override
  String get zoomIn => 'ซูมเข้า';

  @override
  String get zoomOut => 'ซูมออก';

  @override
  String get fit => 'พอดี';

  @override
  String get layers => 'เลเยอร์';

  @override
  String get showGuides => 'แสดงเส้นนำ';

  @override
  String get hideGuides => 'ซ่อนเส้นนำ';

  @override
  String get resetDesign => 'รีเซ็ตดีไซน์';

  @override
  String get saveDraft => 'บันทึกฉบับร่าง';

  @override
  String get saveDraftMenu => 'บันทึกฉบับร่าง';

  @override
  String get draftSaved => 'บันทึกฉบับร่างในเครื่องแล้ว';

  @override
  String get selectPhotoLayer => 'เลือกเลเยอร์ภาพ';

  @override
  String get selectCaptionLayer => 'แก้ไขข้อความคำบรรยาย';

  @override
  String get editCaption => 'แก้ไขคำบรรยาย';

  @override
  String get toolPhoto => 'ภาพ';

  @override
  String get toolFrame => 'กรอบ';

  @override
  String get toolBorder => 'ขอบ';

  @override
  String get toolBackground => 'พื้นหลัง';

  @override
  String get toolText => 'ข้อความ';

  @override
  String get toolElements => 'องค์ประกอบ';

  @override
  String get toolEffects => 'เอฟเฟกต์';

  @override
  String get toolLayout => 'เลย์เอาต์';

  @override
  String get photoAdjustments => 'การปรับภาพ';

  @override
  String get restoreOriginal => 'คืนต้นฉบับ';

  @override
  String get photoRestored => 'คืนภาพเดิมแล้ว';

  @override
  String get flipHorizontal => 'พลิกแนวนอน';

  @override
  String get flipVertical => 'พลิกแนวตั้ง';

  @override
  String get warmth => 'ความอบอุ่น';

  @override
  String get stampFrame => 'กรอบแสตมป์';

  @override
  String get frameClassic => 'คลาสสิก';

  @override
  String get frameMinimal => 'มินิมอล';

  @override
  String get frameDouble => 'คู่';

  @override
  String get frameOrnate => 'ลวดลาย';

  @override
  String get perforatedBorder => 'ขอบปรุ';

  @override
  String get edgeStyle => 'สไตล์ขอบ';

  @override
  String get edgeClassic => 'รอยปรุคลาสสิก';

  @override
  String get edgeFine => 'รอยปรุละเอียด';

  @override
  String get edgeScalloped => 'หยัก';

  @override
  String get edgeStraight => 'ตรง';

  @override
  String get stampPaperColour => 'สีกระดาษแสตมป์';

  @override
  String get artworkOnly => 'เฉพาะงานออกแบบ';

  @override
  String get paperWhite => 'กระดาษขาว';

  @override
  String get paperIvory => 'กระดาษสีงาช้าง';

  @override
  String get paperBlush => 'กระดาษชมพูอ่อน';

  @override
  String get paperPeach => 'กระดาษสีพีช';

  @override
  String get paperSage => 'กระดาษเขียวเสจ';

  @override
  String get paperButter => 'กระดาษเหลืองเนย';

  @override
  String get typographyCaptions => 'ตัวอักษรและคำบรรยาย';

  @override
  String get cycleCaption => 'สลับคำบรรยาย';

  @override
  String get fontSerif => 'Instrument Serif';

  @override
  String get fontSans => 'Manrope';

  @override
  String get fontItalic => 'ตัวเอียงแบบนิตยสาร';

  @override
  String get postalDetails => 'รายละเอียดไปรษณีย์และสติกเกอร์';

  @override
  String get tapToToggle => 'แตะเพื่อเปิดหรือปิด';

  @override
  String get postmarkSeal => 'ตราประทับไปรษณีย์';

  @override
  String get destinationBadge => 'ป้ายจุดหมาย';

  @override
  String get botanicalPack => 'ชุดพฤกษา';

  @override
  String get photoEffects => 'เอฟเฟกต์ภาพ';

  @override
  String get photoOnly => 'เฉพาะภาพ';

  @override
  String get effectNatural => 'ธรรมชาติ';

  @override
  String get effectWarm => 'ฟิล์มอุ่น';

  @override
  String get effectVintage => 'วินเทจนุ่มนวล';

  @override
  String get effectMatte => 'ด้าน';

  @override
  String get effectBw => 'ขาวดำ';

  @override
  String get compositionLayout => 'การจัดองค์ประกอบ';

  @override
  String get preservesPhoto => 'คงภาพเดิมไว้';

  @override
  String get layoutClassic => 'แสตมป์คลาสสิก';

  @override
  String get layoutFull => 'เต็มภาพ';

  @override
  String get layoutEditorial => 'นิตยสาร';

  @override
  String get stampLayers => 'เลเยอร์ของแสตมป์';

  @override
  String get layerPostmark => 'ลายตราประทับ';

  @override
  String get layerTitle => 'ชื่อและวันที่';

  @override
  String get layerFrame => 'กรอบด้านใน';

  @override
  String get layerPhoto => 'ภาพหลัก';

  @override
  String get layerPaper => 'พื้นหลังกระดาษ';

  @override
  String showLayer(String name) {
    return 'แสดง$name';
  }

  @override
  String hideLayer(String name) {
    return 'ซ่อน$name';
  }

  @override
  String styleCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n สไตล์',
    );
    return '$_temp0';
  }

  @override
  String get saveStamp => 'บันทึกแสตมป์';

  @override
  String get saving => 'กำลังบันทึก...';

  @override
  String get stampName => 'ชื่อแสตมป์';

  @override
  String get stampNameHint => 'ตั้งชื่อแสตมป์ของคุณ';

  @override
  String get clearStampName => 'ล้างชื่อแสตมป์';

  @override
  String get date => 'วันที่';

  @override
  String get location => 'สถานที่';

  @override
  String get addLocation => 'เพิ่มสถานที่';

  @override
  String get saveToCollection => 'บันทึกในคอลเลกชัน';

  @override
  String get newCollection => 'คอลเลกชันใหม่';

  @override
  String get collectionName => 'ชื่อคอลเลกชัน';

  @override
  String get collectionNameHint => 'เช่น ฤดูร้อน 2026';

  @override
  String get createCollectionButton => 'สร้างคอลเลกชัน';

  @override
  String get untitledStamp => 'แสตมป์ไม่มีชื่อ';

  @override
  String createdNamed(String name) {
    return 'สร้าง “$name” แล้ว';
  }

  @override
  String savedTo(String name) {
    return 'บันทึกใน $name แล้ว';
  }

  @override
  String get stampSavedLocally => 'บันทึกแสตมป์ในเครื่องแล้ว';

  @override
  String get stampNotSaved => 'บันทึกแสตมป์ไม่สำเร็จ ลองอีกครั้ง';

  @override
  String get collectionNotCreated => 'สร้างคอลเลกชันไม่สำเร็จ ลองอีกครั้ง';

  @override
  String get myCollections => 'คอลเลกชันของฉัน';

  @override
  String get createNewCollection => 'สร้างคอลเลกชันใหม่';

  @override
  String get searchCollections => 'ค้นหาคอลเลกชัน';

  @override
  String get gridView => 'มุมมองตาราง';

  @override
  String get listView => 'มุมมองรายการ';

  @override
  String get sortCollections => 'เรียงคอลเลกชัน';

  @override
  String get sortRecent => 'ล่าสุด';

  @override
  String get sortRecentLong => 'อัปเดตล่าสุด';

  @override
  String get sortNewest => 'ใหม่สุด';

  @override
  String get sortAlphabetical => 'ตามตัวอักษร';

  @override
  String get sortAlphabeticalShort => 'A–Z';

  @override
  String get noAlbumsTitle => 'ให้ความทรงจำของคุณมีบ้าน';

  @override
  String get noAlbumsBody => 'รวมแสตมป์โปรดไว้ในอัลบั้มส่วนตัว';

  @override
  String noAlbumsMatch(String text) {
    return 'ไม่มีคอลเลกชันที่ตรงกับ “$text”';
  }

  @override
  String get unsorted => 'ยังไม่จัด';

  @override
  String get unsortedBody => 'รออัลบั้มอยู่';

  @override
  String get organize => 'จัดเรียง';

  @override
  String collectionOptions(String name) {
    return 'ตัวเลือกของคอลเลกชัน $name';
  }

  @override
  String get favourited => 'รายการโปรด';

  @override
  String get rename => 'เปลี่ยนชื่อ';

  @override
  String get changeCover => 'เปลี่ยนปก';

  @override
  String get favourite => 'ตั้งเป็นโปรด';

  @override
  String get removeFavourite => 'เลิกเป็นโปรด';

  @override
  String get deleteAlbum => 'ลบอัลบั้ม';

  @override
  String addedToFavourites(String name) {
    return 'เพิ่ม “$name” ในรายการโปรดแล้ว';
  }

  @override
  String renamedTo(String name) {
    return 'เปลี่ยนชื่อเป็น “$name” แล้ว';
  }

  @override
  String updatedCover(String name) {
    return 'อัปเดตปกของ “$name” แล้ว';
  }

  @override
  String get newCollectionTitle => 'คอลเลกชันใหม่';

  @override
  String get renameCollection => 'เปลี่ยนชื่อคอลเลกชัน';

  @override
  String get saveName => 'บันทึกชื่อ';

  @override
  String get albumName => 'ชื่ออัลบั้ม';

  @override
  String get albumNameHint => 'เช่น โปสต์การ์ดฤดูร้อน';

  @override
  String get coverPalette => 'สีปก';

  @override
  String get tintBlush => 'โทนชมพู';

  @override
  String get tintSage => 'โทนเสจ';

  @override
  String get tintButter => 'โทนเนย';

  @override
  String get tintPaper => 'โทนกระดาษ';

  @override
  String get untitledAlbum => 'อัลบั้มไม่มีชื่อ';

  @override
  String get changeCoverTitle => 'เปลี่ยนปก';

  @override
  String get giveAlbumName => 'ตั้งชื่ออัลบั้มของคุณ';

  @override
  String get coverStyle => 'สไตล์ปก';

  @override
  String get useYourOwnPhoto => 'ใช้ภาพของคุณเอง';

  @override
  String get addDescription => 'เพิ่มคำอธิบาย (ไม่บังคับ)';

  @override
  String get descriptionHint => 'บันทึกเกี่ยวกับอัลบั้มนี้ (ไม่บังคับ)';

  @override
  String get coverFromGallery => 'เลือกภาพจากแกลเลอรี';

  @override
  String get coverCycle => 'สลับปกสำเร็จรูป';

  @override
  String get coverPhotoUpdated => 'อัปเดตภาพปกแล้ว';

  @override
  String get albumNotSaved => 'บันทึกการเปลี่ยนแปลงไม่สำเร็จ ลองอีกครั้ง';

  @override
  String get coverClassic => 'คลาสสิก';

  @override
  String get coverTravel => 'ท่องเที่ยว';

  @override
  String get coverMinimal => 'มินิมอล';

  @override
  String get coverFloral => 'ดอกไม้';

  @override
  String get coverArtistic => 'ศิลปะ';

  @override
  String get coverVintage => 'วินเทจ';

  @override
  String get justNow => 'เมื่อสักครู่';

  @override
  String minutesAgo(int n) {
    return '$n นาทีก่อน';
  }

  @override
  String hoursAgo(int n) {
    return '$n ชม.ก่อน';
  }

  @override
  String daysAgo(int n) {
    return '$n วันก่อน';
  }

  @override
  String weeksAgo(int n) {
    return '$n สัปดาห์ก่อน';
  }

  @override
  String monthsAgo(int n) {
    return '$n เดือนก่อน';
  }

  @override
  String yearsAgo(int n) {
    return '$n ปีก่อน';
  }

  @override
  String albumDeleted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ลบอัลบั้มแล้ว · ย้ายแสตมป์ $n ดวงไปที่ยังไม่จัด',
      zero: 'ลบอัลบั้มแล้ว',
    );
    return '$_temp0';
  }

  @override
  String get collectionMenu => 'ตัวเลือกคอลเลกชัน';

  @override
  String get editCollection => 'แก้ไขคอลเลกชัน';

  @override
  String get renameCollectionTitle => 'เปลี่ยนชื่อคอลเลกชัน';

  @override
  String get deleteCollection => 'ลบคอลเลกชัน';

  @override
  String get collectionCoverUpdated => 'อัปเดตปกคอลเลกชันแล้ว';

  @override
  String get albumDeletedKept => 'ลบอัลบั้มแล้ว · แสตมป์ยังอยู่ในคลัง';

  @override
  String get stampsHeading => 'แสตมป์';

  @override
  String get sortStamps => 'เรียงแสตมป์';

  @override
  String get sortOldest => 'เก่าสุด';

  @override
  String get sortName => 'ชื่อ';

  @override
  String get nothingCollected => 'ยังไม่มีอะไรที่นี่';

  @override
  String get addStamp => 'เพิ่มแสตมป์';

  @override
  String stampOptions(String name) {
    return 'ตัวเลือกของ $name';
  }

  @override
  String get edit => 'แก้ไข';

  @override
  String get moveToAnother => 'ย้ายไปคอลเลกชันอื่น';

  @override
  String get moveToCollectionMenu => 'ย้ายไปที่คอลเลกชัน';

  @override
  String get moveToCollection => 'ย้ายไปที่คอลเลกชัน';

  @override
  String get duplicate => 'ทำสำเนา';

  @override
  String get removeFromCollection => 'นำออกจากคอลเลกชัน';

  @override
  String get deleteStamp => 'ลบแสตมป์';

  @override
  String get delete => 'ลบ';

  @override
  String get deleteAlbumTitle => 'ลบอัลบั้มไหม';

  @override
  String deleteAlbumBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'แสตมป์ $n ดวงในอัลบั้มจะไม่ถูกลบ แต่จะย้ายไปที่ยังไม่จัด',
      zero: 'อัลบั้มนี้ไม่มีแสตมป์',
    );
    return '$_temp0';
  }

  @override
  String get deleteStampTitle => 'ลบแสตมป์ไหม';

  @override
  String get deleteStampBody => 'แสตมป์จะถูกลบออกจากคลังของคุณอย่างถาวร';

  @override
  String get removeStampBody => 'แสตมป์จะถูกนำออกจากคลังของคุณอย่างถาวร';

  @override
  String duplicated(String name) {
    return 'ทำสำเนา “$name” แล้ว';
  }

  @override
  String removedFromAlbum(String name) {
    return 'นำ “$name” ออกจากอัลบั้มแล้ว · แสตมป์ยังอยู่';
  }

  @override
  String deletedNamed(String name) {
    return 'ลบ “$name” แล้ว';
  }

  @override
  String get stampDeleted => 'ลบแสตมป์แล้ว';

  @override
  String movedTo(String name) {
    return 'ย้ายไปที่ $name แล้ว';
  }

  @override
  String get renameStamp => 'เปลี่ยนชื่อแสตมป์';

  @override
  String get toggleFavourite => 'สลับรายการโปรด';

  @override
  String get stampAddedToFavourites => 'เพิ่มในรายการโปรดแล้ว';

  @override
  String get moreOptionsMenu => 'ตัวเลือกเพิ่มเติม';

  @override
  String get openFullScreen => 'เปิดแสตมป์เต็มหน้าจอ';

  @override
  String get closeFullScreen => 'ปิดเต็มหน้าจอ';

  @override
  String get zoomStamp => 'ซูมแสตมป์';

  @override
  String get share => 'แชร์';

  @override
  String get shareStamp => 'แชร์แสตมป์';

  @override
  String get instagramStory => 'สตอรี่ Instagram';

  @override
  String get instagramPost => 'โพสต์ Instagram';

  @override
  String get moreApps => 'แอปอื่น';

  @override
  String get removeLabel => 'เอาป้าย POSTMARK ออก';

  @override
  String get savedToGallery => 'บันทึกในแกลเลอรีแล้ว';

  @override
  String get imageUnavailable => 'ไม่มีไฟล์ภาพ';

  @override
  String get settingsTitle => 'ตั้งค่า';

  @override
  String get appearance => 'ลักษณะที่ปรากฏ';

  @override
  String get accentColour => 'สีเน้น';

  @override
  String get accentCoral => 'ปะการังอุ่น';

  @override
  String get accentLavender => 'ลาเวนเดอร์';

  @override
  String get accentSage => 'เสจ';

  @override
  String get accentButter => 'เนย';

  @override
  String get accentRose => 'กุหลาบ';

  @override
  String get accentTeal => 'เขียวหัวเป็ด';

  @override
  String themeApplied(String name) {
    return 'ใช้ธีม$nameแล้ว';
  }

  @override
  String get editorAppearance => 'ลักษณะตัวแก้ไข';

  @override
  String get editorAppearanceNote => 'ใช้กับตัวแก้ไขแสตมป์เท่านั้น';

  @override
  String get lightMode => 'สว่าง';

  @override
  String get darkMode => 'มืด';

  @override
  String get editorSetLight => 'ตั้งตัวแก้ไขเป็นโหมดสว่างแล้ว';

  @override
  String get editorSetDark => 'ตั้งตัวแก้ไขเป็นโหมดมืดแล้ว';

  @override
  String get storageAndBackup => 'พื้นที่เก็บและการสำรอง';

  @override
  String get backupAndRestore => 'สำรองและกู้คืน';

  @override
  String get googleDrive => 'Google Drive';

  @override
  String get localStorage => 'พื้นที่ในเครื่อง';

  @override
  String get calculating => 'กำลังคำนวณ...';

  @override
  String storageUsed(String size) {
    return 'ใช้ไป $size';
  }

  @override
  String get storageRefreshed => 'อัปเดตพื้นที่ในเครื่องแล้ว';

  @override
  String get preferences => 'การตั้งค่าทั่วไป';

  @override
  String get hapticFeedback => 'การสั่นตอบสนอง';

  @override
  String get hapticsOn => 'เปิดการสั่นตอบสนองแล้ว';

  @override
  String get hapticsOff => 'ปิดการสั่นตอบสนองแล้ว';

  @override
  String get exportFormat => 'รูปแบบส่งออกเริ่มต้น';

  @override
  String exportFormatSet(String format) {
    return 'ส่งออกเริ่มต้น: $format';
  }

  @override
  String get autoSaveDrafts => 'บันทึกร่างอัตโนมัติ';

  @override
  String get autoSaveOn => 'เปิดการบันทึกร่างอัตโนมัติแล้ว';

  @override
  String get autoSaveOff => 'ปิดการบันทึกร่างอัตโนมัติแล้ว';

  @override
  String get appLanguage => 'ภาษาของแอป';

  @override
  String languageSet(String name) {
    return 'ภาษา: $name';
  }

  @override
  String get postmarkPremium => 'POSTMARK Premium';

  @override
  String get managePremium => 'จัดการพรีเมียม';

  @override
  String get aboutAndSupport => 'เกี่ยวกับและช่วยเหลือ';

  @override
  String get privacyPolicy => 'นโยบายความเป็นส่วนตัว';

  @override
  String get termsOfService => 'ข้อกำหนดการใช้บริการ';

  @override
  String get contactSupport => 'ติดต่อฝ่ายช่วยเหลือ';

  @override
  String get ratePostmark => 'ให้คะแนน POSTMARK';

  @override
  String get appVersionLabel => 'เวอร์ชันแอป';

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
  String get notConnected => 'ไม่ได้เชื่อมต่อ';

  @override
  String get driveConnected => 'เชื่อมต่อแล้ว';

  @override
  String get connectDrive => 'เชื่อมต่อ Drive';

  @override
  String get disconnect => 'ยกเลิกการเชื่อมต่อ';

  @override
  String get driveNowConnected => 'เชื่อมต่อ Google Drive แล้ว';

  @override
  String get driveNowDisconnected => 'ยกเลิกการเชื่อมต่อ Google Drive แล้ว';

  @override
  String get driveNotSetUp =>
      'การสำรองไปที่ Google Drive ยังไม่พร้อมใช้ในเวอร์ชันนี้';

  @override
  String get driveOffline => 'ไม่มีอินเทอร์เน็ต ลองอีกครั้งเมื่อออนไลน์';

  @override
  String get driveFull => 'Google Drive ของคุณเต็มแล้ว';

  @override
  String get driveAccessLost =>
      'Google Drive ต้องการสิทธิ์จากคุณ โปรดเชื่อมต่ออีกครั้ง';

  @override
  String get driveUnknown => 'เกิดปัญหากับ Google Drive ลองอีกครั้งภายหลัง';

  @override
  String get appDataBackup => 'สำรองข้อมูลแอป';

  @override
  String get lastBackup => 'สำรองล่าสุด';

  @override
  String get never => 'ไม่เคย';

  @override
  String get backupSize => 'ขนาด';

  @override
  String get backupStatus => 'สถานะ';

  @override
  String get notBackedUp => 'ยังไม่ได้สำรอง';

  @override
  String get backupSuccess => 'สำเร็จ';

  @override
  String get backUpNow => 'สำรองตอนนี้';

  @override
  String get backingUp => 'กำลังสำรอง...';

  @override
  String backingUpPercent(String percent) {
    return 'กำลังสำรอง... $percent';
  }

  @override
  String get backupFailed => 'ไม่สำเร็จ';

  @override
  String get backupSaved => 'บันทึกข้อมูลสำรองใน Google Drive แล้ว';

  @override
  String backupSavedWithout(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'สำรองแล้ว ยกเว้นแสตมป์ $n ดวงที่ภาพหายไป',
    );
    return '$_temp0';
  }

  @override
  String get connectDriveFirst => 'เชื่อมต่อ Google Drive ก่อนเพื่อสำรอง';

  @override
  String get automaticBackup => 'สำรองอัตโนมัติ';

  @override
  String get automaticBackupOn => 'เปิดการสำรองอัตโนมัติแล้ว';

  @override
  String get automaticBackupOff => 'ปิดการสำรองอัตโนมัติแล้ว';

  @override
  String get frequency => 'ความถี่';

  @override
  String get daily => 'รายวัน';

  @override
  String get weekly => 'รายสัปดาห์';

  @override
  String frequencySet(String name) {
    return 'ความถี่ในการสำรอง: $name';
  }

  @override
  String get previousBackups => 'ข้อมูลสำรองก่อนหน้า';

  @override
  String backupCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ข้อมูลสำรอง $n ชุด',
    );
    return '$_temp0';
  }

  @override
  String get noBackupsYet => 'ยังไม่มีข้อมูลสำรอง';

  @override
  String get backupActions => 'การทำงานกับข้อมูลสำรอง';

  @override
  String get backupOptions => 'ตัวเลือกข้อมูลสำรอง';

  @override
  String get backupDeleted => 'ลบข้อมูลสำรองแล้ว';

  @override
  String get restoreBackup => 'กู้คืนข้อมูลสำรอง';

  @override
  String get restoreBackupBody =>
      'กู้คืนข้อมูลสำรองนี้ไหม คอลเลกชันปัจจุบันจะถูกแทนที่';

  @override
  String get restoringBackup => 'กำลังกู้คืนแสตมป์และคอลเลกชัน...';

  @override
  String get phoneFull => 'โทรศัพท์เครื่องนี้มีพื้นที่ว่างไม่พอ';

  @override
  String get backupTooNew => 'อัปเดต POSTMARK เพื่อกู้คืนข้อมูลสำรองนี้';

  @override
  String get backupDamaged =>
      'ข้อมูลสำรองนี้เสียหายและกู้คืนไม่ได้ คอลเลกชันของคุณไม่เปลี่ยนแปลง';

  @override
  String get backupBusy => 'โปรดรอจนกว่าการสำรองจะเสร็จ';

  @override
  String get backupRestored => 'กู้คืนคอลเลกชันสำเร็จ';

  @override
  String get closePremium => 'ปิดพรีเมียม';

  @override
  String get premiumHeadline => 'ทำทุกความทรงจำ\nให้พิเศษเหนือใคร';

  @override
  String get premiumSubtitle => 'ปลดล็อกดีไซน์พิเศษและอิสระในการสร้างสรรค์';

  @override
  String get benefitTemplates => 'เทมเพลตพิเศษ';

  @override
  String get benefitTemplatesNote => 'คลังแสตมป์พรีเมียมทั้งหมด';

  @override
  String get benefitDesigns => 'ดีไซน์ขั้นสูง';

  @override
  String get benefitDesignsNote => 'กรอบและพื้นผิวพิเศษ';

  @override
  String get benefitFreedom => 'อิสระในการสร้างสรรค์';

  @override
  String get benefitFreedomNote => 'กำหนดขนาดและเลย์เอาต์เอง';

  @override
  String get benefitExport => 'ส่งออกความละเอียดสูง';

  @override
  String get benefitExportNote => 'ภาพแสตมป์ใหญ่และคมชัดขึ้น';

  @override
  String get bestValue => 'คุ้มที่สุด';

  @override
  String get yearlyAccess => 'ต่ออายุทุกปี';

  @override
  String get monthlyAccess => 'ต่ออายุทุกเดือน';

  @override
  String get weeklyAccess => 'ต่ออายุทุกสัปดาห์';

  @override
  String get yearlyBilling =>
      'เรียกเก็บเงินรายปีผ่าน Google Play ยกเลิกได้ทุกเมื่อ';

  @override
  String get monthlyBilling =>
      'เรียกเก็บเงินรายเดือนผ่าน Google Play ยกเลิกได้ทุกเมื่อ';

  @override
  String get weeklyBilling =>
      'เรียกเก็บเงินรายสัปดาห์ผ่าน Google Play ยกเลิกได้ทุกเมื่อ';

  @override
  String openingBilling(String plan) {
    return 'กำลังเปิดการชำระเงิน Google Play ($plan)';
  }

  @override
  String get checkingPurchases => 'กำลังตรวจสอบการซื้อใน Google Play...';

  @override
  String get restorePurchases => 'กู้คืนการซื้อ';

  @override
  String get currentPlan => 'แพ็กเกจปัจจุบัน';

  @override
  String get premiumWelcome => 'ยินดีต้อนรับสู่ POSTMARK Premium';

  @override
  String get premiumRestored => 'พรีเมียมของคุณใช้งานอยู่';

  @override
  String planChanged(String plan) {
    return 'ตอนนี้แพ็กเกจของคุณคือ$plan';
  }

  @override
  String get alreadyYourPlan => 'นี่คือแพ็กเกจของคุณอยู่แล้ว';

  @override
  String get haveCode => 'มีรหัสไหม';

  @override
  String get reviewCode => 'รหัส';

  @override
  String get wrongCode => 'รหัสนี้ไม่ถูกต้อง ตรวจสอบแล้วลองอีกครั้ง';

  @override
  String get reviewAccessOn => 'Premium เปิดอยู่ (สิทธิ์สำหรับตรวจสอบ)';

  @override
  String get turnOff => 'ปิด';

  @override
  String get reviewAccessOff => 'ปิดสิทธิ์สำหรับตรวจสอบแล้ว';

  @override
  String get noPurchasesFound => 'ไม่พบการซื้อ';

  @override
  String get purchasePending =>
      'การชำระเงินของคุณรอดำเนินการ พรีเมียมจะปลดล็อกเมื่อได้รับแล้ว';

  @override
  String get purchaseFailed => 'การซื้อไม่สำเร็จ คุณลองอีกครั้งได้';

  @override
  String get storeUnavailable =>
      'Google Play ใช้ไม่ได้ในขณะนี้ โปรดลองอีกครั้งภายหลัง';

  @override
  String get terms => 'ข้อกำหนด';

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
    return '$name (สำเนา)';
  }

  @override
  String get newAlbumTag => 'ใหม่';

  @override
  String get albumTagFallback => 'อัลบั้ม';

  @override
  String sliderValue(String label, String value) {
    return '$label $value';
  }

  @override
  String get albumRecent => 'ล่าสุด';

  @override
  String get albumCamera => 'กล้อง';

  @override
  String get albumFavourites => 'รายการโปรด';

  @override
  String get albumDownloads => 'ดาวน์โหลด';

  @override
  String get photoNotOpened => 'เปิดภาพนี้ไม่ได้ ลองภาพอื่น';

  @override
  String get noRoomForPhoto =>
      'ไม่มีที่ว่างสำหรับภาพนี้ เพิ่มพื้นที่ว่างแล้วลองอีกครั้ง';

  @override
  String get continueDraft => 'ทำฉบับร่างต่อไหม';

  @override
  String get draftOrNew =>
      'คุณมีแสตมป์ที่ยังไม่เสร็จ การเริ่มใหม่จะลบแสตมป์นั้น';

  @override
  String get draftOrEdit =>
      'คุณมีแสตมป์ที่ยังไม่เสร็จ การแก้ไขดวงนี้จะลบแสตมป์นั้น';

  @override
  String get draftOrStartOver =>
      'แสตมป์นี้มีการเปลี่ยนแปลงที่ยังไม่บันทึก การเริ่มใหม่จะลบทิ้ง';

  @override
  String get startNew => 'เริ่มใหม่';

  @override
  String get editThisOne => 'แก้ไขดวงนี้';

  @override
  String get startOver => 'เริ่มต้นใหม่';

  @override
  String get draftNotSaved =>
      'บันทึกฉบับร่างไม่สำเร็จ เพิ่มพื้นที่ว่างแล้วลองอีกครั้ง';

  @override
  String get effectVivid => 'สดใส';

  @override
  String get effectCinema => 'ภาพยนตร์';

  @override
  String get effectCoolMist => 'หมอกเย็น';

  @override
  String get effectRose => 'กุหลาบ';

  @override
  String get effectSepia => 'ซีเปีย';

  @override
  String get effectDusk => 'พลบค่ำ';

  @override
  String get saveChangesTitle => 'บันทึกการเปลี่ยนแปลงไหม';

  @override
  String get saveChangesBody => 'ยังไม่ได้เก็บเป็นฉบับร่าง';

  @override
  String get discard => 'ทิ้ง';

  @override
  String get madeWithPostmark => 'สร้างด้วย POSTMARK';

  @override
  String get preparingImage => 'กำลังเตรียมแสตมป์ของคุณ…';

  @override
  String get galleryRefused =>
      'หากต้องการบันทึกแสตมป์ โปรดอนุญาตให้ POSTMARK เพิ่มภาพในการตั้งค่าโทรศัพท์';

  @override
  String get noRoomForStamp =>
      'ไม่มีที่ว่างสำหรับแสตมป์นี้ เพิ่มพื้นที่ว่างแล้วลองอีกครั้ง';

  @override
  String get imageNotMade => 'สร้างภาพนี้ไม่ได้ ลองอีกครั้ง';

  @override
  String get bookView => 'มุมมองหนังสือ';

  @override
  String get previousPage => 'หน้าก่อน';

  @override
  String get nextPage => 'หน้าถัดไป';

  @override
  String openingOf(String n, String total) {
    return '$n / $total';
  }

  @override
  String openingLabel(String n, String total) {
    return 'หน้า $n จาก $total';
  }

  @override
  String bookPage(String n) {
    return 'หน้า $n';
  }

  @override
  String get titlePage => 'หน้าชื่อเรื่อง';

  @override
  String bookImprint(String stamps, String years) {
    return '$stamps · $years';
  }

  @override
  String yearRange(String from, String to) {
    return '$from–$to';
  }

  @override
  String get styleArtistic => 'ศิลปะ';

  @override
  String get styleMemories => 'ความทรงจำ';

  @override
  String get styleCute => 'น่ารัก';

  @override
  String get styleSpecialMoments => 'ช่วงเวลาพิเศษ';

  @override
  String get styleNature => 'ธรรมชาติ';

  @override
  String get styleDecorative => 'ตกแต่ง';

  @override
  String get styleModern => 'โมเดิร์น';

  @override
  String get styleWarm => 'อบอุ่น';

  @override
  String get styleEditorial => 'นิตยสาร';

  @override
  String get styleClean => 'สะอาดตา';

  @override
  String get shapeRectangular => 'สี่เหลี่ยมผืนผ้า';

  @override
  String get orientationVertical => 'แนวดิ่ง';

  @override
  String get orientationHorizontal => 'แนวราบ';

  @override
  String get layoutFramed => 'มีกรอบ';

  @override
  String get layoutFullFrame => 'เต็มเฟรม';

  @override
  String get layoutDoubleFrame => 'กรอบคู่';

  @override
  String get borderPerforated => 'แบบปรุ';

  @override
  String get featureBorder => 'ขอบปรุ';

  @override
  String get featurePostmark => 'ลายตราประทับ';

  @override
  String get featureDate => 'วันที่กำหนดเอง';

  @override
  String get featureText => 'แก้ไขข้อความได้';

  @override
  String get featurePhoto => 'เปลี่ยนภาพได้';

  @override
  String get featureSerif => 'คำบรรยายแบบมีเชิง';

  @override
  String get featureTravelType => 'ตัวอักษรแนวท่องเที่ยว';

  @override
  String get featureAtelierType => 'ตัวอักษรแนวอาเตอลิเยร์';

  @override
  String get sortPopular => 'ยอดนิยม';

  @override
  String get sortRecentlyAdded => 'เพิ่มล่าสุด';

  @override
  String templateCollection(String category) {
    return 'คอลเลกชัน$category';
  }

  @override
  String get aboutSundayMemories =>
      'เช้าวันหยุดอันอบอุ่น โต๊ะกาแฟกลางแดด และกรอบเรียบสงบเหนือกาลเวลา';

  @override
  String get aboutSomewhereBeautiful =>
      'สำหรับสถานที่ การเดินทาง และช่วงเวลาที่คุณไม่อยากลืม';

  @override
  String get aboutLittleBlooms =>
      'ก้านดอกสดกับแสงนุ่ม ทาบลงบนหน้ากระดาษอย่างแผ่วเบา';

  @override
  String get aboutModernMoments =>
      'เส้นสายสะอาดและพื้นที่โล่งสำหรับภาพประจำวันที่คุณรัก';

  @override
  String get aboutDearSummer =>
      'วันอันยาวนาน ผมกลิ่นเกลือ และเพื่อนที่ทำให้วันเหล่านั้นเป็นสีทอง';

  @override
  String get aboutGoldenHour =>
      'แสงเย็นอันนุ่มนวลในเส้นกรอบบางและสัดส่วนแบบแกลเลอรี';

  @override
  String get aboutPressedLinen =>
      'สีเขียวเงียบสงบบนผ้าลินินนุ่ม สำหรับวันช้า ๆ ที่เรียบง่าย';

  @override
  String get aboutEveningToast =>
      'โต๊ะใต้แสงเทียนกับแก้วที่ยกขึ้น เก็บไว้อีกนานหลายปี';

  @override
  String get aboutWildflowerPost =>
      'เดินเล่นผ่านทุ่งหญ้าสูง ส่งกลับบ้านด้วยความรัก';

  @override
  String get aboutSomewhereNew =>
      'อากาศภูเขาสดชื่น ถนนโล่ง และตราไปรษณีย์คมชัดสำหรับทริปถัดไป';

  @override
  String get aboutVintageAir => 'โทนสีจางแดดจากยุคทองของไปรษณีย์อากาศ';

  @override
  String get aboutCoastalPost =>
      'บันไดสว่างไสว น้ำสีฟ้า และโปสต์การ์ดจากชายฝั่ง';

  @override
  String get aboutBotanical => 'หน้าดอกไม้ทับแห้งสำหรับสวน ตลาด และช่อดอกไม้';

  @override
  String get aboutCleanFrame => 'มีเพียงภาพของคุณ เส้นบาง ๆ และพื้นที่ให้หายใจ';

  @override
  String get aboutAtelier =>
      'โทนแบบแกลเลอรีและกระดาษอุ่นสำหรับภาพที่โดดเด่นที่สุดของคุณ';

  @override
  String get aboutKeepsake => 'สำหรับค่ำคืนที่ปีหน้าคุณก็ยังพูดถึง';

  @override
  String get linkUnavailable => 'ยังไม่พร้อมใช้ในเวอร์ชันนี้';

  @override
  String get linkNotOpened => 'เปิดหน้านี้ไม่ได้ ลองอีกครั้ง';

  @override
  String supportAddress(String address) {
    return 'เขียนถึงเราที่ $address';
  }
}
