// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'Postmark';

  @override
  String get brandName => 'POSTMARK';

  @override
  String get cancel => 'Hủy';

  @override
  String get save => 'Lưu';

  @override
  String get close => 'Đóng';

  @override
  String get back => 'Quay lại';

  @override
  String get premium => 'Premium';

  @override
  String get navHome => 'Trang chủ';

  @override
  String get navExplore => 'Khám phá';

  @override
  String get navCreate => 'Tạo';

  @override
  String get navCollection => 'Bộ sưu tập';

  @override
  String get navSettings => 'Cài đặt';

  @override
  String get createNewStamp => 'Tạo tem mới';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get skip => 'Bỏ qua';

  @override
  String get continueLabel => 'Tiếp tục';

  @override
  String get getStarted => 'Bắt đầu';

  @override
  String get tagline => 'Lưu giữ khoảnh khắc đáng nhớ.';

  @override
  String get preparingMemories => 'Đang chuẩn bị kỷ niệm của bạn';

  @override
  String onboardingStep(int step, int total) {
    return 'Trang $step / $total';
  }

  @override
  String get onboarding1Title => 'Ảnh của bạn,\nnay là những con tem.';

  @override
  String get onboarding1Body =>
      'Biến khoảnh khắc yêu thích thành món quà nhỏ xinh đẹp. Tạo con tem riêng theo phong cách của chính bạn.';

  @override
  String get onboarding2Title => 'Khoảnh khắc nhỏ.\nSưu tập thật đẹp.';

  @override
  String get onboarding2Body =>
      'Tạo album riêng, sắp xếp những con tem yêu thích và xây dựng bộ sưu tập kỷ niệm đáng giữ.';

  @override
  String get onboarding3Title => 'Kỷ niệm của bạn,\nluôn là của bạn.';

  @override
  String get onboarding3Body =>
      'Tem nằm trên thiết bị của bạn. Sao lưu bộ sưu tập lên Google Drive và khôi phục bất cứ khi nào cần.';

  @override
  String get travelCollection => 'Bộ sưu tập Du lịch';

  @override
  String get momentsAndPlaces => 'Khoảnh khắc & Nơi chốn';

  @override
  String memoriesCount(String n) {
    return '$n kỷ niệm';
  }

  @override
  String get travels => 'Chuyến đi';

  @override
  String get family => 'Gia đình';

  @override
  String get moments => 'Khoảnh khắc';

  @override
  String get privateAlbum => 'Album riêng tư';

  @override
  String get onDevice => 'Trên thiết bị';

  @override
  String get backup => 'Sao lưu';

  @override
  String get restore => 'Khôi phục';

  @override
  String get storedOnDevice =>
      'Lưu trên thiết bị của bạn. Sao lưu khi bạn muốn.';

  @override
  String get yourMemoryStudio => 'Xưởng kỷ niệm của bạn';

  @override
  String get homeTitle => 'Tạo điều gì đó đáng nhớ.';

  @override
  String get homeSubtitle => 'Biến ảnh yêu thích thành những con tem sưu tập.';

  @override
  String get nextMemoryAwaits => 'Kỷ niệm tiếp theo đang chờ bạn.';

  @override
  String get createStamp => 'Tạo tem';

  @override
  String get exploreTemplates => 'Khám phá mẫu';

  @override
  String get findYourStyle => 'Tìm phong cách của bạn';

  @override
  String get seeAll => 'Xem tất cả';

  @override
  String get viewAll => 'Hiện tất cả';

  @override
  String get yourCollection => 'Bộ sưu tập của bạn';

  @override
  String get memoriesWillLiveHere => 'Kỷ niệm của bạn sẽ sống ở đây.';

  @override
  String get createCollection => 'Tạo bộ sưu tập';

  @override
  String get styleVintage => 'Cổ điển';

  @override
  String get styleTravel => 'Du lịch';

  @override
  String get styleFloral => 'Hoa lá';

  @override
  String get styleMinimal => 'Tối giản';

  @override
  String albumCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n album',
    );
    return '$_temp0';
  }

  @override
  String stampCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n con tem',
    );
    return '$_temp0';
  }

  @override
  String unsortedStampCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n con tem chưa xếp',
    );
    return '$_temp0';
  }

  @override
  String albumsAndStamps(String albums, String stamps) {
    return '$albums · $stamps';
  }

  @override
  String get stampLibrary => 'Thư viện tem';

  @override
  String get exploreTitle => 'Tìm phong cách của bạn.';

  @override
  String get exploreSubtitle => 'Thiết kế đẹp cho từng kỷ niệm nhỏ.';

  @override
  String get searchTemplatesHint => 'Tìm phong cách, chủ đề...';

  @override
  String get searchTemplatesLabel => 'Tìm phong cách và chủ đề tem';

  @override
  String get clearSearch => 'Xóa tìm kiếm';

  @override
  String get filterAll => 'Tất cả';

  @override
  String get free => 'Miễn phí';

  @override
  String get filter => 'Lọc';

  @override
  String get editorsPick => 'Lựa chọn của biên tập';

  @override
  String get editorsPickTitle => 'Một mảnh nhỏ từ khắp nơi';

  @override
  String get editorsPickBody => 'Một bộ sưu tập đẹp lấy cảm hứng từ du lịch.';

  @override
  String get exploreCollection => 'Khám phá bộ sưu tập';

  @override
  String get exploreDesigns => 'Khám phá thiết kế';

  @override
  String get noStampsFound => 'Không tìm thấy tem.';

  @override
  String get noStampsFoundBody =>
      'Thử tìm từ khác hoặc khám phá phong cách khác.';

  @override
  String get freshlyAdded => 'Vừa thêm';

  @override
  String get freshlyAddedBody => 'Thiết kế mới cho kỷ niệm tiếp theo.';

  @override
  String get newLabel => 'Mới';

  @override
  String get filterAndSort => 'Lọc & Sắp xếp';

  @override
  String get format => 'Định dạng';

  @override
  String get style => 'Phong cách';

  @override
  String get sortBy => 'Sắp xếp theo';

  @override
  String get clearAll => 'Xóa hết';

  @override
  String get apply => 'Áp dụng';

  @override
  String get template => 'Mẫu';

  @override
  String get addToFavourites => 'Thêm vào yêu thích';

  @override
  String get removeFromFavourites => 'Bỏ khỏi yêu thích';

  @override
  String get savedToFavourites => 'Đã lưu vào yêu thích';

  @override
  String get removedFromFavourites => 'Đã bỏ khỏi yêu thích';

  @override
  String get shareTemplatePreview => 'Chia sẻ bản xem trước mẫu';

  @override
  String get designPreview => 'Xem trước thiết kế';

  @override
  String get original => 'Gốc';

  @override
  String get alternate => 'Kiểu khác';

  @override
  String get photoWillReplace => 'Ảnh của bạn sẽ thay ảnh mẫu.';

  @override
  String get specifications => 'Thông số';

  @override
  String get specOrientation => 'Hướng';

  @override
  String get specShape => 'Hình dạng';

  @override
  String get specPhotoLayout => 'Bố cục ảnh';

  @override
  String get specDesignStyle => 'Phong cách thiết kế';

  @override
  String get specBorder => 'Viền';

  @override
  String get whatsIncluded => 'Bao gồm những gì';

  @override
  String get youMightAlsoLike => 'Có thể bạn cũng thích';

  @override
  String get unlockPremium => 'Mở khóa Premium';

  @override
  String get useThisTemplate => 'Dùng mẫu này';

  @override
  String get exploreFreeTemplates => 'Xem mẫu miễn phí';

  @override
  String get postmarkStudio => 'Postmark Studio';

  @override
  String get unlockAllDesigns => 'Mở khóa mọi thiết kế tem';

  @override
  String get unlockAllDesignsBody =>
      'Dùng không giới hạn mọi mẫu sưu tập, viền đặc trưng và ấn bản du lịch chọn lọc.';

  @override
  String get unlockAndUse => 'Mở khóa & Dùng mẫu này';

  @override
  String get planYearly => 'Hằng năm';

  @override
  String get planMonthly => 'Hằng tháng';

  @override
  String get planWeekly => 'Hằng tuần';

  @override
  String pricePerYear(String price) {
    return '$price / năm';
  }

  @override
  String pricePerMonth(String price) {
    return '$price / tháng';
  }

  @override
  String pricePerWeek(String price) {
    return '$price / tuần';
  }

  @override
  String designCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n thiết kế',
    );
    return '$_temp0';
  }

  @override
  String get newStamp => 'Tem mới';

  @override
  String get chooseYourPhoto => 'Chọn ảnh của bạn.';

  @override
  String get chooseYourPhotoBody => 'Chọn khoảnh khắc bạn muốn biến thành tem.';

  @override
  String get yourSelectedTemplate => 'Mẫu bạn đã chọn';

  @override
  String get change => 'Đổi';

  @override
  String get chooseFromGallery => 'Chọn từ Thư viện';

  @override
  String get selectFromPhotos => 'Chọn trong ảnh của bạn';

  @override
  String get takeAPhoto => 'Chụp ảnh';

  @override
  String get captureNewMoment => 'Ghi lại khoảnh khắc mới';

  @override
  String get recentPhotos => 'Ảnh gần đây';

  @override
  String get recent => 'Gần đây';

  @override
  String get albums => 'Album';

  @override
  String get photos => 'Ảnh';

  @override
  String get screenshots => 'Ảnh màn hình';

  @override
  String get noPhotosYet => 'Chưa có ảnh nào.';

  @override
  String get noPhotosYetBody =>
      'Chọn ảnh từ thiết bị hoặc ghi lại khoảnh khắc mới.';

  @override
  String get selectedPhoto => 'Ảnh đã chọn';

  @override
  String get removeSelectedPhoto => 'Bỏ ảnh đã chọn';

  @override
  String get photoStaysOnDevice => 'Ảnh của bạn ở lại trên thiết bị của bạn.';

  @override
  String get photoAlbums => 'Album ảnh';

  @override
  String get chooseMorePhotos => 'Chọn thêm ảnh';

  @override
  String photoSize(String width, String height, String format) {
    return '$width × $height · $format';
  }

  @override
  String photoCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ảnh',
    );
    return '$_temp0';
  }

  @override
  String photoTile(int n) {
    return 'Ảnh $n';
  }

  @override
  String get closeCamera => 'Đóng máy ảnh';

  @override
  String get flash => 'Đèn flash';

  @override
  String get auto => 'Tự động';

  @override
  String get on => 'Bật';

  @override
  String get off => 'Tắt';

  @override
  String get toggleGrid => 'Hiện hoặc ẩn lưới';

  @override
  String get moreCameraOptions => 'Tùy chọn máy ảnh khác';

  @override
  String get timer => 'Hẹn giờ';

  @override
  String get grid => 'Lưới';

  @override
  String get aspectRatio => 'Tỷ lệ khung';

  @override
  String get cameraSettings => 'Cài đặt máy ảnh';

  @override
  String get cameraAccessNeeded => 'Cần quyền dùng máy ảnh';

  @override
  String get cameraAccessNeededBody =>
      'Cho phép dùng máy ảnh để chụp ảnh cho con tem của bạn.';

  @override
  String get tryAgain => 'Thử lại';

  @override
  String get useGallery => 'Dùng Thư viện';

  @override
  String get openPhotoSelection => 'Mở phần chọn ảnh';

  @override
  String get capturePhoto => 'Bấm chụp';

  @override
  String get switchCamera => 'Đổi máy ảnh trước hoặc sau';

  @override
  String get photoMode => 'Ảnh';

  @override
  String get portraitMode => 'Chân dung';

  @override
  String get cameraFailed => 'Không chụp được ảnh. Hãy thử lại.';

  @override
  String labelValue(String label, String value) {
    return '$label: $value';
  }

  @override
  String get retake => 'Chụp lại';

  @override
  String get editPhoto => 'Sửa ảnh';

  @override
  String get replace => 'Thay';

  @override
  String get replacePhoto => 'Thay ảnh';

  @override
  String get takeNewPhoto => 'Chụp ảnh mới';

  @override
  String get stampShape => 'Hình dạng tem';

  @override
  String get stampSize => 'Kích thước tem';

  @override
  String get shapePortrait => 'Dọc';

  @override
  String get shapeLandscape => 'Ngang';

  @override
  String get shapeSquare => 'Vuông';

  @override
  String get shapeCircle => 'Tròn';

  @override
  String get sizeSmall => 'Nhỏ';

  @override
  String get sizeMedium => 'Vừa';

  @override
  String get sizeLarge => 'Lớn';

  @override
  String sizeInMm(String width, String height) {
    return '$width×$height mm';
  }

  @override
  String get chooseAStyle => 'Chọn phong cách';

  @override
  String get seeAllTitle => 'Xem tất cả';

  @override
  String get continueToEditor => 'Tới trình chỉnh sửa';

  @override
  String get reset => 'Đặt lại';

  @override
  String get crop => 'Cắt';

  @override
  String get rotate => 'Xoay';

  @override
  String get flip => 'Lật';

  @override
  String get brightness => 'Độ sáng';

  @override
  String get contrast => 'Tương phản';

  @override
  String get saturation => 'Độ bão hòa';

  @override
  String timerSeconds(int n) {
    return '$n giây';
  }

  @override
  String get stampSetup => 'Thiết lập tem';

  @override
  String get makeItYours => 'Mang dấu ấn của bạn';

  @override
  String get shapeYourStamp => 'Tạo hình con tem.';

  @override
  String get shapeYourStampBody =>
      'Chọn định dạng mang lại nét riêng cho kỷ niệm của bạn.';

  @override
  String get livePreview => 'Xem trực tiếp';

  @override
  String get chooseYourShape => 'Chọn hình dạng';

  @override
  String get selectYourSize => 'Chọn kích thước';

  @override
  String get customSize => 'Kích thước riêng';

  @override
  String get sizeSmallHint => 'Nhỏ gọn';

  @override
  String get sizeMediumHint => 'Nên dùng';

  @override
  String get sizeLargeHint => 'Nhiều chi tiết';

  @override
  String get photoFraming => 'Khung ảnh';

  @override
  String get adjustPhoto => 'Chỉnh ảnh';

  @override
  String get adjustPhotoHint => 'Kéo hoặc chụm ảnh để đặt vị trí';

  @override
  String get done => 'Xong';

  @override
  String get fillFrame => 'Lấp đầy khung';

  @override
  String get fillFrameHint => 'Từ mép tới mép';

  @override
  String get fitPhoto => 'Vừa ảnh';

  @override
  String get fitPhotoHint => 'Toàn bộ ảnh';

  @override
  String get detailShape => 'Hình dạng';

  @override
  String get detailSize => 'Kích thước';

  @override
  String get detailRatio => 'Tỷ lệ';

  @override
  String get detailExport => 'Xuất';

  @override
  String get printAndWeb => 'In & Web';

  @override
  String get templateDefaultsRestored => 'Đã khôi phục mặc định của mẫu';

  @override
  String get premiumCustomDimensions => 'Kích thước riêng Premium';

  @override
  String get customStampSize => 'Kích thước tem riêng';

  @override
  String get lockRatio => 'Khóa tỷ lệ';

  @override
  String get width => 'Rộng';

  @override
  String get height => 'Cao';

  @override
  String recommendedRange(String min, String max, String unit) {
    return 'Khoảng nên dùng: $min – $max $unit.';
  }

  @override
  String widthOutOfRange(String min, String max, String unit) {
    return 'Chiều rộng phải từ $min – $max $unit.';
  }

  @override
  String heightOutOfRange(String min, String max, String unit) {
    return 'Chiều cao phải từ $min – $max $unit.';
  }

  @override
  String get applySize => 'Áp dụng kích thước';

  @override
  String get customSizeApplied => 'Đã áp dụng kích thước riêng';

  @override
  String get editor => 'Chỉnh sửa';

  @override
  String get closeEditor => 'Đóng trình chỉnh sửa';

  @override
  String get undo => 'Hoàn tác thay đổi cuối';

  @override
  String get redo => 'Làm lại thay đổi';

  @override
  String get lightWorkspace => 'Không gian làm việc sáng';

  @override
  String get darkWorkspace => 'Không gian làm việc tối';

  @override
  String get moreEditorOptions => 'Tùy chọn chỉnh sửa khác';

  @override
  String get zoomIn => 'Phóng to';

  @override
  String get zoomOut => 'Thu nhỏ';

  @override
  String get fit => 'Vừa khung';

  @override
  String get layers => 'Lớp';

  @override
  String get showGuides => 'Hiện đường gióng';

  @override
  String get hideGuides => 'Ẩn đường gióng';

  @override
  String get resetDesign => 'Đặt lại thiết kế';

  @override
  String get saveDraft => 'Lưu bản nháp';

  @override
  String get saveDraftMenu => 'Lưu bản nháp';

  @override
  String get draftSaved => 'Đã lưu bản nháp trên thiết bị';

  @override
  String get selectPhotoLayer => 'Chọn lớp ảnh';

  @override
  String get selectCaptionLayer => 'Sửa nội dung chú thích';

  @override
  String get editCaption => 'Sửa chú thích';

  @override
  String get toolPhoto => 'Ảnh';

  @override
  String get toolFrame => 'Khung';

  @override
  String get toolBorder => 'Viền';

  @override
  String get toolBackground => 'Nền';

  @override
  String get toolText => 'Chữ';

  @override
  String get toolElements => 'Chi tiết';

  @override
  String get toolEffects => 'Hiệu ứng';

  @override
  String get toolLayout => 'Bố cục';

  @override
  String get photoAdjustments => 'Điều chỉnh ảnh';

  @override
  String get restoreOriginal => 'Khôi phục bản gốc';

  @override
  String get photoRestored => 'Đã khôi phục ảnh';

  @override
  String get flipHorizontal => 'Lật ngang';

  @override
  String get flipVertical => 'Lật dọc';

  @override
  String get warmth => 'Độ ấm';

  @override
  String get stampFrame => 'Khung tem';

  @override
  String get frameClassic => 'Cổ điển';

  @override
  String get frameMinimal => 'Tối giản';

  @override
  String get frameDouble => 'Đôi';

  @override
  String get frameOrnate => 'Hoa văn';

  @override
  String get perforatedBorder => 'Viền răng cưa';

  @override
  String get edgeStyle => 'Kiểu viền';

  @override
  String get edgeClassic => 'Răng cưa cổ điển';

  @override
  String get edgeFine => 'Răng cưa mịn';

  @override
  String get edgeScalloped => 'Lượn sóng';

  @override
  String get edgeStraight => 'Thẳng';

  @override
  String get stampPaperColour => 'Màu giấy tem';

  @override
  String get artworkOnly => 'Chỉ hình vẽ';

  @override
  String get paperWhite => 'Giấy trắng';

  @override
  String get paperIvory => 'Giấy ngà ấm';

  @override
  String get paperBlush => 'Giấy hồng nhạt';

  @override
  String get paperPeach => 'Giấy đào ấm';

  @override
  String get paperSage => 'Giấy xanh xô thơm';

  @override
  String get paperButter => 'Giấy vàng bơ';

  @override
  String get typographyCaptions => 'Kiểu chữ & Chú thích';

  @override
  String get cycleCaption => 'Đổi chú thích';

  @override
  String get fontSerif => 'Instrument Serif';

  @override
  String get fontSans => 'Manrope';

  @override
  String get fontItalic => 'Nghiêng biên tập';

  @override
  String get postalDetails => 'Chi tiết bưu chính & Nhãn dán';

  @override
  String get tapToToggle => 'Chạm để bật tắt';

  @override
  String get postmarkSeal => 'Dấu bưu điện';

  @override
  String get destinationBadge => 'Huy hiệu điểm đến';

  @override
  String get botanicalPack => 'Bộ thực vật';

  @override
  String get photoEffects => 'Hiệu ứng ảnh';

  @override
  String get photoOnly => 'Chỉ ảnh';

  @override
  String get effectNatural => 'Tự nhiên';

  @override
  String get effectWarm => 'Phim ấm';

  @override
  String get effectVintage => 'Cổ điển nhẹ';

  @override
  String get effectMatte => 'Mờ';

  @override
  String get effectBw => 'Đen trắng';

  @override
  String get compositionLayout => 'Bố cục tổng thể';

  @override
  String get preservesPhoto => 'Giữ nguyên ảnh';

  @override
  String get layoutClassic => 'Tem cổ điển';

  @override
  String get layoutFull => 'Ảnh toàn phần';

  @override
  String get layoutEditorial => 'Tạp chí';

  @override
  String get stampLayers => 'Các lớp của tem';

  @override
  String get layerPostmark => 'Họa tiết dấu bưu điện';

  @override
  String get layerTitle => 'Tiêu đề & Ngày';

  @override
  String get layerFrame => 'Khung trong';

  @override
  String get layerPhoto => 'Ảnh chính';

  @override
  String get layerPaper => 'Nền giấy';

  @override
  String showLayer(String name) {
    return 'Hiện $name';
  }

  @override
  String hideLayer(String name) {
    return 'Ẩn $name';
  }

  @override
  String styleCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kiểu',
    );
    return '$_temp0';
  }

  @override
  String get saveStamp => 'Lưu tem';

  @override
  String get saving => 'Đang lưu...';

  @override
  String get stampName => 'Tên tem';

  @override
  String get stampNameHint => 'Đặt tên cho con tem';

  @override
  String get clearStampName => 'Xóa tên tem';

  @override
  String get date => 'Ngày';

  @override
  String get location => 'Địa điểm';

  @override
  String get addLocation => 'Thêm địa điểm';

  @override
  String get saveToCollection => 'Lưu vào bộ sưu tập';

  @override
  String get newCollection => 'Bộ sưu tập mới';

  @override
  String get collectionName => 'Tên bộ sưu tập';

  @override
  String get collectionNameHint => 'vd: Mùa hè 2026';

  @override
  String get createCollectionButton => 'Tạo bộ sưu tập';

  @override
  String get untitledStamp => 'Tem chưa đặt tên';

  @override
  String createdNamed(String name) {
    return 'Đã tạo “$name”';
  }

  @override
  String savedTo(String name) {
    return 'Đã lưu vào $name';
  }

  @override
  String get stampSavedLocally => 'Đã lưu tem trên thiết bị';

  @override
  String get stampNotSaved => 'Không lưu được tem. Hãy thử lại.';

  @override
  String get collectionNotCreated => 'Không tạo được bộ sưu tập. Hãy thử lại.';

  @override
  String get myCollections => 'Bộ sưu tập của tôi';

  @override
  String get createNewCollection => 'Tạo bộ sưu tập mới';

  @override
  String get searchCollections => 'Tìm bộ sưu tập';

  @override
  String get gridView => 'Xem dạng lưới';

  @override
  String get listView => 'Xem dạng danh sách';

  @override
  String get sortCollections => 'Sắp xếp bộ sưu tập';

  @override
  String get sortRecent => 'Gần đây';

  @override
  String get sortRecentLong => 'Mới cập nhật';

  @override
  String get sortNewest => 'Mới nhất';

  @override
  String get sortAlphabetical => 'Theo bảng chữ cái';

  @override
  String get sortAlphabeticalShort => 'A–Z';

  @override
  String get noAlbumsTitle => 'Cho kỷ niệm một mái nhà.';

  @override
  String get noAlbumsBody => 'Gom những con tem yêu thích vào album riêng.';

  @override
  String noAlbumsMatch(String text) {
    return 'Không có bộ sưu tập nào khớp với “$text”.';
  }

  @override
  String get unsorted => 'Chưa xếp';

  @override
  String get unsortedBody => 'Đang chờ một album';

  @override
  String get organize => 'Sắp xếp';

  @override
  String collectionOptions(String name) {
    return 'Tùy chọn cho bộ sưu tập $name';
  }

  @override
  String get favourited => 'Yêu thích';

  @override
  String get rename => 'Đổi tên';

  @override
  String get changeCover => 'Đổi bìa';

  @override
  String get favourite => 'Yêu thích';

  @override
  String get removeFavourite => 'Bỏ yêu thích';

  @override
  String get deleteAlbum => 'Xóa album';

  @override
  String addedToFavourites(String name) {
    return 'Đã thêm “$name” vào yêu thích';
  }

  @override
  String renamedTo(String name) {
    return 'Đã đổi tên thành “$name”';
  }

  @override
  String updatedCover(String name) {
    return 'Đã cập nhật bìa của “$name”';
  }

  @override
  String get newCollectionTitle => 'Bộ sưu tập mới';

  @override
  String get renameCollection => 'Đổi tên bộ sưu tập';

  @override
  String get saveName => 'Lưu tên';

  @override
  String get albumName => 'Tên album';

  @override
  String get albumNameHint => 'vd: Bưu thiếp mùa hè';

  @override
  String get coverPalette => 'Màu bìa';

  @override
  String get tintBlush => 'Sắc hồng';

  @override
  String get tintSage => 'Sắc xô thơm';

  @override
  String get tintButter => 'Sắc bơ';

  @override
  String get tintPaper => 'Sắc giấy';

  @override
  String get untitledAlbum => 'Album chưa đặt tên';

  @override
  String get changeCoverTitle => 'Đổi bìa';

  @override
  String get giveAlbumName => 'Đặt tên cho album';

  @override
  String get coverStyle => 'Kiểu bìa';

  @override
  String get useYourOwnPhoto => 'Dùng ảnh của bạn';

  @override
  String get addDescription => 'Thêm mô tả (tùy chọn)';

  @override
  String get descriptionHint => 'Ghi chú tùy chọn về album này';

  @override
  String get coverFromGallery => 'Chọn ảnh từ Thư viện';

  @override
  String get coverCycle => 'Đổi bìa có sẵn';

  @override
  String get coverPhotoUpdated => 'Đã cập nhật ảnh bìa';

  @override
  String get albumNotSaved => 'Không lưu được thay đổi. Hãy thử lại.';

  @override
  String get coverClassic => 'Cổ điển';

  @override
  String get coverTravel => 'Du lịch';

  @override
  String get coverMinimal => 'Tối giản';

  @override
  String get coverFloral => 'Hoa lá';

  @override
  String get coverArtistic => 'Nghệ thuật';

  @override
  String get coverVintage => 'Cổ điển';

  @override
  String get justNow => 'Vừa xong';

  @override
  String minutesAgo(int n) {
    return '$n phút trước';
  }

  @override
  String hoursAgo(int n) {
    return '$n giờ trước';
  }

  @override
  String daysAgo(int n) {
    return '$n ngày trước';
  }

  @override
  String weeksAgo(int n) {
    return '$n tuần trước';
  }

  @override
  String monthsAgo(int n) {
    return '$n tháng trước';
  }

  @override
  String yearsAgo(int n) {
    return '$n năm trước';
  }

  @override
  String albumDeleted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Đã xóa album · $n con tem chuyển vào Chưa xếp',
      zero: 'Đã xóa album',
    );
    return '$_temp0';
  }

  @override
  String get collectionMenu => 'Tùy chọn bộ sưu tập';

  @override
  String get editCollection => 'Sửa bộ sưu tập';

  @override
  String get renameCollectionTitle => 'Đổi tên bộ sưu tập';

  @override
  String get deleteCollection => 'Xóa bộ sưu tập';

  @override
  String get collectionCoverUpdated => 'Đã cập nhật bìa bộ sưu tập';

  @override
  String get albumDeletedKept => 'Đã xóa album · tem vẫn được giữ';

  @override
  String get stampsHeading => 'Tem';

  @override
  String get sortStamps => 'Sắp xếp tem';

  @override
  String get sortOldest => 'Cũ nhất';

  @override
  String get sortName => 'Tên';

  @override
  String get nothingCollected => 'Chưa sưu tập gì.';

  @override
  String get addStamp => 'Thêm tem';

  @override
  String stampOptions(String name) {
    return 'Tùy chọn cho $name';
  }

  @override
  String get edit => 'Sửa';

  @override
  String get moveToAnother => 'Chuyển sang bộ sưu tập khác';

  @override
  String get moveToCollectionMenu => 'Chuyển vào bộ sưu tập';

  @override
  String get moveToCollection => 'Chuyển vào bộ sưu tập';

  @override
  String get duplicate => 'Nhân đôi';

  @override
  String get removeFromCollection => 'Bỏ khỏi bộ sưu tập';

  @override
  String get deleteStamp => 'Xóa tem';

  @override
  String get delete => 'Xóa';

  @override
  String get deleteAlbumTitle => 'Xóa album?';

  @override
  String deleteAlbumBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n con tem trong album không bị xóa mà chuyển vào Chưa xếp.',
      zero: 'Album này không có con tem nào.',
    );
    return '$_temp0';
  }

  @override
  String get deleteStampTitle => 'Xóa con tem?';

  @override
  String get deleteStampBody =>
      'Con tem sẽ bị xóa vĩnh viễn khỏi thư viện của bạn.';

  @override
  String get removeStampBody =>
      'Con tem sẽ bị gỡ vĩnh viễn khỏi thư viện của bạn.';

  @override
  String duplicated(String name) {
    return 'Đã nhân đôi “$name”';
  }

  @override
  String removedFromAlbum(String name) {
    return 'Đã bỏ “$name” khỏi album · tem vẫn được giữ';
  }

  @override
  String deletedNamed(String name) {
    return 'Đã xóa “$name”';
  }

  @override
  String get stampDeleted => 'Đã xóa tem';

  @override
  String movedTo(String name) {
    return 'Đã chuyển vào $name';
  }

  @override
  String get renameStamp => 'Đổi tên tem';

  @override
  String get toggleFavourite => 'Bật tắt yêu thích';

  @override
  String get stampAddedToFavourites => 'Đã thêm vào yêu thích';

  @override
  String get moreOptionsMenu => 'Tùy chọn khác';

  @override
  String get openFullScreen => 'Mở tem toàn màn hình';

  @override
  String get closeFullScreen => 'Đóng toàn màn hình';

  @override
  String get zoomStamp => 'Phóng to tem';

  @override
  String get share => 'Chia sẻ';

  @override
  String get shareStamp => 'Chia sẻ tem';

  @override
  String get instagramStory => 'Tin Instagram';

  @override
  String get instagramPost => 'Bài đăng Instagram';

  @override
  String get moreApps => 'Ứng dụng khác';

  @override
  String get removeLabel => 'Bỏ nhãn POSTMARK';

  @override
  String get savedToGallery => 'Đã lưu vào thư viện ảnh';

  @override
  String get imageUnavailable => 'Không có tệp ảnh';

  @override
  String get settingsTitle => 'Cài đặt';

  @override
  String get appearance => 'Giao diện';

  @override
  String get accentColour => 'Màu nhấn';

  @override
  String get accentCoral => 'San hô ấm';

  @override
  String get accentLavender => 'Oải hương';

  @override
  String get accentSage => 'Xô thơm';

  @override
  String get accentButter => 'Bơ';

  @override
  String get accentRose => 'Hồng';

  @override
  String get accentTeal => 'Xanh mòng két';

  @override
  String themeApplied(String name) {
    return 'Đã áp dụng màu $name';
  }

  @override
  String get editorAppearance => 'Giao diện chỉnh sửa';

  @override
  String get editorAppearanceNote => 'Chỉ áp dụng cho trình chỉnh sửa tem';

  @override
  String get lightMode => 'Sáng';

  @override
  String get darkMode => 'Tối';

  @override
  String get editorSetLight => 'Trình chỉnh sửa đã chuyển sang sáng';

  @override
  String get editorSetDark => 'Trình chỉnh sửa đã chuyển sang tối';

  @override
  String get storageAndBackup => 'Lưu trữ & Sao lưu';

  @override
  String get backupAndRestore => 'Sao lưu & Khôi phục';

  @override
  String get googleDrive => 'Google Drive';

  @override
  String get localStorage => 'Bộ nhớ thiết bị';

  @override
  String get calculating => 'Đang tính...';

  @override
  String storageUsed(String size) {
    return 'Đã dùng $size';
  }

  @override
  String get storageRefreshed => 'Đã làm mới dung lượng';

  @override
  String get preferences => 'Tùy chọn';

  @override
  String get hapticFeedback => 'Phản hồi rung';

  @override
  String get hapticsOn => 'Đã bật phản hồi rung';

  @override
  String get hapticsOff => 'Đã tắt phản hồi rung';

  @override
  String get exportFormat => 'Định dạng xuất mặc định';

  @override
  String exportFormatSet(String format) {
    return 'Xuất mặc định: $format';
  }

  @override
  String get autoSaveDrafts => 'Tự động lưu nháp';

  @override
  String get autoSaveOn => 'Đã bật tự động lưu nháp';

  @override
  String get autoSaveOff => 'Đã tắt tự động lưu nháp';

  @override
  String get appLanguage => 'Ngôn ngữ ứng dụng';

  @override
  String languageSet(String name) {
    return 'Ngôn ngữ: $name';
  }

  @override
  String get postmarkPremium => 'POSTMARK Premium';

  @override
  String get managePremium => 'Quản lý Premium';

  @override
  String get aboutAndSupport => 'Giới thiệu & Hỗ trợ';

  @override
  String get privacyPolicy => 'Chính sách quyền riêng tư';

  @override
  String get termsOfService => 'Điều khoản dịch vụ';

  @override
  String get contactSupport => 'Liên hệ hỗ trợ';

  @override
  String get ratePostmark => 'Đánh giá POSTMARK';

  @override
  String get appVersionLabel => 'Phiên bản ứng dụng';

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
  String get notConnected => 'Chưa kết nối';

  @override
  String get driveConnected => 'Đã kết nối';

  @override
  String get connectDrive => 'Kết nối Drive';

  @override
  String get disconnect => 'Ngắt kết nối';

  @override
  String get driveNowConnected => 'Đã kết nối Google Drive';

  @override
  String get driveNowDisconnected => 'Đã ngắt kết nối Google Drive';

  @override
  String get driveNotSetUp =>
      'Sao lưu Google Drive chưa có trong phiên bản này.';

  @override
  String get driveOffline =>
      'Không có internet. Hãy thử lại khi bạn trực tuyến.';

  @override
  String get driveFull => 'Google Drive của bạn đã đầy.';

  @override
  String get driveAccessLost =>
      'Google Drive cần quyền của bạn. Hãy kết nối lại.';

  @override
  String get driveUnknown => 'Có lỗi với Google Drive. Hãy thử lại sau.';

  @override
  String get appDataBackup => 'Sao lưu dữ liệu ứng dụng';

  @override
  String get lastBackup => 'Lần cuối';

  @override
  String get never => 'Chưa bao giờ';

  @override
  String get backupSize => 'Kích thước';

  @override
  String get backupStatus => 'Trạng thái';

  @override
  String get notBackedUp => 'Chưa sao lưu';

  @override
  String get backupSuccess => 'Thành công';

  @override
  String get backUpNow => 'Sao lưu ngay';

  @override
  String get backingUp => 'Đang sao lưu...';

  @override
  String backingUpPercent(String percent) {
    return 'Đang sao lưu... $percent';
  }

  @override
  String get backupFailed => 'Thất bại';

  @override
  String get backupSaved => 'Đã lưu bản sao lưu lên Google Drive';

  @override
  String backupSavedWithout(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Đã sao lưu, trừ $n con tem bị thiếu ảnh',
    );
    return '$_temp0';
  }

  @override
  String get connectDriveFirst => 'Hãy kết nối Google Drive trước để sao lưu';

  @override
  String get automaticBackup => 'Sao lưu tự động';

  @override
  String get automaticBackupOn => 'Đã bật sao lưu tự động';

  @override
  String get automaticBackupOff => 'Đã tắt sao lưu tự động';

  @override
  String get frequency => 'Tần suất';

  @override
  String get daily => 'Hằng ngày';

  @override
  String get weekly => 'Hằng tuần';

  @override
  String frequencySet(String name) {
    return 'Tần suất sao lưu: $name';
  }

  @override
  String get previousBackups => 'Bản sao lưu trước';

  @override
  String backupCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n bản sao lưu',
    );
    return '$_temp0';
  }

  @override
  String get noBackupsYet => 'Chưa có bản sao lưu nào.';

  @override
  String get backupActions => 'Thao tác sao lưu';

  @override
  String get backupOptions => 'Tùy chọn sao lưu';

  @override
  String get backupDeleted => 'Đã xóa bản sao lưu';

  @override
  String get restoreBackup => 'Khôi phục bản sao lưu';

  @override
  String get restoreBackupBody =>
      'Khôi phục bản sao lưu này? Bộ sưu tập hiện tại sẽ bị thay thế.';

  @override
  String get restoringBackup => 'Đang khôi phục tem & bộ sưu tập...';

  @override
  String get phoneFull => 'Điện thoại này không đủ dung lượng trống.';

  @override
  String get backupTooNew =>
      'Hãy cập nhật POSTMARK để khôi phục bản sao lưu này';

  @override
  String get backupDamaged =>
      'Bản sao lưu này bị hỏng và không thể khôi phục. Bộ sưu tập của bạn không thay đổi.';

  @override
  String get backupBusy => 'Vui lòng chờ sao lưu xong.';

  @override
  String get backupRestored => 'Đã khôi phục bộ sưu tập';

  @override
  String get closePremium => 'Đóng Premium';

  @override
  String get premiumHeadline => 'Để mỗi kỷ niệm\nthật phi thường.';

  @override
  String get premiumSubtitle =>
      'Mở khóa thiết kế độc quyền và tự do sáng tạo hơn.';

  @override
  String get benefitTemplates => 'Mẫu độc quyền';

  @override
  String get benefitTemplatesNote => 'Toàn bộ thư viện Premium.';

  @override
  String get benefitDesigns => 'Thiết kế nâng cao';

  @override
  String get benefitDesignsNote => 'Khung & kết cấu đặc biệt.';

  @override
  String get benefitFreedom => 'Tự do sáng tạo';

  @override
  String get benefitFreedomNote => 'Kích thước & kiểu chữ riêng.';

  @override
  String get benefitExport => 'Xuất độ phân giải cao';

  @override
  String get benefitExportNote => 'Ảnh tem lớn hơn, nét hơn.';

  @override
  String get bestValue => 'Đáng giá nhất';

  @override
  String get yearlyAccess => 'Gia hạn mỗi năm';

  @override
  String get monthlyAccess => 'Gia hạn mỗi tháng';

  @override
  String get weeklyAccess => 'Gia hạn mỗi tuần';

  @override
  String get yearlyBilling =>
      'Thanh toán định kỳ hằng năm qua Google Play. Hủy bất cứ lúc nào.';

  @override
  String get monthlyBilling =>
      'Thanh toán định kỳ hằng tháng qua Google Play. Hủy bất cứ lúc nào.';

  @override
  String get weeklyBilling =>
      'Thanh toán định kỳ hằng tuần qua Google Play. Hủy bất cứ lúc nào.';

  @override
  String openingBilling(String plan) {
    return 'Đang mở thanh toán Google Play ($plan)';
  }

  @override
  String get checkingPurchases => 'Đang kiểm tra giao dịch Google Play...';

  @override
  String get restorePurchases => 'Khôi phục giao dịch mua';

  @override
  String get currentPlan => 'Gói hiện tại';

  @override
  String get premiumWelcome => 'Chào mừng đến với POSTMARK Premium';

  @override
  String get premiumRestored => 'Premium của bạn đang hoạt động';

  @override
  String planChanged(String plan) {
    return 'Gói của bạn giờ là $plan';
  }

  @override
  String get alreadyYourPlan => 'Đây đã là gói của bạn';

  @override
  String get haveCode => 'Bạn có mã?';

  @override
  String get reviewCode => 'Mã';

  @override
  String get wrongCode => 'Mã này không đúng. Hãy kiểm tra và thử lại.';

  @override
  String get reviewAccessOn => 'Premium đang bật (quyền truy cập đánh giá)';

  @override
  String get turnOff => 'Tắt';

  @override
  String get reviewAccessOff => 'Đã tắt quyền truy cập đánh giá';

  @override
  String get noPurchasesFound => 'Không tìm thấy giao dịch mua';

  @override
  String get purchasePending =>
      'Thanh toán của bạn đang chờ. Premium sẽ mở khi nhận được.';

  @override
  String get purchaseFailed => 'Giao dịch chưa hoàn tất. Bạn có thể thử lại.';

  @override
  String get storeUnavailable =>
      'Google Play hiện không dùng được. Vui lòng thử lại sau.';

  @override
  String get terms => 'Điều khoản';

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
    return '$name (Bản sao)';
  }

  @override
  String get newAlbumTag => 'MỚI';

  @override
  String get albumTagFallback => 'ALBUM';

  @override
  String sliderValue(String label, String value) {
    return '$label $value';
  }

  @override
  String get albumRecent => 'Gần đây';

  @override
  String get albumCamera => 'Máy ảnh';

  @override
  String get albumFavourites => 'Yêu thích';

  @override
  String get albumDownloads => 'Tải xuống';

  @override
  String get photoNotOpened => 'Không mở được ảnh này. Hãy thử ảnh khác.';

  @override
  String get noRoomForPhoto =>
      'Không còn chỗ cho ảnh này. Hãy giải phóng dung lượng rồi thử lại.';

  @override
  String get continueDraft => 'Tiếp tục bản nháp?';

  @override
  String get draftOrNew =>
      'Bạn có một con tem chưa xong. Bắt đầu tem mới sẽ xóa nó.';

  @override
  String get draftOrEdit =>
      'Bạn có một con tem chưa xong. Sửa con tem này sẽ xóa nó.';

  @override
  String get draftOrStartOver =>
      'Con tem này có thay đổi chưa lưu. Làm lại từ đầu sẽ xóa chúng.';

  @override
  String get startNew => 'Bắt đầu mới';

  @override
  String get editThisOne => 'Sửa tem này';

  @override
  String get startOver => 'Làm lại từ đầu';

  @override
  String get draftNotSaved =>
      'Không lưu được bản nháp. Hãy giải phóng dung lượng rồi thử lại.';

  @override
  String get effectVivid => 'Rực rỡ';

  @override
  String get effectCinema => 'Điện ảnh';

  @override
  String get effectCoolMist => 'Sương mát';

  @override
  String get effectRose => 'Hồng';

  @override
  String get effectSepia => 'Nâu cổ';

  @override
  String get effectDusk => 'Hoàng hôn';

  @override
  String get saveChangesTitle => 'Lưu thay đổi của bạn?';

  @override
  String get saveChangesBody => 'Chúng chưa được lưu vào bản nháp.';

  @override
  String get discard => 'Bỏ';

  @override
  String get madeWithPostmark => 'Tạo bằng POSTMARK';

  @override
  String get preparingImage => 'Đang chuẩn bị con tem của bạn…';

  @override
  String get galleryRefused =>
      'Để lưu tem, hãy cho phép POSTMARK thêm ảnh trong cài đặt điện thoại.';

  @override
  String get noRoomForStamp =>
      'Không còn chỗ cho con tem này. Hãy giải phóng dung lượng rồi thử lại.';

  @override
  String get imageNotMade => 'Không tạo được ảnh này. Hãy thử lại.';

  @override
  String get bookView => 'Xem dạng sách';

  @override
  String get previousPage => 'Trang trước';

  @override
  String get nextPage => 'Trang sau';

  @override
  String openingOf(String n, String total) {
    return '$n / $total';
  }

  @override
  String openingLabel(String n, String total) {
    return 'Trang $n / $total';
  }

  @override
  String bookPage(String n) {
    return 'Trang $n';
  }

  @override
  String get titlePage => 'Trang tiêu đề';

  @override
  String bookImprint(String stamps, String years) {
    return '$stamps · $years';
  }

  @override
  String yearRange(String from, String to) {
    return '$from–$to';
  }

  @override
  String get styleArtistic => 'Nghệ thuật';

  @override
  String get styleMemories => 'Kỷ niệm';

  @override
  String get styleCute => 'Dễ thương';

  @override
  String get styleSpecialMoments => 'Khoảnh khắc đặc biệt';

  @override
  String get styleNature => 'Thiên nhiên';

  @override
  String get styleDecorative => 'Trang trí';

  @override
  String get styleModern => 'Hiện đại';

  @override
  String get styleWarm => 'Ấm áp';

  @override
  String get styleEditorial => 'Tạp chí';

  @override
  String get styleClean => 'Gọn gàng';

  @override
  String get shapeRectangular => 'Chữ nhật';

  @override
  String get orientationVertical => 'Chiều dọc';

  @override
  String get orientationHorizontal => 'Chiều ngang';

  @override
  String get layoutFramed => 'Có khung';

  @override
  String get layoutFullFrame => 'Toàn khung';

  @override
  String get layoutDoubleFrame => 'Khung đôi';

  @override
  String get borderPerforated => 'Răng cưa';

  @override
  String get featureBorder => 'Viền răng cưa';

  @override
  String get featurePostmark => 'Họa tiết dấu bưu điện';

  @override
  String get featureDate => 'Ngày tùy chỉnh';

  @override
  String get featureText => 'Chữ sửa được';

  @override
  String get featurePhoto => 'Thay ảnh được';

  @override
  String get featureSerif => 'Chú thích có chân';

  @override
  String get featureTravelType => 'Kiểu chữ du lịch';

  @override
  String get featureAtelierType => 'Kiểu chữ xưởng vẽ';

  @override
  String get sortPopular => 'Phổ biến';

  @override
  String get sortRecentlyAdded => 'Mới thêm';

  @override
  String templateCollection(String category) {
    return 'Bộ sưu tập $category';
  }

  @override
  String get aboutSundayMemories =>
      'Buổi sáng cuối tuần ấm áp, bàn cà phê đầy nắng và khung hình tĩnh lặng vượt thời gian.';

  @override
  String get aboutSomewhereBeautiful =>
      'Dành cho những nơi chốn, chuyến đi và khoảnh khắc bạn không bao giờ muốn quên.';

  @override
  String get aboutLittleBlooms =>
      'Cành tươi và ánh sáng dịu, ép nhẹ lên trang giấy.';

  @override
  String get aboutModernMoments =>
      'Đường nét gọn và khoảng trống cho những cảnh thường ngày bạn yêu.';

  @override
  String get aboutDearSummer =>
      'Ngày dài, mái tóc mặn mùi biển và những người bạn khiến ngày hóa vàng.';

  @override
  String get aboutGoldenHour =>
      'Ánh chiều dịu trong đường viền mảnh và tỷ lệ của phòng tranh.';

  @override
  String get aboutPressedLinen =>
      'Sắc xanh yên ả trên vải lanh mềm, cho những ngày chậm và giản dị.';

  @override
  String get aboutEveningToast =>
      'Bàn tiệc ánh nến và những chiếc ly nâng cao, giữ lại cho nhiều năm sau.';

  @override
  String get aboutWildflowerPost =>
      'Một cuộc dạo bước qua cỏ cao, gửi về nhà cùng yêu thương.';

  @override
  String get aboutSomewhereNew =>
      'Không khí núi trong lành, con đường rộng mở và dấu bưu điện sắc nét cho chuyến đi tới.';

  @override
  String get aboutVintageAir =>
      'Sắc màu phai nắng từ thời hoàng kim của thư máy bay.';

  @override
  String get aboutCoastalPost =>
      'Bậc thang rực nắng, nước xanh và tấm bưu thiếp từ bờ biển.';

  @override
  String get aboutBotanical =>
      'Trang hoa ép cho khu vườn, phiên chợ và những bó hoa.';

  @override
  String get aboutCleanFrame =>
      'Chỉ có ảnh của bạn, một đường mảnh và thật nhiều khoảng thở.';

  @override
  String get aboutAtelier =>
      'Tông màu phòng tranh và giấy ấm cho những bức ảnh ấn tượng nhất.';

  @override
  String get aboutKeepsake =>
      'Dành cho những buổi tối mà sang năm bạn vẫn còn nhắc.';

  @override
  String get linkUnavailable => 'Chưa có trong phiên bản này.';

  @override
  String get linkNotOpened => 'Không mở được trang này. Hãy thử lại.';

  @override
  String supportAddress(String address) {
    return 'Viết cho chúng tôi tại $address';
  }
}
