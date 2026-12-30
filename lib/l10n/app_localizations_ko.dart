// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => 'Postmark';

  @override
  String get brandName => 'POSTMARK';

  @override
  String get cancel => '취소';

  @override
  String get save => '저장';

  @override
  String get close => '닫기';

  @override
  String get back => '뒤로';

  @override
  String get premium => '프리미엄';

  @override
  String get navHome => '홈';

  @override
  String get navExplore => '둘러보기';

  @override
  String get navCreate => '만들기';

  @override
  String get navCollection => '컬렉션';

  @override
  String get navSettings => '설정';

  @override
  String get createNewStamp => '새 우표 만들기';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get skip => '건너뛰기';

  @override
  String get continueLabel => '계속';

  @override
  String get getStarted => '시작하기';

  @override
  String get tagline => '순간을 기억으로 남기세요.';

  @override
  String get preparingMemories => '추억을 준비하고 있어요';

  @override
  String onboardingStep(int step, int total) {
    return '$total페이지 중 $step페이지';
  }

  @override
  String get onboarding1Title => '당신의 사진이\n우표가 됩니다.';

  @override
  String get onboarding1Body =>
      '좋아하는 순간을 작고 아름다운 기념품으로 바꿔 보세요. 나다운 스타일로 나만의 우표를 만들 수 있어요.';

  @override
  String get onboarding2Title => '작은 순간들을\n아름답게 모으세요.';

  @override
  String get onboarding2Body =>
      '나만의 앨범을 만들고, 좋아하는 우표를 정리하고, 간직하고 싶은 추억을 모아 보세요.';

  @override
  String get onboarding3Title => '당신의 추억은\n언제나 당신의 것.';

  @override
  String get onboarding3Body =>
      '우표는 기기에 저장됩니다. Google Drive에 백업하고 필요할 때 언제든 복원하세요.';

  @override
  String get travelCollection => '여행 컬렉션';

  @override
  String get momentsAndPlaces => '순간과 장소';

  @override
  String memoriesCount(String n) {
    return '추억 $n개';
  }

  @override
  String get travels => '여행 기록';

  @override
  String get family => '가족';

  @override
  String get moments => '순간';

  @override
  String get privateAlbum => '비공개 앨범';

  @override
  String get onDevice => '기기 내';

  @override
  String get backup => '백업';

  @override
  String get restore => '복원';

  @override
  String get storedOnDevice => '기기에 저장되고, 원할 때 백업됩니다.';

  @override
  String get yourMemoryStudio => '나의 추억 스튜디오';

  @override
  String get homeTitle => '기억에 남을 것을 만드세요.';

  @override
  String get homeSubtitle => '좋아하는 사진을 모으고 싶은 우표로 바꿔 보세요.';

  @override
  String get nextMemoryAwaits => '다음 추억이 기다리고 있어요.';

  @override
  String get createStamp => '우표 만들기';

  @override
  String get exploreTemplates => '템플릿 둘러보기';

  @override
  String get findYourStyle => '나만의 스타일 찾기';

  @override
  String get seeAll => '모두 보기';

  @override
  String get viewAll => '전체 보기';

  @override
  String get yourCollection => '나의 컬렉션';

  @override
  String get memoriesWillLiveHere => '추억이 여기에 모입니다.';

  @override
  String get createCollection => '컬렉션 만들기';

  @override
  String get styleVintage => '빈티지';

  @override
  String get styleTravel => '여행';

  @override
  String get styleFloral => '꽃';

  @override
  String get styleMinimal => '미니멀';

  @override
  String albumCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '앨범 $n개',
    );
    return '$_temp0';
  }

  @override
  String stampCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '우표 $n장',
    );
    return '$_temp0';
  }

  @override
  String unsortedStampCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '정리 안 된 우표 $n장',
    );
    return '$_temp0';
  }

  @override
  String albumsAndStamps(String albums, String stamps) {
    return '$albums · $stamps';
  }

  @override
  String get stampLibrary => '우표 라이브러리';

  @override
  String get exploreTitle => '나만의 스타일을 찾으세요.';

  @override
  String get exploreSubtitle => '작은 추억 하나하나를 위한 아름다운 디자인.';

  @override
  String get searchTemplatesHint => '스타일, 테마 검색...';

  @override
  String get searchTemplatesLabel => '우표 스타일과 테마 검색';

  @override
  String get clearSearch => '검색 지우기';

  @override
  String get filterAll => '전체';

  @override
  String get free => '무료';

  @override
  String get filter => '필터';

  @override
  String get editorsPick => '에디터 추천';

  @override
  String get editorsPickTitle => '세상 곳곳의 작은 조각';

  @override
  String get editorsPickBody => '여행에서 영감을 받은 아름다운 컬렉션.';

  @override
  String get exploreCollection => '컬렉션 둘러보기';

  @override
  String get exploreDesigns => '디자인 둘러보기';

  @override
  String get noStampsFound => '우표를 찾지 못했어요.';

  @override
  String get noStampsFoundBody => '다른 검색어나 다른 스타일을 찾아보세요.';

  @override
  String get freshlyAdded => '새로 추가됨';

  @override
  String get freshlyAddedBody => '다음 추억을 위한 새 디자인.';

  @override
  String get newLabel => '신규';

  @override
  String get filterAndSort => '필터 및 정렬';

  @override
  String get format => '형식';

  @override
  String get style => '스타일';

  @override
  String get sortBy => '정렬 기준';

  @override
  String get clearAll => '모두 지우기';

  @override
  String get apply => '적용';

  @override
  String get template => '템플릿';

  @override
  String get addToFavourites => '즐겨찾기에 추가';

  @override
  String get removeFromFavourites => '즐겨찾기에서 제거';

  @override
  String get savedToFavourites => '즐겨찾기에 저장했어요';

  @override
  String get removedFromFavourites => '즐겨찾기에서 제거했어요';

  @override
  String get shareTemplatePreview => '템플릿 미리보기 공유';

  @override
  String get designPreview => '디자인 미리보기';

  @override
  String get original => '원본';

  @override
  String get alternate => '다른 버전';

  @override
  String get photoWillReplace => '예시 이미지는 내 사진으로 바뀝니다.';

  @override
  String get specifications => '사양';

  @override
  String get specOrientation => '방향';

  @override
  String get specShape => '모양';

  @override
  String get specPhotoLayout => '사진 배치';

  @override
  String get specDesignStyle => '디자인 스타일';

  @override
  String get specBorder => '테두리';

  @override
  String get whatsIncluded => '포함된 항목';

  @override
  String get youMightAlsoLike => '이런 것도 좋아하실 거예요';

  @override
  String get unlockPremium => '프리미엄 잠금 해제';

  @override
  String get useThisTemplate => '이 템플릿 사용';

  @override
  String get exploreFreeTemplates => '무료 템플릿 보기';

  @override
  String get postmarkStudio => 'Postmark Studio';

  @override
  String get unlockAllDesigns => '모든 우표 디자인 잠금 해제';

  @override
  String get unlockAllDesignsBody =>
      '모든 템플릿과 특별한 테두리, 엄선한 여행 에디션을 제한 없이 이용하세요.';

  @override
  String get unlockAndUse => '잠금 해제하고 템플릿 사용';

  @override
  String get planYearly => '연간';

  @override
  String get planMonthly => '월간';

  @override
  String get planWeekly => '주간';

  @override
  String pricePerYear(String price) {
    return '$price / 년';
  }

  @override
  String pricePerMonth(String price) {
    return '$price / 월';
  }

  @override
  String pricePerWeek(String price) {
    return '$price / 주';
  }

  @override
  String designCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '디자인 $n개',
    );
    return '$_temp0';
  }

  @override
  String get newStamp => '새 우표';

  @override
  String get chooseYourPhoto => '사진을 고르세요.';

  @override
  String get chooseYourPhotoBody => '우표로 만들고 싶은 순간을 고르세요.';

  @override
  String get yourSelectedTemplate => '선택한 템플릿';

  @override
  String get change => '변경';

  @override
  String get chooseFromGallery => '갤러리에서 선택';

  @override
  String get selectFromPhotos => '내 사진에서 고르기';

  @override
  String get takeAPhoto => '사진 찍기';

  @override
  String get captureNewMoment => '새로운 순간 담기';

  @override
  String get recentPhotos => '최근 사진';

  @override
  String get recent => '최근';

  @override
  String get albums => '앨범';

  @override
  String get photos => '사진 목록';

  @override
  String get screenshots => '스크린샷';

  @override
  String get noPhotosYet => '아직 사진이 없어요.';

  @override
  String get noPhotosYetBody => '기기에서 사진을 고르거나 새로운 순간을 담아 보세요.';

  @override
  String get selectedPhoto => '선택한 사진';

  @override
  String get removeSelectedPhoto => '선택한 사진 제거';

  @override
  String get photoStaysOnDevice => '사진은 내 기기에만 남습니다.';

  @override
  String get photoAlbums => '사진 앨범';

  @override
  String get chooseMorePhotos => '사진 더 고르기';

  @override
  String photoSize(String width, String height, String format) {
    return '$width × $height · $format';
  }

  @override
  String photoCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '사진 $n장',
    );
    return '$_temp0';
  }

  @override
  String photoTile(int n) {
    return '사진 $n';
  }

  @override
  String get closeCamera => '카메라 닫기';

  @override
  String get flash => '플래시';

  @override
  String get auto => '자동';

  @override
  String get on => '켜짐';

  @override
  String get off => '꺼짐';

  @override
  String get toggleGrid => '격자 표시 전환';

  @override
  String get moreCameraOptions => '카메라 옵션 더보기';

  @override
  String get timer => '타이머';

  @override
  String get grid => '격자';

  @override
  String get aspectRatio => '화면 비율';

  @override
  String get cameraSettings => '카메라 설정';

  @override
  String get cameraAccessNeeded => '카메라 권한이 필요해요';

  @override
  String get cameraAccessNeededBody => '우표에 쓸 사진을 찍으려면 카메라를 허용하세요.';

  @override
  String get tryAgain => '다시 시도';

  @override
  String get useGallery => '갤러리 사용';

  @override
  String get openPhotoSelection => '사진 선택 열기';

  @override
  String get capturePhoto => '촬영하기';

  @override
  String get switchCamera => '전면/후면 카메라 전환';

  @override
  String get photoMode => '사진';

  @override
  String get portraitMode => '인물';

  @override
  String get cameraFailed => '사진을 찍지 못했어요. 다시 시도하세요.';

  @override
  String labelValue(String label, String value) {
    return '$label: $value';
  }

  @override
  String get retake => '다시 찍기';

  @override
  String get editPhoto => '사진 편집';

  @override
  String get replace => '바꾸기';

  @override
  String get replacePhoto => '사진 바꾸기';

  @override
  String get takeNewPhoto => '새 사진 찍기';

  @override
  String get stampShape => '우표 모양';

  @override
  String get stampSize => '우표 크기';

  @override
  String get shapePortrait => '세로형';

  @override
  String get shapeLandscape => '가로형';

  @override
  String get shapeSquare => '정사각형';

  @override
  String get shapeCircle => '원형';

  @override
  String get sizeSmall => '소';

  @override
  String get sizeMedium => '중';

  @override
  String get sizeLarge => '대';

  @override
  String sizeInMm(String width, String height) {
    return '$width×$height mm';
  }

  @override
  String get chooseAStyle => '스타일 고르기';

  @override
  String get seeAllTitle => '모두 보기';

  @override
  String get continueToEditor => '편집기로 계속';

  @override
  String get reset => '초기화';

  @override
  String get crop => '자르기';

  @override
  String get rotate => '회전';

  @override
  String get flip => '뒤집기';

  @override
  String get brightness => '밝기';

  @override
  String get contrast => '대비';

  @override
  String get saturation => '채도';

  @override
  String timerSeconds(int n) {
    return '$n초';
  }

  @override
  String get stampSetup => '우표 설정';

  @override
  String get makeItYours => '나만의 우표로';

  @override
  String get shapeYourStamp => '우표의 모양을 정하세요.';

  @override
  String get shapeYourStampBody => '추억에 개성을 더해 줄 형식을 고르세요.';

  @override
  String get livePreview => '실시간 미리보기';

  @override
  String get chooseYourShape => '모양 고르기';

  @override
  String get selectYourSize => '크기 고르기';

  @override
  String get customSize => '사용자 지정 크기';

  @override
  String get sizeSmallHint => '아담함';

  @override
  String get sizeMediumHint => '추천';

  @override
  String get sizeLargeHint => '더 세밀함';

  @override
  String get photoFraming => '사진 구도';

  @override
  String get adjustPhoto => '사진 조정';

  @override
  String get adjustPhotoHint => '사진을 끌거나 두 손가락으로 위치를 맞추세요';

  @override
  String get done => '완료';

  @override
  String get fillFrame => '틀 채우기';

  @override
  String get fillFrameHint => '가장자리까지';

  @override
  String get fitPhoto => '사진 맞추기';

  @override
  String get fitPhotoHint => '전체 이미지';

  @override
  String get detailShape => '모양';

  @override
  String get detailSize => '크기';

  @override
  String get detailRatio => '비율';

  @override
  String get detailExport => '내보내기';

  @override
  String get printAndWeb => '인쇄 및 웹';

  @override
  String get templateDefaultsRestored => '템플릿 기본값으로 되돌렸어요';

  @override
  String get premiumCustomDimensions => '프리미엄 사용자 지정 크기';

  @override
  String get customStampSize => '우표 크기 직접 지정';

  @override
  String get lockRatio => '비율 고정';

  @override
  String get width => '너비';

  @override
  String get height => '높이';

  @override
  String recommendedRange(String min, String max, String unit) {
    return '권장 범위: $min – $max $unit.';
  }

  @override
  String widthOutOfRange(String min, String max, String unit) {
    return '너비는 $min – $max $unit여야 합니다.';
  }

  @override
  String heightOutOfRange(String min, String max, String unit) {
    return '높이는 $min – $max $unit여야 합니다.';
  }

  @override
  String get applySize => '크기 적용';

  @override
  String get customSizeApplied => '지정한 크기를 적용했어요';

  @override
  String get editor => '편집기';

  @override
  String get closeEditor => '편집기 닫기';

  @override
  String get undo => '마지막 편집 실행 취소';

  @override
  String get redo => '편집 다시 실행';

  @override
  String get lightWorkspace => '밝은 작업 공간';

  @override
  String get darkWorkspace => '어두운 작업 공간';

  @override
  String get moreEditorOptions => '편집기 옵션 더보기';

  @override
  String get zoomIn => '확대';

  @override
  String get zoomOut => '축소';

  @override
  String get fit => '맞춤';

  @override
  String get layers => '레이어';

  @override
  String get showGuides => '안내선 표시';

  @override
  String get hideGuides => '안내선 숨기기';

  @override
  String get resetDesign => '디자인 초기화';

  @override
  String get saveDraft => '초안 저장';

  @override
  String get saveDraftMenu => '초안 저장';

  @override
  String get draftSaved => '초안을 기기에 저장했어요';

  @override
  String get selectPhotoLayer => '사진 레이어 선택';

  @override
  String get selectCaptionLayer => '문구 내용 편집';

  @override
  String get editCaption => '문구 편집';

  @override
  String get toolPhoto => '사진';

  @override
  String get toolFrame => '프레임';

  @override
  String get toolBorder => '테두리';

  @override
  String get toolBackground => '배경';

  @override
  String get toolText => '텍스트';

  @override
  String get toolElements => '요소';

  @override
  String get toolEffects => '효과';

  @override
  String get toolLayout => '레이아웃';

  @override
  String get photoAdjustments => '사진 보정';

  @override
  String get restoreOriginal => '원본 복원';

  @override
  String get photoRestored => '사진을 복원했어요';

  @override
  String get flipHorizontal => '좌우 뒤집기';

  @override
  String get flipVertical => '상하 뒤집기';

  @override
  String get warmth => '따뜻함';

  @override
  String get stampFrame => '우표 프레임';

  @override
  String get frameClassic => '클래식';

  @override
  String get frameMinimal => '미니멀';

  @override
  String get frameDouble => '이중';

  @override
  String get frameOrnate => '장식';

  @override
  String get perforatedBorder => '천공 테두리';

  @override
  String get edgeStyle => '가장자리 스타일';

  @override
  String get edgeClassic => '클래식 천공';

  @override
  String get edgeFine => '미세 천공';

  @override
  String get edgeScalloped => '물결';

  @override
  String get edgeStraight => '직선';

  @override
  String get stampPaperColour => '우표 종이 색';

  @override
  String get artworkOnly => '디자인만';

  @override
  String get paperWhite => '흰 종이';

  @override
  String get paperIvory => '따뜻한 아이보리 종이';

  @override
  String get paperBlush => '연분홍 종이';

  @override
  String get paperPeach => '따뜻한 복숭아색 종이';

  @override
  String get paperSage => '은은한 세이지 종이';

  @override
  String get paperButter => '버터색 종이';

  @override
  String get typographyCaptions => '글꼴 및 문구';

  @override
  String get cycleCaption => '문구 바꾸기';

  @override
  String get fontSerif => 'Instrument Serif';

  @override
  String get fontSans => 'Manrope';

  @override
  String get fontItalic => '에디토리얼 이탤릭';

  @override
  String get postalDetails => '우편 장식 및 스티커';

  @override
  String get tapToToggle => '탭하여 전환';

  @override
  String get postmarkSeal => '소인';

  @override
  String get destinationBadge => '목적지 배지';

  @override
  String get botanicalPack => '식물 팩';

  @override
  String get photoEffects => '사진 효과';

  @override
  String get photoOnly => '사진만';

  @override
  String get effectNatural => '자연스럽게';

  @override
  String get effectWarm => '따뜻한 필름';

  @override
  String get effectVintage => '은은한 빈티지';

  @override
  String get effectMatte => '매트';

  @override
  String get effectBw => '흑백';

  @override
  String get compositionLayout => '구성 레이아웃';

  @override
  String get preservesPhoto => '사진은 그대로';

  @override
  String get layoutClassic => '클래식 우표';

  @override
  String get layoutFull => '꽉 찬 사진';

  @override
  String get layoutEditorial => '에디토리얼';

  @override
  String get stampLayers => '우표 레이어';

  @override
  String get layerPostmark => '소인 장식';

  @override
  String get layerTitle => '제목과 날짜';

  @override
  String get layerFrame => '안쪽 프레임';

  @override
  String get layerPhoto => '메인 사진';

  @override
  String get layerPaper => '종이 배경';

  @override
  String showLayer(String name) {
    return '$name 표시';
  }

  @override
  String hideLayer(String name) {
    return '$name 숨기기';
  }

  @override
  String styleCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '스타일 $n개',
    );
    return '$_temp0';
  }

  @override
  String get saveStamp => '우표 저장';

  @override
  String get saving => '저장 중...';

  @override
  String get stampName => '우표 이름';

  @override
  String get stampNameHint => '우표에 이름을 지어 주세요';

  @override
  String get clearStampName => '우표 이름 지우기';

  @override
  String get date => '날짜';

  @override
  String get location => '장소';

  @override
  String get addLocation => '장소 추가';

  @override
  String get saveToCollection => '컬렉션에 저장';

  @override
  String get newCollection => '새 컬렉션';

  @override
  String get collectionName => '컬렉션 이름';

  @override
  String get collectionNameHint => '예: 2026년 여름';

  @override
  String get createCollectionButton => '컬렉션 만들기';

  @override
  String get untitledStamp => '제목 없는 우표';

  @override
  String createdNamed(String name) {
    return '‘$name’을(를) 만들었어요';
  }

  @override
  String savedTo(String name) {
    return '$name에 저장했어요';
  }

  @override
  String get stampSavedLocally => '우표를 기기에 저장했어요';

  @override
  String get stampNotSaved => '우표를 저장하지 못했어요. 다시 시도하세요.';

  @override
  String get collectionNotCreated => '컬렉션을 만들지 못했어요. 다시 시도하세요.';

  @override
  String get myCollections => '내 컬렉션';

  @override
  String get createNewCollection => '새 컬렉션 만들기';

  @override
  String get searchCollections => '컬렉션 검색';

  @override
  String get gridView => '격자로 보기';

  @override
  String get listView => '목록으로 보기';

  @override
  String get sortCollections => '컬렉션 정렬';

  @override
  String get sortRecent => '최근';

  @override
  String get sortRecentLong => '최근 업데이트순';

  @override
  String get sortNewest => '최신순';

  @override
  String get sortAlphabetical => '이름순';

  @override
  String get sortAlphabeticalShort => 'A–Z';

  @override
  String get noAlbumsTitle => '추억에 집을 선물하세요.';

  @override
  String get noAlbumsBody => '좋아하는 우표를 나만의 앨범에 모아 보세요.';

  @override
  String noAlbumsMatch(String text) {
    return '‘$text’와(과) 일치하는 컬렉션이 없어요.';
  }

  @override
  String get unsorted => '미분류';

  @override
  String get unsortedBody => '앨범을 기다리는 중';

  @override
  String get organize => '정리하기';

  @override
  String collectionOptions(String name) {
    return '$name 컬렉션 옵션';
  }

  @override
  String get favourited => '즐겨찾는 항목';

  @override
  String get rename => '이름 바꾸기';

  @override
  String get changeCover => '표지 바꾸기';

  @override
  String get favourite => '즐겨찾기';

  @override
  String get removeFavourite => '즐겨찾기 해제';

  @override
  String get deleteAlbum => '앨범 삭제';

  @override
  String addedToFavourites(String name) {
    return '‘$name’을(를) 즐겨찾기에 추가했어요';
  }

  @override
  String renamedTo(String name) {
    return '이름을 ‘$name’(으)로 바꿨어요';
  }

  @override
  String updatedCover(String name) {
    return '‘$name’의 표지를 바꿨어요';
  }

  @override
  String get newCollectionTitle => '새 컬렉션';

  @override
  String get renameCollection => '컬렉션 이름 바꾸기';

  @override
  String get saveName => '이름 저장';

  @override
  String get albumName => '앨범 이름';

  @override
  String get albumNameHint => '예: 여름 엽서';

  @override
  String get coverPalette => '표지 색상';

  @override
  String get tintBlush => '분홍 톤';

  @override
  String get tintSage => '세이지 톤';

  @override
  String get tintButter => '버터 톤';

  @override
  String get tintPaper => '종이 톤';

  @override
  String get untitledAlbum => '제목 없는 앨범';

  @override
  String get changeCoverTitle => '표지 바꾸기';

  @override
  String get giveAlbumName => '앨범에 이름을 지어 주세요';

  @override
  String get coverStyle => '표지 스타일';

  @override
  String get useYourOwnPhoto => '내 사진 사용';

  @override
  String get addDescription => '설명 추가(선택)';

  @override
  String get descriptionHint => '이 앨범에 대한 메모(선택)';

  @override
  String get coverFromGallery => '갤러리에서 사진 고르기';

  @override
  String get coverCycle => '기본 표지 바꾸기';

  @override
  String get coverPhotoUpdated => '표지 사진을 바꿨어요';

  @override
  String get albumNotSaved => '변경 내용을 저장하지 못했어요. 다시 시도하세요.';

  @override
  String get coverClassic => '클래식';

  @override
  String get coverTravel => '여행';

  @override
  String get coverMinimal => '미니멀';

  @override
  String get coverFloral => '꽃';

  @override
  String get coverArtistic => '아트';

  @override
  String get coverVintage => '빈티지';

  @override
  String get justNow => '방금 전';

  @override
  String minutesAgo(int n) {
    return '$n분 전';
  }

  @override
  String hoursAgo(int n) {
    return '$n시간 전';
  }

  @override
  String daysAgo(int n) {
    return '$n일 전';
  }

  @override
  String weeksAgo(int n) {
    return '$n주 전';
  }

  @override
  String monthsAgo(int n) {
    return '$n개월 전';
  }

  @override
  String yearsAgo(int n) {
    return '$n년 전';
  }

  @override
  String albumDeleted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '앨범을 삭제했어요 · 우표 $n장을 미분류로 옮겼어요',
      zero: '앨범을 삭제했어요',
    );
    return '$_temp0';
  }

  @override
  String get collectionMenu => '컬렉션 옵션';

  @override
  String get editCollection => '컬렉션 편집';

  @override
  String get renameCollectionTitle => '컬렉션 이름 바꾸기';

  @override
  String get deleteCollection => '컬렉션 삭제';

  @override
  String get collectionCoverUpdated => '컬렉션 표지를 바꿨어요';

  @override
  String get albumDeletedKept => '앨범을 삭제했어요 · 우표는 그대로 있어요';

  @override
  String get stampsHeading => '우표';

  @override
  String get sortStamps => '우표 정렬';

  @override
  String get sortOldest => '오래된순';

  @override
  String get sortName => '이름';

  @override
  String get nothingCollected => '아직 아무것도 없어요.';

  @override
  String get addStamp => '우표 추가';

  @override
  String stampOptions(String name) {
    return '$name 옵션';
  }

  @override
  String get edit => '편집';

  @override
  String get moveToAnother => '다른 컬렉션으로 이동';

  @override
  String get moveToCollectionMenu => '컬렉션으로 이동';

  @override
  String get moveToCollection => '컬렉션으로 이동';

  @override
  String get duplicate => '복제';

  @override
  String get removeFromCollection => '컬렉션에서 빼기';

  @override
  String get deleteStamp => '우표 삭제';

  @override
  String get delete => '삭제';

  @override
  String get deleteAlbumTitle => '앨범을 삭제할까요?';

  @override
  String deleteAlbumBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '안에 있는 우표 $n장은 삭제되지 않고 미분류로 옮겨져요.',
      zero: '이 앨범에는 우표가 없어요.',
    );
    return '$_temp0';
  }

  @override
  String get deleteStampTitle => '우표를 삭제할까요?';

  @override
  String get deleteStampBody => '우표가 라이브러리에서 영구적으로 삭제됩니다.';

  @override
  String get removeStampBody => '우표가 라이브러리에서 영구적으로 제거됩니다.';

  @override
  String duplicated(String name) {
    return '‘$name’을(를) 복제했어요';
  }

  @override
  String removedFromAlbum(String name) {
    return '‘$name’을(를) 앨범에서 뺐어요 · 우표는 그대로 있어요';
  }

  @override
  String deletedNamed(String name) {
    return '‘$name’을(를) 삭제했어요';
  }

  @override
  String get stampDeleted => '우표를 삭제했어요';

  @override
  String movedTo(String name) {
    return '$name(으)로 옮겼어요';
  }

  @override
  String get renameStamp => '우표 이름 바꾸기';

  @override
  String get toggleFavourite => '즐겨찾기 전환';

  @override
  String get stampAddedToFavourites => '즐겨찾기에 추가했어요';

  @override
  String get moreOptionsMenu => '옵션 더보기';

  @override
  String get openFullScreen => '우표 전체 화면으로 열기';

  @override
  String get closeFullScreen => '전체 화면 닫기';

  @override
  String get zoomStamp => '우표 확대';

  @override
  String get share => '공유';

  @override
  String get shareStamp => '우표 공유';

  @override
  String get instagramStory => 'Instagram 스토리';

  @override
  String get instagramPost => 'Instagram 게시물';

  @override
  String get moreApps => '다른 앱';

  @override
  String get removeLabel => 'POSTMARK 표시 제거';

  @override
  String get savedToGallery => '갤러리에 저장했어요';

  @override
  String get imageUnavailable => '이미지 파일을 사용할 수 없어요';

  @override
  String get settingsTitle => '설정';

  @override
  String get appearance => '화면';

  @override
  String get accentColour => '강조 색상';

  @override
  String get accentCoral => '따뜻한 코랄';

  @override
  String get accentLavender => '라벤더';

  @override
  String get accentSage => '세이지';

  @override
  String get accentButter => '버터';

  @override
  String get accentRose => '로즈';

  @override
  String get accentTeal => '청록';

  @override
  String themeApplied(String name) {
    return '$name 테마를 적용했어요';
  }

  @override
  String get editorAppearance => '편집기 화면';

  @override
  String get editorAppearanceNote => '우표 편집기에만 적용돼요';

  @override
  String get lightMode => '라이트';

  @override
  String get darkMode => '다크';

  @override
  String get editorSetLight => '편집기를 라이트 모드로 바꿨어요';

  @override
  String get editorSetDark => '편집기를 다크 모드로 바꿨어요';

  @override
  String get storageAndBackup => '저장 공간 및 백업';

  @override
  String get backupAndRestore => '백업 및 복원';

  @override
  String get googleDrive => 'Google Drive';

  @override
  String get localStorage => '기기 저장 공간';

  @override
  String get calculating => '계산 중...';

  @override
  String storageUsed(String size) {
    return '$size 사용 중';
  }

  @override
  String get storageRefreshed => '저장 공간 정보를 새로 고쳤어요';

  @override
  String get preferences => '환경설정';

  @override
  String get hapticFeedback => '진동 피드백';

  @override
  String get hapticsOn => '진동 피드백을 켰어요';

  @override
  String get hapticsOff => '진동 피드백을 껐어요';

  @override
  String get exportFormat => '기본 내보내기 형식';

  @override
  String exportFormatSet(String format) {
    return '기본 내보내기: $format';
  }

  @override
  String get autoSaveDrafts => '초안 자동 저장';

  @override
  String get autoSaveOn => '초안 자동 저장을 켰어요';

  @override
  String get autoSaveOff => '초안 자동 저장을 껐어요';

  @override
  String get appLanguage => '앱 언어';

  @override
  String languageSet(String name) {
    return '언어: $name';
  }

  @override
  String get postmarkPremium => 'POSTMARK Premium';

  @override
  String get managePremium => '프리미엄 관리';

  @override
  String get aboutAndSupport => '정보 및 지원';

  @override
  String get privacyPolicy => '개인정보처리방침';

  @override
  String get termsOfService => '서비스 약관';

  @override
  String get contactSupport => '지원팀에 문의';

  @override
  String get ratePostmark => 'POSTMARK 평가하기';

  @override
  String get appVersionLabel => '앱 버전';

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
  String get notConnected => '연결 안 됨';

  @override
  String get driveConnected => '연결됨';

  @override
  String get connectDrive => 'Drive 연결';

  @override
  String get disconnect => '연결 해제';

  @override
  String get driveNowConnected => 'Google Drive를 연결했어요';

  @override
  String get driveNowDisconnected => 'Google Drive 연결을 해제했어요';

  @override
  String get driveNotSetUp => '이 버전에서는 아직 Google Drive 백업을 사용할 수 없어요.';

  @override
  String get driveOffline => '인터넷에 연결되어 있지 않아요. 연결 후 다시 시도하세요.';

  @override
  String get driveFull => 'Google Drive가 가득 찼어요.';

  @override
  String get driveAccessLost => 'Google Drive에 권한이 필요해요. 다시 연결하세요.';

  @override
  String get driveUnknown => 'Google Drive에 문제가 생겼어요. 나중에 다시 시도하세요.';

  @override
  String get appDataBackup => '앱 데이터 백업';

  @override
  String get lastBackup => '마지막 백업';

  @override
  String get never => '없음';

  @override
  String get backupSize => '크기';

  @override
  String get backupStatus => '상태';

  @override
  String get notBackedUp => '백업 안 됨';

  @override
  String get backupSuccess => '성공';

  @override
  String get backUpNow => '지금 백업';

  @override
  String get backingUp => '백업 중...';

  @override
  String backingUpPercent(String percent) {
    return '백업 중... $percent';
  }

  @override
  String get backupFailed => '실패';

  @override
  String get backupSaved => 'Google Drive에 백업을 저장했어요';

  @override
  String backupSavedWithout(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '사진이 없는 우표 $n장을 제외하고 백업했어요',
    );
    return '$_temp0';
  }

  @override
  String get connectDriveFirst => '백업하려면 먼저 Google Drive를 연결하세요';

  @override
  String get automaticBackup => '자동 백업';

  @override
  String get automaticBackupOn => '자동 백업을 켰어요';

  @override
  String get automaticBackupOff => '자동 백업을 껐어요';

  @override
  String get frequency => '주기';

  @override
  String get daily => '매일';

  @override
  String get weekly => '매주';

  @override
  String frequencySet(String name) {
    return '백업 주기: $name';
  }

  @override
  String get previousBackups => '이전 백업';

  @override
  String backupCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '백업 $n개',
    );
    return '$_temp0';
  }

  @override
  String get noBackupsYet => '아직 백업이 없어요.';

  @override
  String get backupActions => '백업 작업';

  @override
  String get backupOptions => '백업 옵션';

  @override
  String get backupDeleted => '백업을 삭제했어요';

  @override
  String get restoreBackup => '백업 복원';

  @override
  String get restoreBackupBody => '이 백업을 복원할까요? 현재 컬렉션이 교체됩니다.';

  @override
  String get restoringBackup => '우표와 컬렉션을 복원하는 중...';

  @override
  String get phoneFull => '이 휴대폰에 여유 공간이 부족해요.';

  @override
  String get backupTooNew => '이 백업을 복원하려면 POSTMARK를 업데이트하세요';

  @override
  String get backupDamaged => '이 백업은 손상되어 복원할 수 없어요. 컬렉션은 그대로예요.';

  @override
  String get backupBusy => '백업이 끝날 때까지 기다려 주세요.';

  @override
  String get backupRestored => '컬렉션을 복원했어요';

  @override
  String get closePremium => '프리미엄 닫기';

  @override
  String get premiumHeadline => '모든 추억을\n특별하게.';

  @override
  String get premiumSubtitle => '전용 디자인과 더 자유로운 창작을 만나 보세요.';

  @override
  String get benefitTemplates => '전용 템플릿';

  @override
  String get benefitTemplatesNote => '프리미엄 우표 전체.';

  @override
  String get benefitDesigns => '고급 디자인';

  @override
  String get benefitDesignsNote => '특별한 프레임과 질감.';

  @override
  String get benefitFreedom => '자유로운 창작';

  @override
  String get benefitFreedomNote => '크기와 레이아웃을 마음대로.';

  @override
  String get benefitExport => '고해상도 내보내기';

  @override
  String get benefitExportNote => '더 크고 선명한 우표 이미지.';

  @override
  String get bestValue => '최고의 혜택';

  @override
  String get yearlyAccess => '매년 자동 갱신';

  @override
  String get monthlyAccess => '매월 자동 갱신';

  @override
  String get weeklyAccess => '매주 자동 갱신';

  @override
  String get yearlyBilling => 'Google Play에서 매년 자동 결제됩니다. 언제든 취소할 수 있어요.';

  @override
  String get monthlyBilling => 'Google Play에서 매월 자동 결제됩니다. 언제든 취소할 수 있어요.';

  @override
  String get weeklyBilling => 'Google Play에서 매주 자동 결제됩니다. 언제든 취소할 수 있어요.';

  @override
  String openingBilling(String plan) {
    return 'Google Play 결제를 여는 중($plan)';
  }

  @override
  String get checkingPurchases => 'Google Play 구매를 확인하는 중...';

  @override
  String get restorePurchases => '구매 복원';

  @override
  String get currentPlan => '현재 요금제';

  @override
  String get premiumWelcome => 'POSTMARK Premium에 오신 것을 환영합니다';

  @override
  String get premiumRestored => '프리미엄을 사용 중이에요';

  @override
  String planChanged(String plan) {
    return '요금제가 $plan(으)로 바뀌었어요';
  }

  @override
  String get alreadyYourPlan => '이미 사용 중인 요금제예요';

  @override
  String get haveCode => '코드가 있나요?';

  @override
  String get reviewCode => '코드';

  @override
  String get wrongCode => '코드가 맞지 않아요. 확인하고 다시 시도하세요.';

  @override
  String get reviewAccessOn => 'Premium이 켜져 있어요 (검토용 액세스)';

  @override
  String get turnOff => '끄기';

  @override
  String get reviewAccessOff => '검토용 액세스를 껐어요';

  @override
  String get noPurchasesFound => '구매 내역이 없어요';

  @override
  String get purchasePending => '결제가 대기 중이에요. 완료되면 프리미엄이 열립니다.';

  @override
  String get purchaseFailed => '구매가 완료되지 않았어요. 다시 시도할 수 있어요.';

  @override
  String get storeUnavailable => '지금은 Google Play를 사용할 수 없어요. 나중에 다시 시도하세요.';

  @override
  String get terms => '약관';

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
    return '$name (복사본)';
  }

  @override
  String get newAlbumTag => '신규';

  @override
  String get albumTagFallback => '앨범';

  @override
  String sliderValue(String label, String value) {
    return '$label $value';
  }

  @override
  String get albumRecent => '최근';

  @override
  String get albumCamera => '카메라';

  @override
  String get albumFavourites => '즐겨찾기';

  @override
  String get albumDownloads => '다운로드';

  @override
  String get photoNotOpened => '이 사진을 열 수 없어요. 다른 사진을 골라 보세요.';

  @override
  String get noRoomForPhoto => '이 사진을 넣을 공간이 없어요. 공간을 확보하고 다시 시도하세요.';

  @override
  String get continueDraft => '초안을 이어서 할까요?';

  @override
  String get draftOrNew => '완성하지 않은 우표가 있어요. 새로 시작하면 삭제됩니다.';

  @override
  String get draftOrEdit => '완성하지 않은 우표가 있어요. 이 우표를 편집하면 삭제됩니다.';

  @override
  String get draftOrStartOver => '이 우표에 저장하지 않은 변경 내용이 있어요. 처음부터 시작하면 삭제됩니다.';

  @override
  String get startNew => '새로 시작';

  @override
  String get editThisOne => '이 우표 편집';

  @override
  String get startOver => '처음부터 시작';

  @override
  String get draftNotSaved => '초안을 저장하지 못했어요. 공간을 확보하고 다시 시도하세요.';

  @override
  String get effectVivid => '선명하게';

  @override
  String get effectCinema => '시네마';

  @override
  String get effectCoolMist => '시원한 안개';

  @override
  String get effectRose => '로즈';

  @override
  String get effectSepia => '세피아';

  @override
  String get effectDusk => '황혼';

  @override
  String get saveChangesTitle => '변경 내용을 저장할까요?';

  @override
  String get saveChangesBody => '아직 초안으로 저장되지 않았어요.';

  @override
  String get discard => '버리기';

  @override
  String get madeWithPostmark => 'POSTMARK로 만듦';

  @override
  String get preparingImage => '우표를 준비하고 있어요…';

  @override
  String get galleryRefused => '우표를 저장하려면 휴대폰 설정에서 POSTMARK의 사진 추가를 허용하세요.';

  @override
  String get noRoomForStamp => '이 우표를 저장할 공간이 없어요. 공간을 확보하고 다시 시도하세요.';

  @override
  String get imageNotMade => '이 이미지를 만들지 못했어요. 다시 시도하세요.';

  @override
  String get bookView => '책으로 보기';

  @override
  String get previousPage => '이전 페이지';

  @override
  String get nextPage => '다음 페이지';

  @override
  String openingOf(String n, String total) {
    return '$n / $total';
  }

  @override
  String openingLabel(String n, String total) {
    return '$total페이지 중 $n페이지';
  }

  @override
  String bookPage(String n) {
    return '$n페이지';
  }

  @override
  String get titlePage => '속표지';

  @override
  String bookImprint(String stamps, String years) {
    return '$stamps · $years';
  }

  @override
  String yearRange(String from, String to) {
    return '$from–$to';
  }

  @override
  String get styleArtistic => '아트';

  @override
  String get styleMemories => '추억';

  @override
  String get styleCute => '귀여움';

  @override
  String get styleSpecialMoments => '특별한 순간';

  @override
  String get styleNature => '자연';

  @override
  String get styleDecorative => '장식적';

  @override
  String get styleModern => '모던';

  @override
  String get styleWarm => '따뜻한';

  @override
  String get styleEditorial => '에디토리얼';

  @override
  String get styleClean => '깔끔한';

  @override
  String get shapeRectangular => '직사각형';

  @override
  String get orientationVertical => '세로';

  @override
  String get orientationHorizontal => '가로';

  @override
  String get layoutFramed => '틀 있음';

  @override
  String get layoutFullFrame => '전체 틀';

  @override
  String get layoutDoubleFrame => '이중 틀';

  @override
  String get borderPerforated => '천공';

  @override
  String get featureBorder => '천공 테두리';

  @override
  String get featurePostmark => '소인 장식';

  @override
  String get featureDate => '날짜 직접 지정';

  @override
  String get featureText => '편집 가능한 텍스트';

  @override
  String get featurePhoto => '사진 교체';

  @override
  String get featureSerif => '세리프 문구';

  @override
  String get featureTravelType => '여행 서체';

  @override
  String get featureAtelierType => '아틀리에 서체';

  @override
  String get sortPopular => '인기순';

  @override
  String get sortRecentlyAdded => '최근 추가순';

  @override
  String templateCollection(String category) {
    return '$category 컬렉션';
  }

  @override
  String get aboutSundayMemories =>
      '따뜻한 주말 아침, 햇살 드는 카페 테이블, 그리고 고요하고 변치 않는 프레임.';

  @override
  String get aboutSomewhereBeautiful => '절대 잊고 싶지 않은 장소와 여행, 순간을 위해.';

  @override
  String get aboutLittleBlooms => '싱그러운 줄기와 부드러운 빛을 종이에 살며시 눌러 담았어요.';

  @override
  String get aboutModernMoments => '사랑하는 일상을 위한 깔끔한 선과 넉넉한 여백.';

  @override
  String get aboutDearSummer => '긴 하루, 소금기 밴 머리카락, 그리고 그날을 빛나게 한 친구들.';

  @override
  String get aboutGoldenHour => '부드러운 저녁빛을 가는 선과 갤러리 비율에 담았어요.';

  @override
  String get aboutPressedLinen => '부드러운 리넨 위 고요한 초록, 느리고 소박한 날을 위해.';

  @override
  String get aboutEveningToast => '촛불 켠 식탁과 높이 든 잔을 오래도록 간직하세요.';

  @override
  String get aboutWildflowerPost => '키 큰 풀숲을 걷던 산책을 사랑을 담아 집으로.';

  @override
  String get aboutSomewhereNew => '맑은 산 공기, 탁 트인 길, 다음 여행을 위한 또렷한 소인.';

  @override
  String get aboutVintageAir => '항공 우편 황금기의 햇볕에 바랜 색감.';

  @override
  String get aboutCoastalPost => '환한 계단, 푸른 물, 그리고 바닷가에서 온 엽서.';

  @override
  String get aboutBotanical => '정원과 시장, 꽃다발을 위한 압화 한 페이지.';

  @override
  String get aboutCleanFrame => '사진과 가는 선 하나, 그리고 넉넉한 여백뿐.';

  @override
  String get aboutAtelier => '가장 인상적인 사진을 위한 갤러리 색감과 따뜻한 종이.';

  @override
  String get aboutKeepsake => '내년에도 이야기하게 될 저녁을 위해.';

  @override
  String get linkUnavailable => '이 버전에서는 아직 사용할 수 없어요.';

  @override
  String get linkNotOpened => '이 페이지를 열지 못했어요. 다시 시도하세요.';

  @override
  String supportAddress(String address) {
    return '$address(으)로 문의하세요';
  }
}
