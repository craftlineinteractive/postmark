// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'Postmark';

  @override
  String get brandName => 'POSTMARK';

  @override
  String get cancel => 'İptal';

  @override
  String get save => 'Kaydet';

  @override
  String get close => 'Kapat';

  @override
  String get back => 'Geri';

  @override
  String get premium => 'Premium';

  @override
  String get navHome => 'Ana Sayfa';

  @override
  String get navExplore => 'Keşfet';

  @override
  String get navCreate => 'Oluştur';

  @override
  String get navCollection => 'Koleksiyon';

  @override
  String get navSettings => 'Ayarlar';

  @override
  String get createNewStamp => 'Yeni pul oluştur';

  @override
  String percentValue(int value) {
    return '%$value';
  }

  @override
  String get skip => 'Geç';

  @override
  String get continueLabel => 'Devam';

  @override
  String get getStarted => 'Başla';

  @override
  String get tagline => 'Anları unutulmaz kıl.';

  @override
  String get preparingMemories => 'Anıların hazırlanıyor';

  @override
  String onboardingStep(int step, int total) {
    return 'Sayfa $step / $total';
  }

  @override
  String get onboarding1Title => 'Fotoğrafların,\nşimdi birer pul.';

  @override
  String get onboarding1Body =>
      'Sevdiğin anları küçük hatıralara dönüştür. Sana özel hissettiren tarzlarda kişisel pullar oluştur.';

  @override
  String get onboarding2Title => 'Küçük anlar.\nGüzelce bir arada.';

  @override
  String get onboarding2Body =>
      'Kendi albümlerini oluştur, sevdiğin pulları düzenle ve saklamaya değer anılarla dolu bir koleksiyon kur.';

  @override
  String get onboarding3Title => 'Anıların,\nher zaman senin.';

  @override
  String get onboarding3Body =>
      'Pulların cihazında kalır. Koleksiyonunu Google Drive’a yedekle ve istediğin zaman geri yükle.';

  @override
  String get travelCollection => 'Seyahat Koleksiyonu';

  @override
  String get momentsAndPlaces => 'Anlar ve Yerler';

  @override
  String memoriesCount(String n) {
    return '$n anı';
  }

  @override
  String get travels => 'Seyahatler';

  @override
  String get family => 'Aile';

  @override
  String get moments => 'Anlar';

  @override
  String get privateAlbum => 'Özel Albüm';

  @override
  String get onDevice => 'Cihazda';

  @override
  String get backup => 'Yedek';

  @override
  String get restore => 'Geri yükle';

  @override
  String get storedOnDevice =>
      'Cihazında saklanır. Sen istediğinde yedeklenir.';

  @override
  String get yourMemoryStudio => 'Anı stüdyon';

  @override
  String get homeTitle => 'Unutulmaz bir şey yap.';

  @override
  String get homeSubtitle =>
      'Sevdiğin fotoğrafları koleksiyonluk pullara dönüştür.';

  @override
  String get nextMemoryAwaits => 'Sıradaki anın seni bekliyor.';

  @override
  String get createStamp => 'Pul Oluştur';

  @override
  String get exploreTemplates => 'Şablonları keşfet';

  @override
  String get findYourStyle => 'Tarzını bul';

  @override
  String get seeAll => 'Tümü';

  @override
  String get viewAll => 'Tümünü gör';

  @override
  String get yourCollection => 'Koleksiyonun';

  @override
  String get memoriesWillLiveHere => 'Anıların burada yaşayacak.';

  @override
  String get createCollection => 'Koleksiyon oluştur';

  @override
  String get styleVintage => 'Vintage';

  @override
  String get styleTravel => 'Seyahat';

  @override
  String get styleFloral => 'Çiçekli';

  @override
  String get styleMinimal => 'Minimal';

  @override
  String albumCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n albüm',
      one: '$n albüm',
    );
    return '$_temp0';
  }

  @override
  String stampCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pul',
      one: '$n pul',
    );
    return '$_temp0';
  }

  @override
  String unsortedStampCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n albümsüz pul',
      one: '$n albümsüz pul',
    );
    return '$_temp0';
  }

  @override
  String albumsAndStamps(String albums, String stamps) {
    return '$albums · $stamps';
  }

  @override
  String get stampLibrary => 'Pul kitaplığı';

  @override
  String get exploreTitle => 'Tarzını bul.';

  @override
  String get exploreSubtitle => 'Her küçük anı için güzel tasarımlar.';

  @override
  String get searchTemplatesHint => 'Tarz, tema ara...';

  @override
  String get searchTemplatesLabel => 'Pul tarzı ve teması ara';

  @override
  String get clearSearch => 'Aramayı temizle';

  @override
  String get filterAll => 'Tümü';

  @override
  String get free => 'Ücretsiz';

  @override
  String get filter => 'Filtrele';

  @override
  String get editorsPick => 'Editörün seçimi';

  @override
  String get editorsPickTitle => 'Her yerden küçük bir parça';

  @override
  String get editorsPickBody => 'Seyahatten ilham alan güzel bir koleksiyon.';

  @override
  String get exploreCollection => 'Koleksiyonu keşfet';

  @override
  String get exploreDesigns => 'Tasarımları keşfet';

  @override
  String get noStampsFound => 'Pul bulunamadı.';

  @override
  String get noStampsFoundBody =>
      'Başka bir arama dene ya da başka bir tarz keşfet.';

  @override
  String get freshlyAdded => 'Yeni eklenenler';

  @override
  String get freshlyAddedBody => 'Sıradaki anın için yeni tasarımlar.';

  @override
  String get newLabel => 'Yeni';

  @override
  String get filterAndSort => 'Filtrele ve Sırala';

  @override
  String get format => 'Biçim';

  @override
  String get style => 'Tarz';

  @override
  String get sortBy => 'Sırala';

  @override
  String get clearAll => 'Temizle';

  @override
  String get apply => 'Uygula';

  @override
  String get template => 'Şablon';

  @override
  String get addToFavourites => 'Favorilere ekle';

  @override
  String get removeFromFavourites => 'Favorilerden çıkar';

  @override
  String get savedToFavourites => 'Favorilere kaydedildi';

  @override
  String get removedFromFavourites => 'Favorilerden çıkarıldı';

  @override
  String get shareTemplatePreview => 'Şablon önizlemesini paylaş';

  @override
  String get designPreview => 'Tasarım önizlemesi';

  @override
  String get original => 'Özgün';

  @override
  String get alternate => 'Alternatif';

  @override
  String get photoWillReplace =>
      'Örnek görselin yerini senin fotoğrafın alacak.';

  @override
  String get specifications => 'Özellikler';

  @override
  String get specOrientation => 'Yön';

  @override
  String get specShape => 'Şekil';

  @override
  String get specPhotoLayout => 'Fotoğraf düzeni';

  @override
  String get specDesignStyle => 'Tasarım tarzı';

  @override
  String get specBorder => 'Kenar';

  @override
  String get whatsIncluded => 'Neler var';

  @override
  String get youMightAlsoLike => 'Bunları da sevebilirsin';

  @override
  String get unlockPremium => 'Premium’u Aç';

  @override
  String get useThisTemplate => 'Bu Şablonu Kullan';

  @override
  String get exploreFreeTemplates => 'Ücretsiz Şablonları Gör';

  @override
  String get postmarkStudio => 'Postmark Studio';

  @override
  String get unlockAllDesigns => 'Tüm pul tasarımlarını aç';

  @override
  String get unlockAllDesignsBody =>
      'Tüm koleksiyon şablonlarına, özel kenarlara ve seyahat serilerine sınırsız eriş.';

  @override
  String get unlockAndUse => 'Aç ve Bu Şablonu Kullan';

  @override
  String get planYearly => 'Yıllık';

  @override
  String get planMonthly => 'Aylık';

  @override
  String get planWeekly => 'Haftalık';

  @override
  String pricePerYear(String price) {
    return '$price / yıl';
  }

  @override
  String pricePerMonth(String price) {
    return '$price / ay';
  }

  @override
  String pricePerWeek(String price) {
    return '$price / hafta';
  }

  @override
  String designCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n tasarım',
      one: '$n tasarım',
    );
    return '$_temp0';
  }

  @override
  String get newStamp => 'Yeni Pul';

  @override
  String get chooseYourPhoto => 'Fotoğrafını seç.';

  @override
  String get chooseYourPhotoBody => 'Pula dönüştürmek istediğin bir an seç.';

  @override
  String get yourSelectedTemplate => 'Seçtiğin şablon';

  @override
  String get change => 'Değiştir';

  @override
  String get chooseFromGallery => 'Galeriden Seç';

  @override
  String get selectFromPhotos => 'Fotoğraflarından seç';

  @override
  String get takeAPhoto => 'Fotoğraf Çek';

  @override
  String get captureNewMoment => 'Yeni bir an yakala';

  @override
  String get recentPhotos => 'Son fotoğraflar';

  @override
  String get recent => 'Son';

  @override
  String get albums => 'Albümler';

  @override
  String get photos => 'Fotoğraflar';

  @override
  String get screenshots => 'Ekran görüntüleri';

  @override
  String get noPhotosYet => 'Henüz fotoğraf yok.';

  @override
  String get noPhotosYetBody =>
      'Cihazından bir fotoğraf seç ya da yeni bir an yakala.';

  @override
  String get selectedPhoto => 'Seçilen fotoğraf';

  @override
  String get removeSelectedPhoto => 'Seçilen fotoğrafı kaldır';

  @override
  String get photoStaysOnDevice => 'Fotoğrafın cihazında kalır.';

  @override
  String get photoAlbums => 'Fotoğraf albümleri';

  @override
  String get chooseMorePhotos => 'Daha fazla fotoğraf seç';

  @override
  String photoSize(String width, String height, String format) {
    return '$width × $height · $format';
  }

  @override
  String photoCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n fotoğraf',
      one: '$n fotoğraf',
    );
    return '$_temp0';
  }

  @override
  String photoTile(int n) {
    return 'Fotoğraf $n';
  }

  @override
  String get closeCamera => 'Kamerayı kapat';

  @override
  String get flash => 'Flaş';

  @override
  String get auto => 'Otomatik';

  @override
  String get on => 'Açık';

  @override
  String get off => 'Kapalı';

  @override
  String get toggleGrid => 'Izgarayı göster veya gizle';

  @override
  String get moreCameraOptions => 'Diğer kamera seçenekleri';

  @override
  String get timer => 'Zamanlayıcı';

  @override
  String get grid => 'Izgara';

  @override
  String get aspectRatio => 'En boy oranı';

  @override
  String get cameraSettings => 'Kamera Ayarları';

  @override
  String get cameraAccessNeeded => 'Kamera erişimi gerekli';

  @override
  String get cameraAccessNeededBody =>
      'Pulun için fotoğraf çekmek üzere kamera izni ver.';

  @override
  String get tryAgain => 'Tekrar Dene';

  @override
  String get useGallery => 'Galeriyi Kullan';

  @override
  String get openPhotoSelection => 'Fotoğraf Seçimini Aç';

  @override
  String get capturePhoto => 'Fotoğraf çek';

  @override
  String get switchCamera => 'Ön veya arka kameraya geç';

  @override
  String get photoMode => 'Fotoğraf';

  @override
  String get portraitMode => 'Portre';

  @override
  String get cameraFailed => 'Fotoğraf çekilemedi. Tekrar dene.';

  @override
  String labelValue(String label, String value) {
    return '$label: $value';
  }

  @override
  String get retake => 'Yeniden çek';

  @override
  String get editPhoto => 'Fotoğrafı Düzenle';

  @override
  String get replace => 'Değiştir';

  @override
  String get replacePhoto => 'Fotoğrafı Değiştir';

  @override
  String get takeNewPhoto => 'Yeni Fotoğraf Çek';

  @override
  String get stampShape => 'Pul Şekli';

  @override
  String get stampSize => 'Pul Boyutu';

  @override
  String get shapePortrait => 'Dikey';

  @override
  String get shapeLandscape => 'Yatay';

  @override
  String get shapeSquare => 'Kare';

  @override
  String get shapeCircle => 'Daire';

  @override
  String get sizeSmall => 'Küçük';

  @override
  String get sizeMedium => 'Orta';

  @override
  String get sizeLarge => 'Büyük';

  @override
  String sizeInMm(String width, String height) {
    return '$width×$height mm';
  }

  @override
  String get chooseAStyle => 'Bir Tarz Seç';

  @override
  String get seeAllTitle => 'Tümü';

  @override
  String get continueToEditor => 'Düzenleyiciye Geç';

  @override
  String get reset => 'Sıfırla';

  @override
  String get crop => 'Kırp';

  @override
  String get rotate => 'Döndür';

  @override
  String get flip => 'Çevir';

  @override
  String get brightness => 'Parlaklık';

  @override
  String get contrast => 'Kontrast';

  @override
  String get saturation => 'Doygunluk';

  @override
  String timerSeconds(int n) {
    return '$n sn';
  }

  @override
  String get stampSetup => 'Pul Ayarı';

  @override
  String get makeItYours => 'Sana Özel Olsun';

  @override
  String get shapeYourStamp => 'Puluna şekil ver.';

  @override
  String get shapeYourStampBody => 'Anına karakter katan bir biçim seç.';

  @override
  String get livePreview => 'Canlı Önizleme';

  @override
  String get chooseYourShape => 'Şeklini seç';

  @override
  String get selectYourSize => 'Boyutunu seç';

  @override
  String get customSize => 'Özel boyut';

  @override
  String get sizeSmallHint => 'Kompakt';

  @override
  String get sizeMediumHint => 'Önerilen';

  @override
  String get sizeLargeHint => 'Daha çok ayrıntı';

  @override
  String get photoFraming => 'Fotoğraf çerçevesi';

  @override
  String get adjustPhoto => 'Fotoğrafı ayarla';

  @override
  String get adjustPhotoHint =>
      'Yerleştirmek için fotoğrafı sürükle veya sıkıştır';

  @override
  String get done => 'Bitti';

  @override
  String get fillFrame => 'Çerçeveyi Doldur';

  @override
  String get fillFrameHint => 'Kenardan kenara';

  @override
  String get fitPhoto => 'Fotoğrafı Sığdır';

  @override
  String get fitPhotoHint => 'Tüm görsel';

  @override
  String get detailShape => 'Şekil';

  @override
  String get detailSize => 'Boyut';

  @override
  String get detailRatio => 'Oran';

  @override
  String get detailExport => 'Dışa aktarma';

  @override
  String get printAndWeb => 'Baskı ve web';

  @override
  String get templateDefaultsRestored => 'Şablon ayarları geri yüklendi';

  @override
  String get premiumCustomDimensions => 'Premium Özel Boyutlar';

  @override
  String get customStampSize => 'Özel pul boyutu';

  @override
  String get lockRatio => 'Oranı kilitle';

  @override
  String get width => 'Genişlik';

  @override
  String get height => 'Yükseklik';

  @override
  String recommendedRange(String min, String max, String unit) {
    return 'Önerilen aralık: $min – $max $unit.';
  }

  @override
  String widthOutOfRange(String min, String max, String unit) {
    return 'Genişlik $min – $max $unit olmalı.';
  }

  @override
  String heightOutOfRange(String min, String max, String unit) {
    return 'Yükseklik $min – $max $unit olmalı.';
  }

  @override
  String get applySize => 'Boyutu Uygula';

  @override
  String get customSizeApplied => 'Özel boyut uygulandı';

  @override
  String get editor => 'Düzenleyici';

  @override
  String get closeEditor => 'Düzenleyiciyi kapat';

  @override
  String get undo => 'Son değişikliği geri al';

  @override
  String get redo => 'Değişikliği yinele';

  @override
  String get lightWorkspace => 'Açık çalışma alanı';

  @override
  String get darkWorkspace => 'Koyu çalışma alanı';

  @override
  String get moreEditorOptions => 'Diğer düzenleyici seçenekleri';

  @override
  String get zoomIn => 'Yakınlaştır';

  @override
  String get zoomOut => 'Uzaklaştır';

  @override
  String get fit => 'Sığdır';

  @override
  String get layers => 'Katmanlar';

  @override
  String get showGuides => 'Kılavuzları göster';

  @override
  String get hideGuides => 'Kılavuzları gizle';

  @override
  String get resetDesign => 'Tasarımı sıfırla';

  @override
  String get saveDraft => 'Taslağı Kaydet';

  @override
  String get saveDraftMenu => 'Taslağı Kaydet';

  @override
  String get draftSaved => 'Taslak cihaza kaydedildi';

  @override
  String get selectPhotoLayer => 'Fotoğraf katmanını seç';

  @override
  String get selectCaptionLayer => 'Yazı metnini düzenle';

  @override
  String get editCaption => 'Yazıyı düzenle';

  @override
  String get toolPhoto => 'Fotoğraf';

  @override
  String get toolFrame => 'Çerçeve';

  @override
  String get toolBorder => 'Kenar';

  @override
  String get toolBackground => 'Arka plan';

  @override
  String get toolText => 'Metin';

  @override
  String get toolElements => 'Öğeler';

  @override
  String get toolEffects => 'Efektler';

  @override
  String get toolLayout => 'Düzen';

  @override
  String get photoAdjustments => 'Fotoğraf Ayarları';

  @override
  String get restoreOriginal => 'Özgün hâline dön';

  @override
  String get photoRestored => 'Fotoğraf eski hâline döndü';

  @override
  String get flipHorizontal => 'Yatay çevir';

  @override
  String get flipVertical => 'Dikey çevir';

  @override
  String get warmth => 'Sıcaklık';

  @override
  String get stampFrame => 'Pul Çerçevesi';

  @override
  String get frameClassic => 'Klasik';

  @override
  String get frameMinimal => 'Minimal';

  @override
  String get frameDouble => 'Çift';

  @override
  String get frameOrnate => 'Süslü';

  @override
  String get perforatedBorder => 'Tırtıklı Kenar';

  @override
  String get edgeStyle => 'Kenar tarzı';

  @override
  String get edgeClassic => 'Klasik Tırtık';

  @override
  String get edgeFine => 'İnce Tırtık';

  @override
  String get edgeScalloped => 'Dalgalı';

  @override
  String get edgeStraight => 'Düz';

  @override
  String get stampPaperColour => 'Pul Kâğıdı Rengi';

  @override
  String get artworkOnly => 'Yalnızca tasarım';

  @override
  String get paperWhite => 'Beyaz kâğıt';

  @override
  String get paperIvory => 'Sıcak fildişi kâğıt';

  @override
  String get paperBlush => 'Açık pembe kâğıt';

  @override
  String get paperPeach => 'Sıcak şeftali kâğıt';

  @override
  String get paperSage => 'Yumuşak adaçayı kâğıt';

  @override
  String get paperButter => 'Tereyağı sarısı kâğıt';

  @override
  String get typographyCaptions => 'Yazı Tipi ve Yazılar';

  @override
  String get cycleCaption => 'Yazıyı değiştir';

  @override
  String get fontSerif => 'Instrument Serif';

  @override
  String get fontSans => 'Manrope';

  @override
  String get fontItalic => 'Editoryal İtalik';

  @override
  String get postalDetails => 'Posta Ayrıntıları ve Çıkartmalar';

  @override
  String get tapToToggle => 'Açıp kapatmak için dokun';

  @override
  String get postmarkSeal => 'Posta Damgası';

  @override
  String get destinationBadge => 'Varış Yeri Rozeti';

  @override
  String get botanicalPack => 'Botanik Paket';

  @override
  String get photoEffects => 'Fotoğraf Efektleri';

  @override
  String get photoOnly => 'Yalnızca fotoğraf';

  @override
  String get effectNatural => 'Doğal';

  @override
  String get effectWarm => 'Sıcak Film';

  @override
  String get effectVintage => 'Yumuşak Vintage';

  @override
  String get effectMatte => 'Mat';

  @override
  String get effectBw => 'S/B';

  @override
  String get compositionLayout => 'Kompozisyon Düzeni';

  @override
  String get preservesPhoto => 'Fotoğraf korunur';

  @override
  String get layoutClassic => 'Klasik Pul';

  @override
  String get layoutFull => 'Tam Fotoğraf';

  @override
  String get layoutEditorial => 'Editoryal';

  @override
  String get stampLayers => 'Pul katmanları';

  @override
  String get layerPostmark => 'Posta Damgası Süsü';

  @override
  String get layerTitle => 'Başlık ve Tarih';

  @override
  String get layerFrame => 'İç Çerçeve';

  @override
  String get layerPhoto => 'Ana Fotoğraf';

  @override
  String get layerPaper => 'Kâğıt Arka Plan';

  @override
  String showLayer(String name) {
    return 'Göster: $name';
  }

  @override
  String hideLayer(String name) {
    return 'Gizle: $name';
  }

  @override
  String styleCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n tarz',
      one: '$n tarz',
    );
    return '$_temp0';
  }

  @override
  String get saveStamp => 'Pulu Kaydet';

  @override
  String get saving => 'Kaydediliyor...';

  @override
  String get stampName => 'Pul adı';

  @override
  String get stampNameHint => 'Puluna bir ad ver';

  @override
  String get clearStampName => 'Pul adını temizle';

  @override
  String get date => 'Tarih';

  @override
  String get location => 'Yer';

  @override
  String get addLocation => 'Yer ekle';

  @override
  String get saveToCollection => 'Koleksiyona kaydet';

  @override
  String get newCollection => 'Yeni koleksiyon';

  @override
  String get collectionName => 'Koleksiyon adı';

  @override
  String get collectionNameHint => 'örn. Yaz 2026';

  @override
  String get createCollectionButton => 'Koleksiyon oluştur';

  @override
  String get untitledStamp => 'Adsız Pul';

  @override
  String createdNamed(String name) {
    return '“$name” oluşturuldu';
  }

  @override
  String savedTo(String name) {
    return 'Kaydedildi: $name';
  }

  @override
  String get stampSavedLocally => 'Pul cihaza kaydedildi';

  @override
  String get stampNotSaved => 'Pul kaydedilemedi. Tekrar dene.';

  @override
  String get collectionNotCreated => 'Koleksiyon oluşturulamadı. Tekrar dene.';

  @override
  String get myCollections => 'Koleksiyonlarım';

  @override
  String get createNewCollection => 'Yeni koleksiyon oluştur';

  @override
  String get searchCollections => 'Koleksiyonlarda ara';

  @override
  String get gridView => 'Izgara görünümü';

  @override
  String get listView => 'Liste görünümü';

  @override
  String get sortCollections => 'Koleksiyonları sırala';

  @override
  String get sortRecent => 'Son';

  @override
  String get sortRecentLong => 'Son güncellenen';

  @override
  String get sortNewest => 'En yeni';

  @override
  String get sortAlphabetical => 'Alfabetik';

  @override
  String get sortAlphabeticalShort => 'A–Z';

  @override
  String get noAlbumsTitle => 'Anılarına bir yuva ver.';

  @override
  String get noAlbumsBody => 'Sevdiğin pulları kişisel albümlerde topla.';

  @override
  String noAlbumsMatch(String text) {
    return '“$text” ile eşleşen koleksiyon yok.';
  }

  @override
  String get unsorted => 'Albümsüz';

  @override
  String get unsortedBody => 'Bir albüm bekliyor';

  @override
  String get organize => 'Düzenle';

  @override
  String collectionOptions(String name) {
    return '$name koleksiyonu seçenekleri';
  }

  @override
  String get favourited => 'Favori';

  @override
  String get rename => 'Yeniden adlandır';

  @override
  String get changeCover => 'Kapağı değiştir';

  @override
  String get favourite => 'Favorile';

  @override
  String get removeFavourite => 'Favoriyi kaldır';

  @override
  String get deleteAlbum => 'Albümü sil';

  @override
  String addedToFavourites(String name) {
    return '“$name” favorilere eklendi';
  }

  @override
  String renamedTo(String name) {
    return 'Yeni ad: “$name”';
  }

  @override
  String updatedCover(String name) {
    return '“$name” kapağı güncellendi';
  }

  @override
  String get newCollectionTitle => 'Yeni koleksiyon';

  @override
  String get renameCollection => 'Koleksiyonu Yeniden Adlandır';

  @override
  String get saveName => 'Adı Kaydet';

  @override
  String get albumName => 'Albüm adı';

  @override
  String get albumNameHint => 'örn. Yaz Kartpostalları';

  @override
  String get coverPalette => 'Kapak renkleri';

  @override
  String get tintBlush => 'Pembe ton';

  @override
  String get tintSage => 'Adaçayı tonu';

  @override
  String get tintButter => 'Tereyağı tonu';

  @override
  String get tintPaper => 'Kâğıt tonu';

  @override
  String get untitledAlbum => 'Adsız Albüm';

  @override
  String get changeCoverTitle => 'Kapağı değiştir';

  @override
  String get giveAlbumName => 'Albümüne bir ad ver';

  @override
  String get coverStyle => 'Kapak tarzı';

  @override
  String get useYourOwnPhoto => 'Kendi fotoğrafını kullan';

  @override
  String get addDescription => 'Açıklama ekle (isteğe bağlı)';

  @override
  String get descriptionHint => 'Bu albüm hakkında isteğe bağlı not';

  @override
  String get coverFromGallery => 'Galeriden bir fotoğraf seç';

  @override
  String get coverCycle => 'Hazır kapağı değiştir';

  @override
  String get coverPhotoUpdated => 'Kapak fotoğrafı güncellendi';

  @override
  String get albumNotSaved => 'Değişiklik kaydedilemedi. Tekrar dene.';

  @override
  String get coverClassic => 'Klasik';

  @override
  String get coverTravel => 'Seyahat';

  @override
  String get coverMinimal => 'Minimal';

  @override
  String get coverFloral => 'Çiçekli';

  @override
  String get coverArtistic => 'Sanatsal';

  @override
  String get coverVintage => 'Vintage';

  @override
  String get justNow => 'Az önce';

  @override
  String minutesAgo(int n) {
    return '$n dk önce';
  }

  @override
  String hoursAgo(int n) {
    return '$n sa önce';
  }

  @override
  String daysAgo(int n) {
    return '$n gün önce';
  }

  @override
  String weeksAgo(int n) {
    return '$n hf önce';
  }

  @override
  String monthsAgo(int n) {
    return '$n ay önce';
  }

  @override
  String yearsAgo(int n) {
    return '$n yıl önce';
  }

  @override
  String albumDeleted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Albüm silindi · $n pul Albümsüz bölümüne taşındı',
      one: 'Albüm silindi · $n pul Albümsüz bölümüne taşındı',
      zero: 'Albüm silindi',
    );
    return '$_temp0';
  }

  @override
  String get collectionMenu => 'Koleksiyon seçenekleri';

  @override
  String get editCollection => 'Koleksiyonu düzenle';

  @override
  String get renameCollectionTitle => 'Koleksiyonu Yeniden Adlandır';

  @override
  String get deleteCollection => 'Koleksiyonu sil';

  @override
  String get collectionCoverUpdated => 'Koleksiyon kapağı güncellendi';

  @override
  String get albumDeletedKept => 'Albüm silindi · pullar saklandı';

  @override
  String get stampsHeading => 'Pullar';

  @override
  String get sortStamps => 'Pulları sırala';

  @override
  String get sortOldest => 'En eski';

  @override
  String get sortName => 'Ad';

  @override
  String get nothingCollected => 'Henüz bir şey yok.';

  @override
  String get addStamp => 'Pul Ekle';

  @override
  String stampOptions(String name) {
    return '$name seçenekleri';
  }

  @override
  String get edit => 'Düzenle';

  @override
  String get moveToAnother => 'Başka koleksiyona taşı';

  @override
  String get moveToCollectionMenu => 'Koleksiyona Taşı';

  @override
  String get moveToCollection => 'Koleksiyona Taşı';

  @override
  String get duplicate => 'Çoğalt';

  @override
  String get removeFromCollection => 'Koleksiyondan çıkar';

  @override
  String get deleteStamp => 'Pulu sil';

  @override
  String get delete => 'Sil';

  @override
  String get deleteAlbumTitle => 'Albüm silinsin mi?';

  @override
  String deleteAlbumBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'İçindeki $n pul silinmez, Albümsüz bölümüne taşınır.',
      one: 'İçindeki $n pul silinmez, Albümsüz bölümüne taşınır.',
      zero: 'Bu albümde pul yok.',
    );
    return '$_temp0';
  }

  @override
  String get deleteStampTitle => 'Pul silinsin mi?';

  @override
  String get deleteStampBody => 'Pul, kitaplığından kalıcı olarak silinir.';

  @override
  String get removeStampBody => 'Pul, kitaplığından kalıcı olarak kaldırılır.';

  @override
  String duplicated(String name) {
    return '“$name” çoğaltıldı';
  }

  @override
  String removedFromAlbum(String name) {
    return '“$name” albümden çıkarıldı · pul saklandı';
  }

  @override
  String deletedNamed(String name) {
    return '“$name” silindi';
  }

  @override
  String get stampDeleted => 'Pul silindi';

  @override
  String movedTo(String name) {
    return 'Taşındı: $name';
  }

  @override
  String get renameStamp => 'Pulu yeniden adlandır';

  @override
  String get toggleFavourite => 'Favoriyi aç veya kapat';

  @override
  String get stampAddedToFavourites => 'Favorilere eklendi';

  @override
  String get moreOptionsMenu => 'Diğer seçenekler';

  @override
  String get openFullScreen => 'Pulu tam ekran aç';

  @override
  String get closeFullScreen => 'Tam ekranı kapat';

  @override
  String get zoomStamp => 'Pulu yakınlaştır';

  @override
  String get share => 'Paylaş';

  @override
  String get shareStamp => 'Pulu paylaş';

  @override
  String get instagramStory => 'Instagram Hikâyesi';

  @override
  String get instagramPost => 'Instagram Gönderisi';

  @override
  String get moreApps => 'Diğer uygulamalar';

  @override
  String get removeLabel => 'POSTMARK etiketini kaldır';

  @override
  String get savedToGallery => 'Galeriye kaydedildi';

  @override
  String get imageUnavailable => 'Görsel dosyası yok';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get appearance => 'Görünüm';

  @override
  String get accentColour => 'Vurgu Rengi';

  @override
  String get accentCoral => 'Sıcak Mercan';

  @override
  String get accentLavender => 'Lavanta';

  @override
  String get accentSage => 'Adaçayı';

  @override
  String get accentButter => 'Tereyağı';

  @override
  String get accentRose => 'Gül';

  @override
  String get accentTeal => 'Petrol';

  @override
  String themeApplied(String name) {
    return '$name teması uygulandı';
  }

  @override
  String get editorAppearance => 'Düzenleyici Görünümü';

  @override
  String get editorAppearanceNote => 'Yalnızca Pul Düzenleyici için';

  @override
  String get lightMode => 'Açık';

  @override
  String get darkMode => 'Koyu';

  @override
  String get editorSetLight => 'Düzenleyici açık moda alındı';

  @override
  String get editorSetDark => 'Düzenleyici koyu moda alındı';

  @override
  String get storageAndBackup => 'Depolama ve Yedekleme';

  @override
  String get backupAndRestore => 'Yedekle ve Geri Yükle';

  @override
  String get googleDrive => 'Google Drive';

  @override
  String get localStorage => 'Yerel Depolama';

  @override
  String get calculating => 'Hesaplanıyor...';

  @override
  String storageUsed(String size) {
    return '$size kullanılıyor';
  }

  @override
  String get storageRefreshed => 'Yerel depolama yenilendi';

  @override
  String get preferences => 'Tercihler';

  @override
  String get hapticFeedback => 'Dokunsal Titreşim';

  @override
  String get hapticsOn => 'Dokunsal titreşim açıldı';

  @override
  String get hapticsOff => 'Dokunsal titreşim kapatıldı';

  @override
  String get exportFormat => 'Dışa Aktarma Biçimi';

  @override
  String exportFormatSet(String format) {
    return 'Varsayılan dışa aktarma: $format';
  }

  @override
  String get autoSaveDrafts => 'Taslakları Otomatik Kaydet';

  @override
  String get autoSaveOn => 'Taslaklar otomatik kaydedilecek';

  @override
  String get autoSaveOff => 'Taslaklar otomatik kaydedilmeyecek';

  @override
  String get appLanguage => 'Uygulama Dili';

  @override
  String languageSet(String name) {
    return 'Dil: $name';
  }

  @override
  String get postmarkPremium => 'POSTMARK Premium';

  @override
  String get managePremium => 'Premium’u Yönet';

  @override
  String get aboutAndSupport => 'Hakkında ve Destek';

  @override
  String get privacyPolicy => 'Gizlilik Politikası';

  @override
  String get termsOfService => 'Hizmet Şartları';

  @override
  String get contactSupport => 'Destekle İletişim';

  @override
  String get ratePostmark => 'POSTMARK’ı Puanla';

  @override
  String get appVersionLabel => 'Uygulama Sürümü';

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
  String get notConnected => 'Bağlı değil';

  @override
  String get driveConnected => 'Bağlı';

  @override
  String get connectDrive => 'Drive’ı Bağla';

  @override
  String get disconnect => 'Bağlantıyı kes';

  @override
  String get driveNowConnected => 'Google Drive bağlandı';

  @override
  String get driveNowDisconnected => 'Google Drive bağlantısı kesildi';

  @override
  String get driveNotSetUp => 'Google Drive yedeklemesi bu sürümde henüz yok.';

  @override
  String get driveOffline =>
      'İnternet bağlantısı yok. Çevrimiçi olunca tekrar dene.';

  @override
  String get driveFull => 'Google Drive’ın dolu.';

  @override
  String get driveAccessLost => 'Google Drive izin istiyor. Yeniden bağla.';

  @override
  String get driveUnknown =>
      'Google Drive ile bir sorun oluştu. Daha sonra tekrar dene.';

  @override
  String get appDataBackup => 'Uygulama Verisi Yedeği';

  @override
  String get lastBackup => 'Son yedek';

  @override
  String get never => 'Hiç';

  @override
  String get backupSize => 'Boyut';

  @override
  String get backupStatus => 'Durum';

  @override
  String get notBackedUp => 'Yedeklenmedi';

  @override
  String get backupSuccess => 'Başarılı';

  @override
  String get backUpNow => 'Şimdi Yedekle';

  @override
  String get backingUp => 'Yedekleniyor...';

  @override
  String backingUpPercent(String percent) {
    return 'Yedekleniyor... $percent';
  }

  @override
  String get backupFailed => 'Başarısız';

  @override
  String get backupSaved => 'Yedek Google Drive’a kaydedildi';

  @override
  String backupSavedWithout(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Fotoğrafı eksik $n pul olmadan yedeklendi',
      one: 'Fotoğrafı eksik $n pul olmadan yedeklendi',
    );
    return '$_temp0';
  }

  @override
  String get connectDriveFirst => 'Yedeklemek için önce Google Drive’ı bağla';

  @override
  String get automaticBackup => 'Otomatik Yedekleme';

  @override
  String get automaticBackupOn => 'Otomatik yedekleme açıldı';

  @override
  String get automaticBackupOff => 'Otomatik yedekleme kapatıldı';

  @override
  String get frequency => 'Sıklık';

  @override
  String get daily => 'Günlük';

  @override
  String get weekly => 'Haftalık';

  @override
  String frequencySet(String name) {
    return 'Yedekleme sıklığı: $name';
  }

  @override
  String get previousBackups => 'Önceki Yedekler';

  @override
  String backupCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n yedek',
      one: '$n yedek',
    );
    return '$_temp0';
  }

  @override
  String get noBackupsYet => 'Henüz yedek yok.';

  @override
  String get backupActions => 'Yedek işlemleri';

  @override
  String get backupOptions => 'Yedek Seçenekleri';

  @override
  String get backupDeleted => 'Yedek silindi';

  @override
  String get restoreBackup => 'Yedeği Geri Yükle';

  @override
  String get restoreBackupBody =>
      'Bu yedek geri yüklensin mi? Şu anki koleksiyonunun yerini alacak.';

  @override
  String get restoringBackup => 'Pullar ve koleksiyonlar geri yükleniyor...';

  @override
  String get phoneFull => 'Bu telefonda yeterli boş alan yok.';

  @override
  String get backupTooNew => 'Bu yedeği geri yüklemek için POSTMARK’ı güncelle';

  @override
  String get backupDamaged =>
      'Bu yedek hasarlı ve geri yüklenemiyor. Koleksiyonun değişmedi.';

  @override
  String get backupBusy => 'Lütfen yedekleme bitene kadar bekle.';

  @override
  String get backupRestored => 'Koleksiyon geri yüklendi';

  @override
  String get closePremium => 'Premium’u kapat';

  @override
  String get premiumHeadline => 'Her anıyı\nolağanüstü yap.';

  @override
  String get premiumSubtitle =>
      'Özel tasarımların ve daha fazla yaratıcı özgürlüğün kilidini aç.';

  @override
  String get benefitTemplates => 'Özel Şablonlar';

  @override
  String get benefitTemplatesNote => 'Tüm Premium pul kitaplığı.';

  @override
  String get benefitDesigns => 'Gelişmiş Tasarımlar';

  @override
  String get benefitDesignsNote => 'Özel çerçeveler ve dokular.';

  @override
  String get benefitFreedom => 'Yaratıcı Özgürlük';

  @override
  String get benefitFreedomNote => 'Özel boyut ve yazı tipleri.';

  @override
  String get benefitExport => 'Yüksek Çözünürlük';

  @override
  String get benefitExportNote => 'Daha büyük, daha net görseller.';

  @override
  String get bestValue => 'En Avantajlı';

  @override
  String get yearlyAccess => 'Her yıl yenilenen erişim';

  @override
  String get monthlyAccess => 'Her ay yenilenen erişim';

  @override
  String get weeklyAccess => 'Her hafta yenilenen erişim';

  @override
  String get yearlyBilling =>
      'Google Play ile her yıl ödeme. İstediğin zaman iptal et.';

  @override
  String get monthlyBilling =>
      'Google Play ile her ay ödeme. İstediğin zaman iptal et.';

  @override
  String get weeklyBilling =>
      'Google Play ile her hafta ödeme. İstediğin zaman iptal et.';

  @override
  String openingBilling(String plan) {
    return 'Google Play ödemesi açılıyor ($plan)';
  }

  @override
  String get checkingPurchases => 'Google Play satın alımları denetleniyor...';

  @override
  String get restorePurchases => 'Satın Alımları Geri Yükle';

  @override
  String get currentPlan => 'Geçerli plan';

  @override
  String get premiumWelcome => 'POSTMARK Premium’a hoş geldin';

  @override
  String get premiumRestored => 'Premium’un etkin';

  @override
  String planChanged(String plan) {
    return 'Yeni planın: $plan';
  }

  @override
  String get alreadyYourPlan => 'Bu zaten senin planın';

  @override
  String get haveCode => 'Kodun var mı?';

  @override
  String get reviewCode => 'Kod';

  @override
  String get wrongCode => 'Bu kod doğru değil. Kontrol edip yeniden dene.';

  @override
  String get reviewAccessOn => 'Premium açık (inceleme erişimi)';

  @override
  String get turnOff => 'Kapat';

  @override
  String get reviewAccessOff => 'İnceleme erişimi kapalı';

  @override
  String get noPurchasesFound => 'Satın alım bulunamadı';

  @override
  String get purchasePending => 'Ödemen bekleniyor. Ulaşınca Premium açılır.';

  @override
  String get purchaseFailed =>
      'Satın alma tamamlanmadı. Tekrar deneyebilirsin.';

  @override
  String get storeUnavailable =>
      'Google Play şu anda kullanılamıyor. Lütfen daha sonra tekrar dene.';

  @override
  String get terms => 'Şartlar';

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
    return '$name (Kopya)';
  }

  @override
  String get newAlbumTag => 'YENİ';

  @override
  String get albumTagFallback => 'ALBÜM';

  @override
  String sliderValue(String label, String value) {
    return '$label $value';
  }

  @override
  String get albumRecent => 'Son';

  @override
  String get albumCamera => 'Kamera';

  @override
  String get albumFavourites => 'Favoriler';

  @override
  String get albumDownloads => 'İndirilenler';

  @override
  String get photoNotOpened => 'Bu fotoğraf açılamıyor. Başka birini dene.';

  @override
  String get noRoomForPhoto =>
      'Bu fotoğraf için yer yok. Yer aç ve tekrar dene.';

  @override
  String get continueDraft => 'Taslağına devam edilsin mi?';

  @override
  String get draftOrNew =>
      'Bitmemiş bir pulun var. Yenisine başlarsan silinir.';

  @override
  String get draftOrEdit => 'Bitmemiş bir pulun var. Bunu düzenlersen silinir.';

  @override
  String get draftOrStartOver =>
      'Bu pulda kaydedilmemiş değişiklikler var. Baştan başlarsan silinir.';

  @override
  String get startNew => 'Yeni başla';

  @override
  String get editThisOne => 'Bunu düzenle';

  @override
  String get startOver => 'Baştan başla';

  @override
  String get draftNotSaved => 'Taslak kaydedilemedi. Yer aç ve tekrar dene.';

  @override
  String get effectVivid => 'Canlı';

  @override
  String get effectCinema => 'Sinema';

  @override
  String get effectCoolMist => 'Serin Sis';

  @override
  String get effectRose => 'Gül';

  @override
  String get effectSepia => 'Sepya';

  @override
  String get effectDusk => 'Alacakaranlık';

  @override
  String get saveChangesTitle => 'Değişiklikler kaydedilsin mi?';

  @override
  String get saveChangesBody => 'Henüz taslak olarak saklanmadılar.';

  @override
  String get discard => 'Vazgeç';

  @override
  String get madeWithPostmark => 'POSTMARK ile yapıldı';

  @override
  String get preparingImage => 'Pulun hazırlanıyor…';

  @override
  String get galleryRefused =>
      'Pulları kaydetmek için telefon ayarlarından POSTMARK’ın fotoğraf eklemesine izin ver.';

  @override
  String get noRoomForStamp => 'Bu pul için yer yok. Yer aç ve tekrar dene.';

  @override
  String get imageNotMade => 'Bu görsel oluşturulamadı. Tekrar dene.';

  @override
  String get bookView => 'Kitap görünümü';

  @override
  String get previousPage => 'Önceki sayfa';

  @override
  String get nextPage => 'Sonraki sayfa';

  @override
  String openingOf(String n, String total) {
    return '$n / $total';
  }

  @override
  String openingLabel(String n, String total) {
    return 'Sayfa $n / $total';
  }

  @override
  String bookPage(String n) {
    return 'Sayfa $n';
  }

  @override
  String get titlePage => 'Başlık sayfası';

  @override
  String bookImprint(String stamps, String years) {
    return '$stamps · $years';
  }

  @override
  String yearRange(String from, String to) {
    return '$from–$to';
  }

  @override
  String get styleArtistic => 'Sanatsal';

  @override
  String get styleMemories => 'Anılar';

  @override
  String get styleCute => 'Sevimli';

  @override
  String get styleSpecialMoments => 'Özel Anlar';

  @override
  String get styleNature => 'Doğa';

  @override
  String get styleDecorative => 'Dekoratif';

  @override
  String get styleModern => 'Modern';

  @override
  String get styleWarm => 'Sıcak';

  @override
  String get styleEditorial => 'Editoryal';

  @override
  String get styleClean => 'Sade';

  @override
  String get shapeRectangular => 'Dikdörtgen';

  @override
  String get orientationVertical => 'Dikey';

  @override
  String get orientationHorizontal => 'Yatay';

  @override
  String get layoutFramed => 'Çerçeveli';

  @override
  String get layoutFullFrame => 'Tam kare';

  @override
  String get layoutDoubleFrame => 'Çift çerçeve';

  @override
  String get borderPerforated => 'Tırtıklı';

  @override
  String get featureBorder => 'Tırtıklı Kenar';

  @override
  String get featurePostmark => 'Posta Damgası Süsü';

  @override
  String get featureDate => 'Özel tarih';

  @override
  String get featureText => 'Düzenlenebilir metin';

  @override
  String get featurePhoto => 'Değiştirilebilir fotoğraf';

  @override
  String get featureSerif => 'Tırnaklı yazı';

  @override
  String get featureTravelType => 'Seyahat yazı tipi';

  @override
  String get featureAtelierType => 'Atölye yazı tipi';

  @override
  String get sortPopular => 'Popüler';

  @override
  String get sortRecentlyAdded => 'Son Eklenenler';

  @override
  String templateCollection(String category) {
    return '$category Koleksiyonu';
  }

  @override
  String get aboutSundayMemories =>
      'Sıcak hafta sonu sabahları, güneşli kafe masaları ve sakin, zamansız bir çerçeve.';

  @override
  String get aboutSomewhereBeautiful =>
      'Asla unutmak istemediğin yerler, yolculuklar ve anlar için.';

  @override
  String get aboutLittleBlooms =>
      'Taze saplar ve yumuşak ışık, sayfaya nazikçe bastırılmış.';

  @override
  String get aboutModernMoments =>
      'Sevdiğin günlük sahneler için temiz çizgiler ve ferah alan.';

  @override
  String get aboutDearSummer =>
      'Uzun günler, tuzlu saçlar ve onları altına çeviren dostlar.';

  @override
  String get aboutGoldenHour =>
      'Yumuşak akşam ışığı, ince çizgiler ve galeri oranları.';

  @override
  String get aboutPressedLinen =>
      'Yumuşak keten üzerinde sakin yeşiller; yavaş ve sade günler için.';

  @override
  String get aboutEveningToast =>
      'Mum ışığında masalar ve kalkan kadehler, yıllarca saklanmak için.';

  @override
  String get aboutWildflowerPost =>
      'Uzun otlar arasında bir yürüyüş, sevgiyle eve gönderildi.';

  @override
  String get aboutSomewhereNew =>
      'Temiz dağ havası, açık yollar ve sıradaki yolculuğun için net damgalar.';

  @override
  String get aboutVintageAir =>
      'Uçak postasının altın günlerinden güneşte solmuş tonlar.';

  @override
  String get aboutCoastalPost =>
      'Parlak basamaklar, mavi su ve kıyıdan bir kartpostal.';

  @override
  String get aboutBotanical =>
      'Bahçeler, pazarlar ve buketler için kurutulmuş çiçekli bir sayfa.';

  @override
  String get aboutCleanFrame =>
      'Yalnızca fotoğrafın, ince bir çizgi ve bolca nefes alanı.';

  @override
  String get aboutAtelier =>
      'En çarpıcı fotoğrafların için galeri tonları ve sıcak kâğıt.';

  @override
  String get aboutKeepsake => 'Gelecek yıl hâlâ konuşacağın akşamlar için.';

  @override
  String get linkUnavailable => 'Bu sürümde henüz yok.';

  @override
  String get linkNotOpened => 'Bu sayfa açılamadı. Tekrar dene.';

  @override
  String supportAddress(String address) {
    return 'Bize yaz: $address';
  }
}
