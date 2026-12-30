// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Postmark';

  @override
  String get brandName => 'POSTMARK';

  @override
  String get cancel => 'Batal';

  @override
  String get save => 'Simpan';

  @override
  String get close => 'Tutup';

  @override
  String get back => 'Kembali';

  @override
  String get premium => 'Premium';

  @override
  String get navHome => 'Beranda';

  @override
  String get navExplore => 'Jelajahi';

  @override
  String get navCreate => 'Buat';

  @override
  String get navCollection => 'Koleksi';

  @override
  String get navSettings => 'Setelan';

  @override
  String get createNewStamp => 'Buat prangko baru';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get skip => 'Lewati';

  @override
  String get continueLabel => 'Lanjutkan';

  @override
  String get getStarted => 'Mulai';

  @override
  String get tagline => 'Jadikan momen tak terlupakan.';

  @override
  String get preparingMemories => 'Menyiapkan kenangan Anda';

  @override
  String onboardingStep(int step, int total) {
    return 'Halaman $step dari $total';
  }

  @override
  String get onboarding1Title => 'Foto Anda,\nkini jadi prangko.';

  @override
  String get onboarding1Body =>
      'Ubah momen favorit menjadi kenang-kenangan kecil yang indah. Buat prangko pribadi dengan gaya khas Anda.';

  @override
  String get onboarding2Title => 'Momen kecil.\nTersimpan indah.';

  @override
  String get onboarding2Body =>
      'Buat album sendiri, atur prangko favorit, dan bangun koleksi kenangan yang layak disimpan.';

  @override
  String get onboarding3Title => 'Kenangan Anda,\nselalu milik Anda.';

  @override
  String get onboarding3Body =>
      'Prangko tetap di perangkat Anda. Cadangkan koleksi ke Google Drive dan pulihkan kapan pun perlu.';

  @override
  String get travelCollection => 'Koleksi Perjalanan';

  @override
  String get momentsAndPlaces => 'Momen & Tempat';

  @override
  String memoriesCount(String n) {
    return '$n kenangan';
  }

  @override
  String get travels => 'Perjalanan';

  @override
  String get family => 'Keluarga';

  @override
  String get moments => 'Momen';

  @override
  String get privateAlbum => 'Album Pribadi';

  @override
  String get onDevice => 'Di Perangkat';

  @override
  String get backup => 'Cadangan';

  @override
  String get restore => 'Pulihkan';

  @override
  String get storedOnDevice =>
      'Tersimpan di perangkat Anda. Dicadangkan saat Anda mau.';

  @override
  String get yourMemoryStudio => 'Studio kenangan Anda';

  @override
  String get homeTitle => 'Buat sesuatu yang berkesan.';

  @override
  String get homeSubtitle => 'Ubah foto favorit menjadi prangko koleksi.';

  @override
  String get nextMemoryAwaits => 'Kenangan berikutnya menanti.';

  @override
  String get createStamp => 'Buat Prangko';

  @override
  String get exploreTemplates => 'Jelajahi templat';

  @override
  String get findYourStyle => 'Temukan gaya Anda';

  @override
  String get seeAll => 'Lihat semua';

  @override
  String get viewAll => 'Tampilkan semua';

  @override
  String get yourCollection => 'Koleksi Anda';

  @override
  String get memoriesWillLiveHere => 'Kenangan Anda akan tinggal di sini.';

  @override
  String get createCollection => 'Buat koleksi';

  @override
  String get styleVintage => 'Vintage';

  @override
  String get styleTravel => 'Perjalanan';

  @override
  String get styleFloral => 'Bunga';

  @override
  String get styleMinimal => 'Minimalis';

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
      other: '$n prangko',
    );
    return '$_temp0';
  }

  @override
  String unsortedStampCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n prangko tanpa album',
    );
    return '$_temp0';
  }

  @override
  String albumsAndStamps(String albums, String stamps) {
    return '$albums · $stamps';
  }

  @override
  String get stampLibrary => 'Pustaka prangko';

  @override
  String get exploreTitle => 'Temukan gaya Anda.';

  @override
  String get exploreSubtitle => 'Desain indah untuk setiap kenangan kecil.';

  @override
  String get searchTemplatesHint => 'Cari gaya, tema...';

  @override
  String get searchTemplatesLabel => 'Cari gaya dan tema prangko';

  @override
  String get clearSearch => 'Hapus pencarian';

  @override
  String get filterAll => 'Semua';

  @override
  String get free => 'Gratis';

  @override
  String get filter => 'Filter';

  @override
  String get editorsPick => 'Pilihan editor';

  @override
  String get editorsPickTitle => 'Sepotong kecil dari mana-mana';

  @override
  String get editorsPickBody => 'Koleksi indah yang terinspirasi perjalanan.';

  @override
  String get exploreCollection => 'Jelajahi koleksi';

  @override
  String get exploreDesigns => 'Jelajahi desain';

  @override
  String get noStampsFound => 'Prangko tidak ditemukan.';

  @override
  String get noStampsFoundBody =>
      'Coba pencarian lain atau jelajahi gaya lain.';

  @override
  String get freshlyAdded => 'Baru ditambahkan';

  @override
  String get freshlyAddedBody => 'Desain baru untuk kenangan berikutnya.';

  @override
  String get newLabel => 'Baru';

  @override
  String get filterAndSort => 'Filter & Urutkan';

  @override
  String get format => 'Format';

  @override
  String get style => 'Gaya';

  @override
  String get sortBy => 'Urutkan';

  @override
  String get clearAll => 'Hapus Semua';

  @override
  String get apply => 'Terapkan';

  @override
  String get template => 'Templat';

  @override
  String get addToFavourites => 'Tambahkan ke favorit';

  @override
  String get removeFromFavourites => 'Hapus dari favorit';

  @override
  String get savedToFavourites => 'Disimpan ke favorit';

  @override
  String get removedFromFavourites => 'Dihapus dari favorit';

  @override
  String get shareTemplatePreview => 'Bagikan pratinjau templat';

  @override
  String get designPreview => 'Pratinjau desain';

  @override
  String get original => 'Asli';

  @override
  String get alternate => 'Alternatif';

  @override
  String get photoWillReplace => 'Foto Anda akan menggantikan gambar contoh.';

  @override
  String get specifications => 'Spesifikasi';

  @override
  String get specOrientation => 'Orientasi';

  @override
  String get specShape => 'Bentuk';

  @override
  String get specPhotoLayout => 'Tata letak foto';

  @override
  String get specDesignStyle => 'Gaya desain';

  @override
  String get specBorder => 'Tepi';

  @override
  String get whatsIncluded => 'Yang termasuk';

  @override
  String get youMightAlsoLike => 'Anda mungkin juga suka';

  @override
  String get unlockPremium => 'Buka Premium';

  @override
  String get useThisTemplate => 'Gunakan Templat Ini';

  @override
  String get exploreFreeTemplates => 'Jelajahi Templat Gratis';

  @override
  String get postmarkStudio => 'Postmark Studio';

  @override
  String get unlockAllDesigns => 'Buka semua desain prangko';

  @override
  String get unlockAllDesignsBody =>
      'Akses tanpa batas ke semua templat koleksi, tepi khas, dan edisi perjalanan pilihan.';

  @override
  String get unlockAndUse => 'Buka & Gunakan Templat Ini';

  @override
  String get planYearly => 'Tahunan';

  @override
  String get planMonthly => 'Bulanan';

  @override
  String get planWeekly => 'Mingguan';

  @override
  String pricePerYear(String price) {
    return '$price / thn';
  }

  @override
  String pricePerMonth(String price) {
    return '$price / bln';
  }

  @override
  String pricePerWeek(String price) {
    return '$price / mgg';
  }

  @override
  String designCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n desain',
    );
    return '$_temp0';
  }

  @override
  String get newStamp => 'Prangko Baru';

  @override
  String get chooseYourPhoto => 'Pilih foto Anda.';

  @override
  String get chooseYourPhotoBody =>
      'Pilih momen yang ingin Anda jadikan prangko.';

  @override
  String get yourSelectedTemplate => 'Templat pilihan Anda';

  @override
  String get change => 'Ubah';

  @override
  String get chooseFromGallery => 'Pilih dari Galeri';

  @override
  String get selectFromPhotos => 'Pilih dari foto Anda';

  @override
  String get takeAPhoto => 'Ambil Foto';

  @override
  String get captureNewMoment => 'Abadikan momen baru';

  @override
  String get recentPhotos => 'Foto terbaru';

  @override
  String get recent => 'Terbaru';

  @override
  String get albums => 'Album';

  @override
  String get photos => 'Foto';

  @override
  String get screenshots => 'Tangkapan layar';

  @override
  String get noPhotosYet => 'Belum ada foto.';

  @override
  String get noPhotosYetBody =>
      'Pilih foto dari perangkat atau abadikan momen baru.';

  @override
  String get selectedPhoto => 'Foto terpilih';

  @override
  String get removeSelectedPhoto => 'Hapus foto terpilih';

  @override
  String get photoStaysOnDevice => 'Foto Anda tetap di perangkat Anda.';

  @override
  String get photoAlbums => 'Album foto';

  @override
  String get chooseMorePhotos => 'Pilih foto lainnya';

  @override
  String photoSize(String width, String height, String format) {
    return '$width × $height · $format';
  }

  @override
  String photoCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n foto',
    );
    return '$_temp0';
  }

  @override
  String photoTile(int n) {
    return 'Foto $n';
  }

  @override
  String get closeCamera => 'Tutup kamera';

  @override
  String get flash => 'Flash';

  @override
  String get auto => 'Otomatis';

  @override
  String get on => 'Aktif';

  @override
  String get off => 'Mati';

  @override
  String get toggleGrid => 'Tampilkan atau sembunyikan kisi';

  @override
  String get moreCameraOptions => 'Opsi kamera lainnya';

  @override
  String get timer => 'Timer';

  @override
  String get grid => 'Kisi';

  @override
  String get aspectRatio => 'Rasio aspek';

  @override
  String get cameraSettings => 'Setelan Kamera';

  @override
  String get cameraAccessNeeded => 'Perlu akses kamera';

  @override
  String get cameraAccessNeededBody =>
      'Izinkan kamera untuk mengambil foto bagi prangko Anda.';

  @override
  String get tryAgain => 'Coba Lagi';

  @override
  String get useGallery => 'Pakai Galeri';

  @override
  String get openPhotoSelection => 'Buka Pilihan Foto';

  @override
  String get capturePhoto => 'Jepret foto';

  @override
  String get switchCamera => 'Ganti kamera depan atau belakang';

  @override
  String get photoMode => 'Foto';

  @override
  String get portraitMode => 'Potret';

  @override
  String get cameraFailed => 'Foto tidak dapat diambil. Coba lagi.';

  @override
  String labelValue(String label, String value) {
    return '$label: $value';
  }

  @override
  String get retake => 'Ulangi';

  @override
  String get editPhoto => 'Edit Foto';

  @override
  String get replace => 'Ganti';

  @override
  String get replacePhoto => 'Ganti Foto';

  @override
  String get takeNewPhoto => 'Ambil Foto Baru';

  @override
  String get stampShape => 'Bentuk Prangko';

  @override
  String get stampSize => 'Ukuran Prangko';

  @override
  String get shapePortrait => 'Tegak';

  @override
  String get shapeLandscape => 'Mendatar';

  @override
  String get shapeSquare => 'Persegi';

  @override
  String get shapeCircle => 'Lingkaran';

  @override
  String get sizeSmall => 'Kecil';

  @override
  String get sizeMedium => 'Sedang';

  @override
  String get sizeLarge => 'Besar';

  @override
  String sizeInMm(String width, String height) {
    return '$width×$height mm';
  }

  @override
  String get chooseAStyle => 'Pilih Gaya';

  @override
  String get seeAllTitle => 'Lihat semua';

  @override
  String get continueToEditor => 'Lanjut ke Editor';

  @override
  String get reset => 'Atur ulang';

  @override
  String get crop => 'Pangkas';

  @override
  String get rotate => 'Putar';

  @override
  String get flip => 'Balik';

  @override
  String get brightness => 'Kecerahan';

  @override
  String get contrast => 'Kontras';

  @override
  String get saturation => 'Saturasi';

  @override
  String timerSeconds(int n) {
    return '$n dtk';
  }

  @override
  String get stampSetup => 'Atur Prangko';

  @override
  String get makeItYours => 'Jadikan Milik Anda';

  @override
  String get shapeYourStamp => 'Bentuk prangko Anda.';

  @override
  String get shapeYourStampBody =>
      'Pilih format yang memberi kenangan Anda karakter sendiri.';

  @override
  String get livePreview => 'Pratinjau Langsung';

  @override
  String get chooseYourShape => 'Pilih bentuk';

  @override
  String get selectYourSize => 'Pilih ukuran';

  @override
  String get customSize => 'Ukuran khusus';

  @override
  String get sizeSmallHint => 'Ringkas';

  @override
  String get sizeMediumHint => 'Disarankan';

  @override
  String get sizeLargeHint => 'Lebih detail';

  @override
  String get photoFraming => 'Pembingkaian foto';

  @override
  String get adjustPhoto => 'Sesuaikan foto';

  @override
  String get adjustPhotoHint =>
      'Geser atau cubit foto untuk mengatur posisinya';

  @override
  String get done => 'Selesai';

  @override
  String get fillFrame => 'Penuhi Bingkai';

  @override
  String get fillFrameHint => 'Dari tepi ke tepi';

  @override
  String get fitPhoto => 'Paskan Foto';

  @override
  String get fitPhotoHint => 'Gambar utuh';

  @override
  String get detailShape => 'Bentuk';

  @override
  String get detailSize => 'Ukuran';

  @override
  String get detailRatio => 'Rasio';

  @override
  String get detailExport => 'Ekspor';

  @override
  String get printAndWeb => 'Cetak & Web';

  @override
  String get templateDefaultsRestored => 'Bawaan templat dipulihkan';

  @override
  String get premiumCustomDimensions => 'Dimensi Khusus Premium';

  @override
  String get customStampSize => 'Ukuran prangko khusus';

  @override
  String get lockRatio => 'Kunci rasio';

  @override
  String get width => 'Lebar';

  @override
  String get height => 'Tinggi';

  @override
  String recommendedRange(String min, String max, String unit) {
    return 'Rentang yang disarankan: $min – $max $unit.';
  }

  @override
  String widthOutOfRange(String min, String max, String unit) {
    return 'Lebar harus $min – $max $unit.';
  }

  @override
  String heightOutOfRange(String min, String max, String unit) {
    return 'Tinggi harus $min – $max $unit.';
  }

  @override
  String get applySize => 'Terapkan Ukuran';

  @override
  String get customSizeApplied => 'Ukuran khusus diterapkan';

  @override
  String get editor => 'Editor';

  @override
  String get closeEditor => 'Tutup editor';

  @override
  String get undo => 'Urungkan perubahan terakhir';

  @override
  String get redo => 'Ulangi perubahan';

  @override
  String get lightWorkspace => 'Ruang kerja terang';

  @override
  String get darkWorkspace => 'Ruang kerja gelap';

  @override
  String get moreEditorOptions => 'Opsi editor lainnya';

  @override
  String get zoomIn => 'Perbesar';

  @override
  String get zoomOut => 'Perkecil';

  @override
  String get fit => 'Paskan';

  @override
  String get layers => 'Lapisan';

  @override
  String get showGuides => 'Tampilkan panduan';

  @override
  String get hideGuides => 'Sembunyikan panduan';

  @override
  String get resetDesign => 'Atur ulang desain';

  @override
  String get saveDraft => 'Simpan Draf';

  @override
  String get saveDraftMenu => 'Simpan Draf';

  @override
  String get draftSaved => 'Draf disimpan di perangkat';

  @override
  String get selectPhotoLayer => 'Pilih lapisan foto';

  @override
  String get selectCaptionLayer => 'Edit teks keterangan';

  @override
  String get editCaption => 'Edit keterangan';

  @override
  String get toolPhoto => 'Foto';

  @override
  String get toolFrame => 'Bingkai';

  @override
  String get toolBorder => 'Tepi';

  @override
  String get toolBackground => 'Latar';

  @override
  String get toolText => 'Teks';

  @override
  String get toolElements => 'Elemen';

  @override
  String get toolEffects => 'Efek';

  @override
  String get toolLayout => 'Tata letak';

  @override
  String get photoAdjustments => 'Penyesuaian Foto';

  @override
  String get restoreOriginal => 'Pulihkan asli';

  @override
  String get photoRestored => 'Foto dipulihkan';

  @override
  String get flipHorizontal => 'Balik H';

  @override
  String get flipVertical => 'Balik V';

  @override
  String get warmth => 'Kehangatan';

  @override
  String get stampFrame => 'Bingkai Prangko';

  @override
  String get frameClassic => 'Klasik';

  @override
  String get frameMinimal => 'Minimalis';

  @override
  String get frameDouble => 'Ganda';

  @override
  String get frameOrnate => 'Berhias';

  @override
  String get perforatedBorder => 'Tepi Berlubang';

  @override
  String get edgeStyle => 'Gaya tepi';

  @override
  String get edgeClassic => 'Lubang Klasik';

  @override
  String get edgeFine => 'Lubang Halus';

  @override
  String get edgeScalloped => 'Bergelombang';

  @override
  String get edgeStraight => 'Lurus';

  @override
  String get stampPaperColour => 'Warna Kertas Prangko';

  @override
  String get artworkOnly => 'Hanya karya';

  @override
  String get paperWhite => 'Kertas putih';

  @override
  String get paperIvory => 'Kertas gading hangat';

  @override
  String get paperBlush => 'Kertas merah muda pucat';

  @override
  String get paperPeach => 'Kertas persik hangat';

  @override
  String get paperSage => 'Kertas hijau sage';

  @override
  String get paperButter => 'Kertas kuning mentega';

  @override
  String get typographyCaptions => 'Tipografi & Keterangan';

  @override
  String get cycleCaption => 'Ganti keterangan';

  @override
  String get fontSerif => 'Instrument Serif';

  @override
  String get fontSans => 'Manrope';

  @override
  String get fontItalic => 'Miring Editorial';

  @override
  String get postalDetails => 'Detail Pos & Stiker';

  @override
  String get tapToToggle => 'Ketuk untuk mengubah';

  @override
  String get postmarkSeal => 'Cap Pos';

  @override
  String get destinationBadge => 'Lencana Tujuan';

  @override
  String get botanicalPack => 'Paket Botani';

  @override
  String get photoEffects => 'Efek Foto';

  @override
  String get photoOnly => 'Hanya foto';

  @override
  String get effectNatural => 'Alami';

  @override
  String get effectWarm => 'Film Hangat';

  @override
  String get effectVintage => 'Vintage Lembut';

  @override
  String get effectMatte => 'Matte';

  @override
  String get effectBw => 'H&P';

  @override
  String get compositionLayout => 'Tata Letak Komposisi';

  @override
  String get preservesPhoto => 'Foto tetap utuh';

  @override
  String get layoutClassic => 'Prangko Klasik';

  @override
  String get layoutFull => 'Foto Penuh';

  @override
  String get layoutEditorial => 'Editorial';

  @override
  String get stampLayers => 'Lapisan prangko';

  @override
  String get layerPostmark => 'Hiasan Cap Pos';

  @override
  String get layerTitle => 'Judul & Tanggal';

  @override
  String get layerFrame => 'Bingkai Dalam';

  @override
  String get layerPhoto => 'Foto Utama';

  @override
  String get layerPaper => 'Latar Kertas';

  @override
  String showLayer(String name) {
    return 'Tampilkan $name';
  }

  @override
  String hideLayer(String name) {
    return 'Sembunyikan $name';
  }

  @override
  String styleCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n gaya',
    );
    return '$_temp0';
  }

  @override
  String get saveStamp => 'Simpan Prangko';

  @override
  String get saving => 'Menyimpan...';

  @override
  String get stampName => 'Nama prangko';

  @override
  String get stampNameHint => 'Beri nama prangko Anda';

  @override
  String get clearStampName => 'Hapus nama prangko';

  @override
  String get date => 'Tanggal';

  @override
  String get location => 'Lokasi';

  @override
  String get addLocation => 'Tambah lokasi';

  @override
  String get saveToCollection => 'Simpan ke koleksi';

  @override
  String get newCollection => 'Koleksi baru';

  @override
  String get collectionName => 'Nama koleksi';

  @override
  String get collectionNameHint => 'mis., Musim Panas 2026';

  @override
  String get createCollectionButton => 'Buat koleksi';

  @override
  String get untitledStamp => 'Prangko Tanpa Judul';

  @override
  String createdNamed(String name) {
    return '“$name” dibuat';
  }

  @override
  String savedTo(String name) {
    return 'Disimpan ke $name';
  }

  @override
  String get stampSavedLocally => 'Prangko disimpan di perangkat';

  @override
  String get stampNotSaved => 'Prangko tidak dapat disimpan. Coba lagi.';

  @override
  String get collectionNotCreated => 'Koleksi tidak dapat dibuat. Coba lagi.';

  @override
  String get myCollections => 'Koleksi Saya';

  @override
  String get createNewCollection => 'Buat koleksi baru';

  @override
  String get searchCollections => 'Cari koleksi';

  @override
  String get gridView => 'Tampilan kisi';

  @override
  String get listView => 'Tampilan daftar';

  @override
  String get sortCollections => 'Urutkan koleksi';

  @override
  String get sortRecent => 'Terbaru';

  @override
  String get sortRecentLong => 'Baru Diperbarui';

  @override
  String get sortNewest => 'Paling baru';

  @override
  String get sortAlphabetical => 'Sesuai abjad';

  @override
  String get sortAlphabeticalShort => 'A–Z';

  @override
  String get noAlbumsTitle => 'Beri rumah bagi kenangan Anda.';

  @override
  String get noAlbumsBody => 'Kelompokkan prangko favorit dalam album pribadi.';

  @override
  String noAlbumsMatch(String text) {
    return 'Tidak ada koleksi yang cocok dengan “$text”.';
  }

  @override
  String get unsorted => 'Tanpa album';

  @override
  String get unsortedBody => 'Menunggu album';

  @override
  String get organize => 'Atur';

  @override
  String collectionOptions(String name) {
    return 'Opsi koleksi $name';
  }

  @override
  String get favourited => 'Favorit';

  @override
  String get rename => 'Ganti nama';

  @override
  String get changeCover => 'Ganti sampul';

  @override
  String get favourite => 'Favoritkan';

  @override
  String get removeFavourite => 'Hapus favorit';

  @override
  String get deleteAlbum => 'Hapus album';

  @override
  String addedToFavourites(String name) {
    return '“$name” ditambahkan ke favorit';
  }

  @override
  String renamedTo(String name) {
    return 'Nama diganti menjadi “$name”';
  }

  @override
  String updatedCover(String name) {
    return 'Sampul “$name” diperbarui';
  }

  @override
  String get newCollectionTitle => 'Koleksi baru';

  @override
  String get renameCollection => 'Ganti Nama Koleksi';

  @override
  String get saveName => 'Simpan Nama';

  @override
  String get albumName => 'Nama album';

  @override
  String get albumNameHint => 'mis. Kartu Pos Musim Panas';

  @override
  String get coverPalette => 'Warna sampul';

  @override
  String get tintBlush => 'Rona merah muda';

  @override
  String get tintSage => 'Rona sage';

  @override
  String get tintButter => 'Rona mentega';

  @override
  String get tintPaper => 'Rona kertas';

  @override
  String get untitledAlbum => 'Album Tanpa Judul';

  @override
  String get changeCoverTitle => 'Ganti sampul';

  @override
  String get giveAlbumName => 'Beri nama album Anda';

  @override
  String get coverStyle => 'Gaya sampul';

  @override
  String get useYourOwnPhoto => 'Pakai foto sendiri';

  @override
  String get addDescription => 'Tambah deskripsi (opsional)';

  @override
  String get descriptionHint => 'Catatan opsional tentang album ini';

  @override
  String get coverFromGallery => 'Pilih foto dari Galeri';

  @override
  String get coverCycle => 'Ganti desain sampul bawaan';

  @override
  String get coverPhotoUpdated => 'Foto sampul diperbarui';

  @override
  String get albumNotSaved => 'Perubahan tidak dapat disimpan. Coba lagi.';

  @override
  String get coverClassic => 'Klasik';

  @override
  String get coverTravel => 'Perjalanan';

  @override
  String get coverMinimal => 'Minimalis';

  @override
  String get coverFloral => 'Bunga';

  @override
  String get coverArtistic => 'Artistik';

  @override
  String get coverVintage => 'Vintage';

  @override
  String get justNow => 'Baru saja';

  @override
  String minutesAgo(int n) {
    return '$n mnt lalu';
  }

  @override
  String hoursAgo(int n) {
    return '$n jam lalu';
  }

  @override
  String daysAgo(int n) {
    return '$n hr lalu';
  }

  @override
  String weeksAgo(int n) {
    return '$n mgg lalu';
  }

  @override
  String monthsAgo(int n) {
    return '$n bln lalu';
  }

  @override
  String yearsAgo(int n) {
    return '$n thn lalu';
  }

  @override
  String albumDeleted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Album dihapus · $n prangko dipindahkan ke Tanpa album',
      zero: 'Album dihapus',
    );
    return '$_temp0';
  }

  @override
  String get collectionMenu => 'Opsi koleksi';

  @override
  String get editCollection => 'Edit koleksi';

  @override
  String get renameCollectionTitle => 'Ganti Nama Koleksi';

  @override
  String get deleteCollection => 'Hapus koleksi';

  @override
  String get collectionCoverUpdated => 'Sampul koleksi diperbarui';

  @override
  String get albumDeletedKept => 'Album dihapus · prangko tetap di pustaka';

  @override
  String get stampsHeading => 'Prangko';

  @override
  String get sortStamps => 'Urutkan prangko';

  @override
  String get sortOldest => 'Paling lama';

  @override
  String get sortName => 'Nama';

  @override
  String get nothingCollected => 'Belum ada apa-apa di sini.';

  @override
  String get addStamp => 'Tambah Prangko';

  @override
  String stampOptions(String name) {
    return 'Opsi untuk $name';
  }

  @override
  String get edit => 'Edit';

  @override
  String get moveToAnother => 'Pindahkan ke koleksi lain';

  @override
  String get moveToCollectionMenu => 'Pindahkan ke Koleksi';

  @override
  String get moveToCollection => 'Pindahkan ke Koleksi';

  @override
  String get duplicate => 'Duplikatkan';

  @override
  String get removeFromCollection => 'Keluarkan dari koleksi';

  @override
  String get deleteStamp => 'Hapus prangko';

  @override
  String get delete => 'Hapus';

  @override
  String get deleteAlbumTitle => 'Hapus album?';

  @override
  String deleteAlbumBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          '$n prangko di dalamnya tidak dihapus, tetapi dipindahkan ke Tanpa album.',
      zero: 'Album ini tidak berisi prangko.',
    );
    return '$_temp0';
  }

  @override
  String get deleteStampTitle => 'Hapus prangko?';

  @override
  String get deleteStampBody =>
      'Prangko akan dihapus permanen dari pustaka Anda.';

  @override
  String get removeStampBody =>
      'Prangko akan dikeluarkan permanen dari pustaka Anda.';

  @override
  String duplicated(String name) {
    return '“$name” diduplikatkan';
  }

  @override
  String removedFromAlbum(String name) {
    return '“$name” dikeluarkan dari album · prangko tetap ada';
  }

  @override
  String deletedNamed(String name) {
    return '“$name” dihapus';
  }

  @override
  String get stampDeleted => 'Prangko dihapus';

  @override
  String movedTo(String name) {
    return 'Dipindahkan ke $name';
  }

  @override
  String get renameStamp => 'Ganti nama prangko';

  @override
  String get toggleFavourite => 'Ubah status favorit';

  @override
  String get stampAddedToFavourites => 'Ditambahkan ke favorit';

  @override
  String get moreOptionsMenu => 'Opsi lainnya';

  @override
  String get openFullScreen => 'Buka prangko layar penuh';

  @override
  String get closeFullScreen => 'Tutup layar penuh';

  @override
  String get zoomStamp => 'Perbesar prangko';

  @override
  String get share => 'Bagikan';

  @override
  String get shareStamp => 'Bagikan prangko';

  @override
  String get instagramStory => 'Cerita Instagram';

  @override
  String get instagramPost => 'Postingan Instagram';

  @override
  String get moreApps => 'Aplikasi lain';

  @override
  String get removeLabel => 'Hapus label POSTMARK';

  @override
  String get savedToGallery => 'Disimpan ke galeri perangkat';

  @override
  String get imageUnavailable => 'File gambar tidak tersedia';

  @override
  String get settingsTitle => 'Setelan';

  @override
  String get appearance => 'Tampilan';

  @override
  String get accentColour => 'Warna Aksen';

  @override
  String get accentCoral => 'Koral Hangat';

  @override
  String get accentLavender => 'Lavendel';

  @override
  String get accentSage => 'Sage';

  @override
  String get accentButter => 'Mentega';

  @override
  String get accentRose => 'Mawar';

  @override
  String get accentTeal => 'Hijau Kebiruan';

  @override
  String themeApplied(String name) {
    return 'Tema $name diterapkan';
  }

  @override
  String get editorAppearance => 'Tampilan Editor';

  @override
  String get editorAppearanceNote => 'Hanya berlaku untuk Editor Prangko';

  @override
  String get lightMode => 'Terang';

  @override
  String get darkMode => 'Gelap';

  @override
  String get editorSetLight => 'Editor kini mode terang';

  @override
  String get editorSetDark => 'Editor kini mode gelap';

  @override
  String get storageAndBackup => 'Penyimpanan & Cadangan';

  @override
  String get backupAndRestore => 'Cadangkan & Pulihkan';

  @override
  String get googleDrive => 'Google Drive';

  @override
  String get localStorage => 'Penyimpanan Lokal';

  @override
  String get calculating => 'Menghitung...';

  @override
  String storageUsed(String size) {
    return '$size terpakai';
  }

  @override
  String get storageRefreshed => 'Penyimpanan lokal diperbarui';

  @override
  String get preferences => 'Preferensi';

  @override
  String get hapticFeedback => 'Umpan Balik Getar';

  @override
  String get hapticsOn => 'Umpan balik getar diaktifkan';

  @override
  String get hapticsOff => 'Umpan balik getar dimatikan';

  @override
  String get exportFormat => 'Format Ekspor Bawaan';

  @override
  String exportFormatSet(String format) {
    return 'Ekspor bawaan: $format';
  }

  @override
  String get autoSaveDrafts => 'Simpan Draf Otomatis';

  @override
  String get autoSaveOn => 'Simpan draf otomatis diaktifkan';

  @override
  String get autoSaveOff => 'Simpan draf otomatis dimatikan';

  @override
  String get appLanguage => 'Bahasa Aplikasi';

  @override
  String languageSet(String name) {
    return 'Bahasa: $name';
  }

  @override
  String get postmarkPremium => 'POSTMARK Premium';

  @override
  String get managePremium => 'Kelola Premium';

  @override
  String get aboutAndSupport => 'Tentang & Dukungan';

  @override
  String get privacyPolicy => 'Kebijakan Privasi';

  @override
  String get termsOfService => 'Ketentuan Layanan';

  @override
  String get contactSupport => 'Hubungi Dukungan';

  @override
  String get ratePostmark => 'Beri Nilai POSTMARK';

  @override
  String get appVersionLabel => 'Versi Aplikasi';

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
  String get notConnected => 'Tidak terhubung';

  @override
  String get driveConnected => 'Terhubung';

  @override
  String get connectDrive => 'Hubungkan Drive';

  @override
  String get disconnect => 'Putuskan';

  @override
  String get driveNowConnected => 'Google Drive terhubung';

  @override
  String get driveNowDisconnected => 'Google Drive diputuskan';

  @override
  String get driveNotSetUp =>
      'Cadangan Google Drive belum tersedia di versi ini.';

  @override
  String get driveOffline => 'Tidak ada internet. Coba lagi saat Anda online.';

  @override
  String get driveFull => 'Google Drive Anda penuh.';

  @override
  String get driveAccessLost =>
      'Google Drive memerlukan izin Anda. Hubungkan lagi.';

  @override
  String get driveUnknown =>
      'Ada masalah dengan Google Drive. Coba lagi nanti.';

  @override
  String get appDataBackup => 'Cadangan Data Aplikasi';

  @override
  String get lastBackup => 'Terakhir';

  @override
  String get never => 'Belum pernah';

  @override
  String get backupSize => 'Ukuran';

  @override
  String get backupStatus => 'Status';

  @override
  String get notBackedUp => 'Belum dicadangkan';

  @override
  String get backupSuccess => 'Berhasil';

  @override
  String get backUpNow => 'Cadangkan Sekarang';

  @override
  String get backingUp => 'Mencadangkan...';

  @override
  String backingUpPercent(String percent) {
    return 'Mencadangkan... $percent';
  }

  @override
  String get backupFailed => 'Gagal';

  @override
  String get backupSaved => 'Cadangan disimpan ke Google Drive';

  @override
  String backupSavedWithout(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Cadangan disimpan tanpa $n prangko yang fotonya hilang',
    );
    return '$_temp0';
  }

  @override
  String get connectDriveFirst =>
      'Hubungkan Google Drive dahulu untuk mencadangkan';

  @override
  String get automaticBackup => 'Cadangan Otomatis';

  @override
  String get automaticBackupOn => 'Cadangan otomatis diaktifkan';

  @override
  String get automaticBackupOff => 'Cadangan otomatis dimatikan';

  @override
  String get frequency => 'Frekuensi';

  @override
  String get daily => 'Harian';

  @override
  String get weekly => 'Mingguan';

  @override
  String frequencySet(String name) {
    return 'Frekuensi cadangan: $name';
  }

  @override
  String get previousBackups => 'Cadangan Sebelumnya';

  @override
  String backupCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n cadangan',
    );
    return '$_temp0';
  }

  @override
  String get noBackupsYet => 'Belum ada cadangan.';

  @override
  String get backupActions => 'Tindakan cadangan';

  @override
  String get backupOptions => 'Opsi Cadangan';

  @override
  String get backupDeleted => 'Cadangan dihapus';

  @override
  String get restoreBackup => 'Pulihkan Cadangan';

  @override
  String get restoreBackupBody =>
      'Pulihkan cadangan ini? Koleksi Anda saat ini akan diganti.';

  @override
  String get restoringBackup => 'Memulihkan prangko & koleksi...';

  @override
  String get phoneFull => 'Ruang kosong di ponsel ini tidak cukup.';

  @override
  String get backupTooNew => 'Perbarui POSTMARK untuk memulihkan cadangan ini';

  @override
  String get backupDamaged =>
      'Cadangan ini rusak dan tidak dapat dipulihkan. Koleksi Anda tidak berubah.';

  @override
  String get backupBusy => 'Tunggu hingga pencadangan selesai.';

  @override
  String get backupRestored => 'Koleksi berhasil dipulihkan';

  @override
  String get closePremium => 'Tutup Premium';

  @override
  String get premiumHeadline => 'Jadikan setiap\nkenangan luar biasa.';

  @override
  String get premiumSubtitle =>
      'Buka desain eksklusif dan kebebasan berkreasi.';

  @override
  String get benefitTemplates => 'Templat Eksklusif';

  @override
  String get benefitTemplatesNote => 'Seluruh pustaka Premium.';

  @override
  String get benefitDesigns => 'Desain Lanjutan';

  @override
  String get benefitDesignsNote => 'Bingkai & tekstur khusus.';

  @override
  String get benefitFreedom => 'Kebebasan Berkreasi';

  @override
  String get benefitFreedomNote => 'Ukuran & tata letak khusus.';

  @override
  String get benefitExport => 'Ekspor Resolusi Tinggi';

  @override
  String get benefitExportNote => 'Gambar lebih besar dan tajam.';

  @override
  String get bestValue => 'Paling Hemat';

  @override
  String get yearlyAccess => 'Akses berulang tiap tahun';

  @override
  String get monthlyAccess => 'Akses berulang tiap bulan';

  @override
  String get weeklyAccess => 'Akses berulang tiap minggu';

  @override
  String get yearlyBilling =>
      'Tagihan tahunan berulang lewat Google Play. Batalkan kapan saja.';

  @override
  String get monthlyBilling =>
      'Tagihan bulanan berulang lewat Google Play. Batalkan kapan saja.';

  @override
  String get weeklyBilling =>
      'Tagihan mingguan berulang lewat Google Play. Batalkan kapan saja.';

  @override
  String openingBilling(String plan) {
    return 'Membuka pembayaran Google Play ($plan)';
  }

  @override
  String get checkingPurchases => 'Memeriksa pembelian Google Play...';

  @override
  String get restorePurchases => 'Pulihkan Pembelian';

  @override
  String get currentPlan => 'Paket saat ini';

  @override
  String get premiumWelcome => 'Selamat datang di POSTMARK Premium';

  @override
  String get premiumRestored => 'Premium Anda aktif';

  @override
  String planChanged(String plan) {
    return 'Paket Anda kini $plan';
  }

  @override
  String get alreadyYourPlan => 'Ini sudah paket Anda';

  @override
  String get haveCode => 'Punya kode?';

  @override
  String get reviewCode => 'Kode';

  @override
  String get wrongCode => 'Kode ini salah. Periksa dan coba lagi.';

  @override
  String get reviewAccessOn => 'Premium aktif (akses peninjauan)';

  @override
  String get turnOff => 'Nonaktifkan';

  @override
  String get reviewAccessOff => 'Akses peninjauan nonaktif';

  @override
  String get noPurchasesFound => 'Pembelian tidak ditemukan';

  @override
  String get purchasePending =>
      'Pembayaran Anda tertunda. Premium terbuka setelah diterima.';

  @override
  String get purchaseFailed =>
      'Pembelian tidak berhasil. Anda bisa mencoba lagi.';

  @override
  String get storeUnavailable =>
      'Google Play sedang tidak tersedia. Coba lagi nanti.';

  @override
  String get terms => 'Ketentuan';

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
    return '$name (Salinan)';
  }

  @override
  String get newAlbumTag => 'BARU';

  @override
  String get albumTagFallback => 'ALBUM';

  @override
  String sliderValue(String label, String value) {
    return '$label $value';
  }

  @override
  String get albumRecent => 'Terbaru';

  @override
  String get albumCamera => 'Kamera';

  @override
  String get albumFavourites => 'Favorit';

  @override
  String get albumDownloads => 'Unduhan';

  @override
  String get photoNotOpened => 'Foto ini tidak dapat dibuka. Coba yang lain.';

  @override
  String get noRoomForPhoto =>
      'Tidak ada ruang untuk foto ini. Kosongkan ruang dan coba lagi.';

  @override
  String get continueDraft => 'Lanjutkan draf Anda?';

  @override
  String get draftOrNew =>
      'Ada prangko yang belum selesai. Memulai yang baru akan menghapusnya.';

  @override
  String get draftOrEdit =>
      'Ada prangko yang belum selesai. Mengedit yang ini akan menghapusnya.';

  @override
  String get draftOrStartOver =>
      'Ada perubahan yang belum disimpan pada prangko ini. Memulai ulang akan menghapusnya.';

  @override
  String get startNew => 'Mulai baru';

  @override
  String get editThisOne => 'Edit yang ini';

  @override
  String get startOver => 'Mulai ulang';

  @override
  String get draftNotSaved =>
      'Draf tidak dapat disimpan. Kosongkan ruang dan coba lagi.';

  @override
  String get effectVivid => 'Cerah';

  @override
  String get effectCinema => 'Sinema';

  @override
  String get effectCoolMist => 'Kabut Sejuk';

  @override
  String get effectRose => 'Mawar';

  @override
  String get effectSepia => 'Sepia';

  @override
  String get effectDusk => 'Senja';

  @override
  String get saveChangesTitle => 'Simpan perubahan Anda?';

  @override
  String get saveChangesBody => 'Perubahan belum disimpan sebagai draf.';

  @override
  String get discard => 'Buang';

  @override
  String get madeWithPostmark => 'Dibuat dengan POSTMARK';

  @override
  String get preparingImage => 'Menyiapkan prangko Anda…';

  @override
  String get galleryRefused =>
      'Untuk menyimpan prangko, izinkan POSTMARK menambahkan foto di setelan ponsel.';

  @override
  String get noRoomForStamp =>
      'Tidak ada ruang untuk prangko ini. Kosongkan ruang dan coba lagi.';

  @override
  String get imageNotMade => 'Gambar ini tidak dapat dibuat. Coba lagi.';

  @override
  String get bookView => 'Tampilan buku';

  @override
  String get previousPage => 'Halaman sebelumnya';

  @override
  String get nextPage => 'Halaman berikutnya';

  @override
  String openingOf(String n, String total) {
    return '$n / $total';
  }

  @override
  String openingLabel(String n, String total) {
    return 'Halaman $n dari $total';
  }

  @override
  String bookPage(String n) {
    return 'Halaman $n';
  }

  @override
  String get titlePage => 'Halaman judul';

  @override
  String bookImprint(String stamps, String years) {
    return '$stamps · $years';
  }

  @override
  String yearRange(String from, String to) {
    return '$from–$to';
  }

  @override
  String get styleArtistic => 'Artistik';

  @override
  String get styleMemories => 'Kenangan';

  @override
  String get styleCute => 'Imut';

  @override
  String get styleSpecialMoments => 'Momen Spesial';

  @override
  String get styleNature => 'Alam';

  @override
  String get styleDecorative => 'Dekoratif';

  @override
  String get styleModern => 'Modern';

  @override
  String get styleWarm => 'Hangat';

  @override
  String get styleEditorial => 'Editorial';

  @override
  String get styleClean => 'Bersih';

  @override
  String get shapeRectangular => 'Persegi panjang';

  @override
  String get orientationVertical => 'Vertikal';

  @override
  String get orientationHorizontal => 'Horizontal';

  @override
  String get layoutFramed => 'Berbingkai';

  @override
  String get layoutFullFrame => 'Bingkai penuh';

  @override
  String get layoutDoubleFrame => 'Bingkai ganda';

  @override
  String get borderPerforated => 'Berlubang';

  @override
  String get featureBorder => 'Tepi Berlubang';

  @override
  String get featurePostmark => 'Hiasan Cap Pos';

  @override
  String get featureDate => 'Tanggal khusus';

  @override
  String get featureText => 'Teks dapat diedit';

  @override
  String get featurePhoto => 'Penggantian foto';

  @override
  String get featureSerif => 'Keterangan serif';

  @override
  String get featureTravelType => 'Tipografi perjalanan';

  @override
  String get featureAtelierType => 'Tipografi atelier';

  @override
  String get sortPopular => 'Populer';

  @override
  String get sortRecentlyAdded => 'Baru Ditambahkan';

  @override
  String templateCollection(String category) {
    return 'Koleksi $category';
  }

  @override
  String get aboutSundayMemories =>
      'Pagi akhir pekan yang hangat, meja kafe bermandi cahaya, dan bingkai tenang tak lekang waktu.';

  @override
  String get aboutSomewhereBeautiful =>
      'Untuk tempat, perjalanan, dan momen yang tak ingin Anda lupakan.';

  @override
  String get aboutLittleBlooms =>
      'Tangkai segar dan cahaya lembut, ditekan perlahan di atas halaman.';

  @override
  String get aboutModernMoments =>
      'Garis bersih dan ruang lapang untuk pemandangan sehari-hari yang Anda sukai.';

  @override
  String get aboutDearSummer =>
      'Hari-hari panjang, rambut asin, dan teman-teman yang membuatnya keemasan.';

  @override
  String get aboutGoldenHour =>
      'Cahaya sore lembut dengan garis tipis dan proporsi galeri.';

  @override
  String get aboutPressedLinen =>
      'Hijau tenang di atas linen lembut, untuk hari yang pelan dan sederhana.';

  @override
  String get aboutEveningToast =>
      'Meja bercahaya lilin dan gelas terangkat, tersimpan untuk tahun-tahun mendatang.';

  @override
  String get aboutWildflowerPost =>
      'Berjalan di rumput tinggi, dikirim pulang dengan cinta.';

  @override
  String get aboutSomewhereNew =>
      'Udara gunung yang jernih, jalan terbuka, dan cap pos tegas untuk perjalanan berikutnya.';

  @override
  String get aboutVintageAir =>
      'Warna pudar oleh matahari dari masa keemasan pos udara.';

  @override
  String get aboutCoastalPost =>
      'Tangga cerah, air biru, dan kartu pos dari pantai.';

  @override
  String get aboutBotanical =>
      'Halaman bunga kering untuk taman, pasar, dan buket.';

  @override
  String get aboutCleanFrame =>
      'Hanya foto Anda, garis tipis, dan banyak ruang bernapas.';

  @override
  String get aboutAtelier =>
      'Nuansa galeri dan kertas hangat untuk foto Anda yang paling memukau.';

  @override
  String get aboutKeepsake =>
      'Untuk malam-malam yang masih akan Anda ceritakan tahun depan.';

  @override
  String get linkUnavailable => 'Belum tersedia di versi ini.';

  @override
  String get linkNotOpened => 'Halaman ini tidak dapat dibuka. Coba lagi.';

  @override
  String supportAddress(String address) {
    return 'Tulis kepada kami di $address';
  }
}
