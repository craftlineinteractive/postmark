// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appTitle => 'Postmark';

  @override
  String get brandName => 'POSTMARK';

  @override
  String get cancel => 'Anuluj';

  @override
  String get save => 'Zapisz';

  @override
  String get close => 'Zamknij';

  @override
  String get back => 'Wstecz';

  @override
  String get premium => 'Premium';

  @override
  String get navHome => 'Start';

  @override
  String get navExplore => 'Odkrywaj';

  @override
  String get navCreate => 'Utwórz';

  @override
  String get navCollection => 'Kolekcja';

  @override
  String get navSettings => 'Opcje';

  @override
  String get createNewStamp => 'Utwórz nowy znaczek';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get skip => 'Pomiń';

  @override
  String get continueLabel => 'Dalej';

  @override
  String get getStarted => 'Zaczynamy';

  @override
  String get tagline => 'Niech chwile zostaną w pamięci.';

  @override
  String get preparingMemories => 'Przygotowujemy Twoje wspomnienia';

  @override
  String onboardingStep(int step, int total) {
    return 'Strona $step z $total';
  }

  @override
  String get onboarding1Title => 'Twoje zdjęcia\njako znaczki.';

  @override
  String get onboarding1Body =>
      'Zamień ulubione chwile w piękne małe pamiątki. Twórz własne znaczki w stylach, które do Ciebie pasują.';

  @override
  String get onboarding2Title => 'Małe chwile.\nPięknie zebrane.';

  @override
  String get onboarding2Body =>
      'Twórz własne albumy, porządkuj ulubione znaczki i buduj kolekcję wspomnień wartych zachowania.';

  @override
  String get onboarding3Title => 'Twoje wspomnienia,\nzawsze Twoje.';

  @override
  String get onboarding3Body =>
      'Znaczki zostają na Twoim urządzeniu. Zrób kopię kolekcji na Dysku Google i przywróć ją, kiedy zechcesz.';

  @override
  String get travelCollection => 'Kolekcja podróżna';

  @override
  String get momentsAndPlaces => 'Chwile i miejsca';

  @override
  String memoriesCount(String n) {
    return 'Wspomnienia: $n';
  }

  @override
  String get travels => 'Podróże';

  @override
  String get family => 'Rodzina';

  @override
  String get moments => 'Chwile';

  @override
  String get privateAlbum => 'Album prywatny';

  @override
  String get onDevice => 'Na urządzeniu';

  @override
  String get backup => 'Kopia';

  @override
  String get restore => 'Przywróć';

  @override
  String get storedOnDevice =>
      'Na Twoim urządzeniu. Kopia wtedy, kiedy chcesz.';

  @override
  String get yourMemoryStudio => 'Twoje studio wspomnień';

  @override
  String get homeTitle => 'Stwórz coś niezapomnianego.';

  @override
  String get homeSubtitle =>
      'Zamień ulubione zdjęcia w kolekcjonerskie znaczki.';

  @override
  String get nextMemoryAwaits => 'Następne wspomnienie czeka.';

  @override
  String get createStamp => 'Utwórz znaczek';

  @override
  String get exploreTemplates => 'Zobacz szablony';

  @override
  String get findYourStyle => 'Znajdź swój styl';

  @override
  String get seeAll => 'Zobacz';

  @override
  String get viewAll => 'Pokaż';

  @override
  String get yourCollection => 'Twoja kolekcja';

  @override
  String get memoriesWillLiveHere => 'Tu zamieszkają Twoje wspomnienia.';

  @override
  String get createCollection => 'Utwórz kolekcję';

  @override
  String get styleVintage => 'Vintage';

  @override
  String get styleTravel => 'Podróże';

  @override
  String get styleFloral => 'Kwiaty';

  @override
  String get styleMinimal => 'Minimalizm';

  @override
  String albumCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n albumu',
      many: '$n albumów',
      few: '$n albumy',
      one: '$n album',
    );
    return '$_temp0';
  }

  @override
  String stampCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n znaczka',
      many: '$n znaczków',
      few: '$n znaczki',
      one: '$n znaczek',
    );
    return '$_temp0';
  }

  @override
  String unsortedStampCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n nieprzypisanego znaczka',
      many: '$n nieprzypisanych znaczków',
      few: '$n nieprzypisane znaczki',
      one: '$n nieprzypisany znaczek',
    );
    return '$_temp0';
  }

  @override
  String albumsAndStamps(String albums, String stamps) {
    return '$albums · $stamps';
  }

  @override
  String get stampLibrary => 'Biblioteka znaczków';

  @override
  String get exploreTitle => 'Znajdź swój styl.';

  @override
  String get exploreSubtitle => 'Piękne projekty na każde małe wspomnienie.';

  @override
  String get searchTemplatesHint => 'Szukaj stylów, motywów...';

  @override
  String get searchTemplatesLabel => 'Szukaj stylów i motywów znaczków';

  @override
  String get clearSearch => 'Wyczyść wyszukiwanie';

  @override
  String get filterAll => 'Wszystkie';

  @override
  String get free => 'Darmowe';

  @override
  String get filter => 'Filtruj';

  @override
  String get editorsPick => 'Wybór redakcji';

  @override
  String get editorsPickTitle => 'Po kawałku zewsząd';

  @override
  String get editorsPickBody => 'Piękna kolekcja inspirowana podróżami.';

  @override
  String get exploreCollection => 'Zobacz kolekcję';

  @override
  String get exploreDesigns => 'Zobacz projekty';

  @override
  String get noStampsFound => 'Nie znaleziono znaczków.';

  @override
  String get noStampsFoundBody =>
      'Spróbuj innego wyszukiwania lub innego stylu.';

  @override
  String get freshlyAdded => 'Świeżo dodane';

  @override
  String get freshlyAddedBody => 'Nowe projekty na następne wspomnienie.';

  @override
  String get newLabel => 'Nowe';

  @override
  String get filterAndSort => 'Filtruj i sortuj';

  @override
  String get format => 'Format';

  @override
  String get style => 'Styl';

  @override
  String get sortBy => 'Sortuj według';

  @override
  String get clearAll => 'Wyczyść';

  @override
  String get apply => 'Zastosuj';

  @override
  String get template => 'Szablon';

  @override
  String get addToFavourites => 'Dodaj do ulubionych';

  @override
  String get removeFromFavourites => 'Usuń z ulubionych';

  @override
  String get savedToFavourites => 'Zapisano w ulubionych';

  @override
  String get removedFromFavourites => 'Usunięto z ulubionych';

  @override
  String get shareTemplatePreview => 'Udostępnij podgląd szablonu';

  @override
  String get designPreview => 'Podgląd projektu';

  @override
  String get original => 'Oryginał';

  @override
  String get alternate => 'Wariant';

  @override
  String get photoWillReplace => 'Twoje zdjęcie zastąpi przykładowy obraz.';

  @override
  String get specifications => 'Szczegóły';

  @override
  String get specOrientation => 'Orientacja';

  @override
  String get specShape => 'Kształt';

  @override
  String get specPhotoLayout => 'Układ zdjęcia';

  @override
  String get specDesignStyle => 'Styl projektu';

  @override
  String get specBorder => 'Krawędź';

  @override
  String get whatsIncluded => 'Co zawiera';

  @override
  String get youMightAlsoLike => 'Może Ci się też spodobać';

  @override
  String get unlockPremium => 'Odblokuj Premium';

  @override
  String get useThisTemplate => 'Użyj tego szablonu';

  @override
  String get exploreFreeTemplates => 'Zobacz darmowe szablony';

  @override
  String get postmarkStudio => 'Postmark Studio';

  @override
  String get unlockAllDesigns => 'Odblokuj wszystkie projekty';

  @override
  String get unlockAllDesignsBody =>
      'Nieograniczony dostęp do wszystkich szablonów, wyjątkowych krawędzi i edycji podróżnych.';

  @override
  String get unlockAndUse => 'Odblokuj i użyj szablonu';

  @override
  String get planYearly => 'Rocznie';

  @override
  String get planMonthly => 'Miesięcznie';

  @override
  String get planWeekly => 'Tygodniowo';

  @override
  String pricePerYear(String price) {
    return '$price / rok';
  }

  @override
  String pricePerMonth(String price) {
    return '$price / mies.';
  }

  @override
  String pricePerWeek(String price) {
    return '$price / tydz.';
  }

  @override
  String designCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n projektu',
      many: '$n projektów',
      few: '$n projekty',
      one: '$n projekt',
    );
    return '$_temp0';
  }

  @override
  String get newStamp => 'Nowy znaczek';

  @override
  String get chooseYourPhoto => 'Wybierz zdjęcie.';

  @override
  String get chooseYourPhotoBody =>
      'Wybierz chwilę, którą chcesz zamienić w znaczek.';

  @override
  String get yourSelectedTemplate => 'Wybrany szablon';

  @override
  String get change => 'Zmień';

  @override
  String get chooseFromGallery => 'Wybierz z galerii';

  @override
  String get selectFromPhotos => 'Wybierz ze swoich zdjęć';

  @override
  String get takeAPhoto => 'Zrób zdjęcie';

  @override
  String get captureNewMoment => 'Uchwyć nową chwilę';

  @override
  String get recentPhotos => 'Ostatnie zdjęcia';

  @override
  String get recent => 'Ostatnie';

  @override
  String get albums => 'Albumy';

  @override
  String get photos => 'Zdjęcia';

  @override
  String get screenshots => 'Zrzuty ekranu';

  @override
  String get noPhotosYet => 'Nie ma jeszcze zdjęć.';

  @override
  String get noPhotosYetBody =>
      'Wybierz zdjęcie z urządzenia lub uchwyć nową chwilę.';

  @override
  String get selectedPhoto => 'Wybrane zdjęcie';

  @override
  String get removeSelectedPhoto => 'Usuń wybrane zdjęcie';

  @override
  String get photoStaysOnDevice => 'Twoje zdjęcie zostaje na urządzeniu.';

  @override
  String get photoAlbums => 'Albumy ze zdjęciami';

  @override
  String get chooseMorePhotos => 'Wybierz więcej zdjęć';

  @override
  String photoSize(String width, String height, String format) {
    return '$width × $height · $format';
  }

  @override
  String photoCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n zdjęcia',
      many: '$n zdjęć',
      few: '$n zdjęcia',
      one: '$n zdjęcie',
    );
    return '$_temp0';
  }

  @override
  String photoTile(int n) {
    return 'Zdjęcie $n';
  }

  @override
  String get closeCamera => 'Zamknij aparat';

  @override
  String get flash => 'Lampa';

  @override
  String get auto => 'Auto';

  @override
  String get on => 'Wł.';

  @override
  String get off => 'Wył.';

  @override
  String get toggleGrid => 'Pokaż lub ukryj siatkę';

  @override
  String get moreCameraOptions => 'Więcej opcji aparatu';

  @override
  String get timer => 'Samowyzwalacz';

  @override
  String get grid => 'Siatka';

  @override
  String get aspectRatio => 'Proporcje obrazu';

  @override
  String get cameraSettings => 'Ustawienia aparatu';

  @override
  String get cameraAccessNeeded => 'Potrzebny dostęp do aparatu';

  @override
  String get cameraAccessNeededBody =>
      'Zezwól na użycie aparatu, aby zrobić zdjęcie na znaczek.';

  @override
  String get tryAgain => 'Spróbuj ponownie';

  @override
  String get useGallery => 'Użyj galerii';

  @override
  String get openPhotoSelection => 'Otwórz wybór zdjęć';

  @override
  String get capturePhoto => 'Zrób zdjęcie';

  @override
  String get switchCamera => 'Przełącz aparat przedni lub tylny';

  @override
  String get photoMode => 'Zdjęcie';

  @override
  String get portraitMode => 'Portret';

  @override
  String get cameraFailed => 'Nie udało się zrobić zdjęcia. Spróbuj ponownie.';

  @override
  String labelValue(String label, String value) {
    return '$label: $value';
  }

  @override
  String get retake => 'Powtórz';

  @override
  String get editPhoto => 'Edytuj zdjęcie';

  @override
  String get replace => 'Zamień';

  @override
  String get replacePhoto => 'Zamień zdjęcie';

  @override
  String get takeNewPhoto => 'Zrób nowe zdjęcie';

  @override
  String get stampShape => 'Kształt znaczka';

  @override
  String get stampSize => 'Rozmiar znaczka';

  @override
  String get shapePortrait => 'Pionowy';

  @override
  String get shapeLandscape => 'Poziomy';

  @override
  String get shapeSquare => 'Kwadrat';

  @override
  String get shapeCircle => 'Koło';

  @override
  String get sizeSmall => 'Mały';

  @override
  String get sizeMedium => 'Średni';

  @override
  String get sizeLarge => 'Duży';

  @override
  String sizeInMm(String width, String height) {
    return '$width×$height mm';
  }

  @override
  String get chooseAStyle => 'Wybierz styl';

  @override
  String get seeAllTitle => 'Zobacz';

  @override
  String get continueToEditor => 'Przejdź do edytora';

  @override
  String get reset => 'Resetuj';

  @override
  String get crop => 'Przytnij';

  @override
  String get rotate => 'Obróć';

  @override
  String get flip => 'Odbij';

  @override
  String get brightness => 'Jasność';

  @override
  String get contrast => 'Kontrast';

  @override
  String get saturation => 'Nasycenie';

  @override
  String timerSeconds(int n) {
    return '${n}s';
  }

  @override
  String get stampSetup => 'Format znaczka';

  @override
  String get makeItYours => 'Zrób go po swojemu';

  @override
  String get shapeYourStamp => 'Nadaj znaczkowi kształt.';

  @override
  String get shapeYourStampBody =>
      'Wybierz format, który nada wspomnieniu charakter.';

  @override
  String get livePreview => 'Podgląd na żywo';

  @override
  String get chooseYourShape => 'Wybierz kształt';

  @override
  String get selectYourSize => 'Wybierz rozmiar';

  @override
  String get customSize => 'Własny rozmiar';

  @override
  String get sizeSmallHint => 'Kompaktowy';

  @override
  String get sizeMediumHint => 'Polecany';

  @override
  String get sizeLargeHint => 'Więcej detali';

  @override
  String get photoFraming => 'Kadr zdjęcia';

  @override
  String get adjustPhoto => 'Dopasuj zdjęcie';

  @override
  String get adjustPhotoHint =>
      'Przeciągnij lub rozsuń palcami, aby ustawić zdjęcie';

  @override
  String get done => 'Gotowe';

  @override
  String get fillFrame => 'Wypełnij';

  @override
  String get fillFrameHint => 'Od krawędzi do krawędzi';

  @override
  String get fitPhoto => 'Zmieść zdjęcie';

  @override
  String get fitPhotoHint => 'Cały obraz';

  @override
  String get detailShape => 'Kształt';

  @override
  String get detailSize => 'Rozmiar';

  @override
  String get detailRatio => 'Proporcje';

  @override
  String get detailExport => 'Eksport';

  @override
  String get printAndWeb => 'Druk i internet';

  @override
  String get templateDefaultsRestored => 'Przywrócono ustawienia szablonu';

  @override
  String get premiumCustomDimensions => 'Własne wymiary Premium';

  @override
  String get customStampSize => 'Własny rozmiar znaczka';

  @override
  String get lockRatio => 'Zablokuj proporcje';

  @override
  String get width => 'Szerokość';

  @override
  String get height => 'Wysokość';

  @override
  String recommendedRange(String min, String max, String unit) {
    return 'Zalecany zakres: $min – $max $unit.';
  }

  @override
  String widthOutOfRange(String min, String max, String unit) {
    return 'Szerokość musi wynosić $min – $max $unit.';
  }

  @override
  String heightOutOfRange(String min, String max, String unit) {
    return 'Wysokość musi wynosić $min – $max $unit.';
  }

  @override
  String get applySize => 'Zastosuj rozmiar';

  @override
  String get customSizeApplied => 'Zastosowano własny rozmiar';

  @override
  String get editor => 'Edytor';

  @override
  String get closeEditor => 'Zamknij edytor';

  @override
  String get undo => 'Cofnij ostatnią zmianę';

  @override
  String get redo => 'Ponów zmianę';

  @override
  String get lightWorkspace => 'Jasny obszar roboczy';

  @override
  String get darkWorkspace => 'Ciemny obszar roboczy';

  @override
  String get moreEditorOptions => 'Więcej opcji edytora';

  @override
  String get zoomIn => 'Powiększ';

  @override
  String get zoomOut => 'Pomniejsz';

  @override
  String get fit => 'Dopasuj';

  @override
  String get layers => 'Warstwy';

  @override
  String get showGuides => 'Pokaż prowadnice';

  @override
  String get hideGuides => 'Ukryj prowadnice';

  @override
  String get resetDesign => 'Resetuj projekt';

  @override
  String get saveDraft => 'Zapisz szkic';

  @override
  String get saveDraftMenu => 'Zapisz szkic';

  @override
  String get draftSaved => 'Szkic zapisany na urządzeniu';

  @override
  String get selectPhotoLayer => 'Wybierz warstwę zdjęcia';

  @override
  String get selectCaptionLayer => 'Edytuj tekst podpisu';

  @override
  String get editCaption => 'Edytuj podpis';

  @override
  String get toolPhoto => 'Zdjęcie';

  @override
  String get toolFrame => 'Ramka';

  @override
  String get toolBorder => 'Krawędź';

  @override
  String get toolBackground => 'Tło';

  @override
  String get toolText => 'Tekst';

  @override
  String get toolElements => 'Elementy';

  @override
  String get toolEffects => 'Efekty';

  @override
  String get toolLayout => 'Układ';

  @override
  String get photoAdjustments => 'Korekta zdjęcia';

  @override
  String get restoreOriginal => 'Przywróć oryginał';

  @override
  String get photoRestored => 'Przywrócono zdjęcie';

  @override
  String get flipHorizontal => 'Odbij poz.';

  @override
  String get flipVertical => 'Odbij pion.';

  @override
  String get warmth => 'Ciepło';

  @override
  String get stampFrame => 'Ramka znaczka';

  @override
  String get frameClassic => 'Klasyczna';

  @override
  String get frameMinimal => 'Minimalna';

  @override
  String get frameDouble => 'Podwójna';

  @override
  String get frameOrnate => 'Ozdobna';

  @override
  String get perforatedBorder => 'Ząbkowana krawędź';

  @override
  String get edgeStyle => 'Styl krawędzi';

  @override
  String get edgeClassic => 'Klasyczne ząbki';

  @override
  String get edgeFine => 'Drobne ząbki';

  @override
  String get edgeScalloped => 'Falista';

  @override
  String get edgeStraight => 'Prosta';

  @override
  String get stampPaperColour => 'Kolor papieru znaczka';

  @override
  String get artworkOnly => 'Tylko grafika';

  @override
  String get paperWhite => 'Biały papier';

  @override
  String get paperIvory => 'Papier w ciepłej kości słoniowej';

  @override
  String get paperBlush => 'Papier bladoróżowy';

  @override
  String get paperPeach => 'Papier brzoskwiniowy';

  @override
  String get paperSage => 'Papier szałwiowy';

  @override
  String get paperButter => 'Papier maślany';

  @override
  String get typographyCaptions => 'Typografia i podpisy';

  @override
  String get cycleCaption => 'Zmień podpis';

  @override
  String get fontSerif => 'Instrument Serif';

  @override
  String get fontSans => 'Manrope';

  @override
  String get fontItalic => 'Kursywa redakcyjna';

  @override
  String get postalDetails => 'Detale pocztowe i naklejki';

  @override
  String get tapToToggle => 'Dotknij, aby przełączyć';

  @override
  String get postmarkSeal => 'Stempel pocztowy';

  @override
  String get destinationBadge => 'Odznaka miejsca';

  @override
  String get botanicalPack => 'Zestaw botaniczny';

  @override
  String get photoEffects => 'Efekty zdjęcia';

  @override
  String get photoOnly => 'Tylko zdjęcie';

  @override
  String get effectNatural => 'Naturalny';

  @override
  String get effectWarm => 'Ciepły film';

  @override
  String get effectVintage => 'Miękki vintage';

  @override
  String get effectMatte => 'Matowy';

  @override
  String get effectBw => 'Cz.-b.';

  @override
  String get compositionLayout => 'Kompozycja';

  @override
  String get preservesPhoto => 'Zachowuje zdjęcie';

  @override
  String get layoutClassic => 'Klasyczny znaczek';

  @override
  String get layoutFull => 'Pełne zdjęcie';

  @override
  String get layoutEditorial => 'Magazynowy';

  @override
  String get stampLayers => 'Warstwy znaczka';

  @override
  String get layerPostmark => 'Ozdoba ze stempla';

  @override
  String get layerTitle => 'Tytuł i data';

  @override
  String get layerFrame => 'Ramka wewnętrzna';

  @override
  String get layerPhoto => 'Główne zdjęcie';

  @override
  String get layerPaper => 'Tło papierowe';

  @override
  String showLayer(String name) {
    return 'Pokaż: $name';
  }

  @override
  String hideLayer(String name) {
    return 'Ukryj: $name';
  }

  @override
  String styleCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n stylu',
      many: '$n stylów',
      few: '$n style',
      one: '$n styl',
    );
    return '$_temp0';
  }

  @override
  String get saveStamp => 'Zapisz znaczek';

  @override
  String get saving => 'Zapisywanie...';

  @override
  String get stampName => 'Nazwa znaczka';

  @override
  String get stampNameHint => 'Nadaj znaczkowi nazwę';

  @override
  String get clearStampName => 'Wyczyść nazwę znaczka';

  @override
  String get date => 'Data';

  @override
  String get location => 'Miejsce';

  @override
  String get addLocation => 'Dodaj miejsce';

  @override
  String get saveToCollection => 'Zapisz w kolekcji';

  @override
  String get newCollection => 'Nowa kolekcja';

  @override
  String get collectionName => 'Nazwa kolekcji';

  @override
  String get collectionNameHint => 'np. Lato 2026';

  @override
  String get createCollectionButton => 'Utwórz kolekcję';

  @override
  String get untitledStamp => 'Znaczek bez nazwy';

  @override
  String createdNamed(String name) {
    return 'Utworzono „$name”';
  }

  @override
  String savedTo(String name) {
    return 'Zapisano w: $name';
  }

  @override
  String get stampSavedLocally => 'Znaczek zapisany na urządzeniu';

  @override
  String get stampNotSaved =>
      'Nie udało się zapisać znaczka. Spróbuj ponownie.';

  @override
  String get collectionNotCreated =>
      'Nie udało się utworzyć kolekcji. Spróbuj ponownie.';

  @override
  String get myCollections => 'Moje kolekcje';

  @override
  String get createNewCollection => 'Utwórz nową kolekcję';

  @override
  String get searchCollections => 'Szukaj w kolekcjach';

  @override
  String get gridView => 'Widok siatki';

  @override
  String get listView => 'Widok listy';

  @override
  String get sortCollections => 'Sortuj kolekcje';

  @override
  String get sortRecent => 'Ostatnie';

  @override
  String get sortRecentLong => 'Ostatnio zmienione';

  @override
  String get sortNewest => 'Najnowsze';

  @override
  String get sortAlphabetical => 'Alfabetycznie';

  @override
  String get sortAlphabeticalShort => 'A–Z';

  @override
  String get noAlbumsTitle => 'Daj wspomnieniom dom.';

  @override
  String get noAlbumsBody => 'Zbierz ulubione znaczki w osobistych albumach.';

  @override
  String noAlbumsMatch(String text) {
    return 'Żadna kolekcja nie pasuje do „$text”.';
  }

  @override
  String get unsorted => 'Bez albumu';

  @override
  String get unsortedBody => 'Czeka na album';

  @override
  String get organize => 'Uporządkuj';

  @override
  String collectionOptions(String name) {
    return 'Opcje kolekcji $name';
  }

  @override
  String get favourited => 'Ulubione';

  @override
  String get rename => 'Zmień nazwę';

  @override
  String get changeCover => 'Zmień okładkę';

  @override
  String get favourite => 'Do ulubionych';

  @override
  String get removeFavourite => 'Usuń ulubione';

  @override
  String get deleteAlbum => 'Usuń album';

  @override
  String addedToFavourites(String name) {
    return 'Dodano „$name” do ulubionych';
  }

  @override
  String renamedTo(String name) {
    return 'Zmieniono nazwę na „$name”';
  }

  @override
  String updatedCover(String name) {
    return 'Zmieniono okładkę „$name”';
  }

  @override
  String get newCollectionTitle => 'Nowa kolekcja';

  @override
  String get renameCollection => 'Zmień nazwę kolekcji';

  @override
  String get saveName => 'Zapisz nazwę';

  @override
  String get albumName => 'Nazwa albumu';

  @override
  String get albumNameHint => 'np. Letnie pocztówki';

  @override
  String get coverPalette => 'Kolory okładki';

  @override
  String get tintBlush => 'Odcień różu';

  @override
  String get tintSage => 'Odcień szałwii';

  @override
  String get tintButter => 'Odcień masła';

  @override
  String get tintPaper => 'Odcień papieru';

  @override
  String get untitledAlbum => 'Album bez nazwy';

  @override
  String get changeCoverTitle => 'Zmień okładkę';

  @override
  String get giveAlbumName => 'Nadaj albumowi nazwę';

  @override
  String get coverStyle => 'Styl okładki';

  @override
  String get useYourOwnPhoto => 'Użyj własnego zdjęcia';

  @override
  String get addDescription => 'Dodaj opis (opcjonalnie)';

  @override
  String get descriptionHint => 'Opcjonalna notatka o albumie';

  @override
  String get coverFromGallery => 'Wybierz zdjęcie z galerii';

  @override
  String get coverCycle => 'Zmień wbudowaną okładkę';

  @override
  String get coverPhotoUpdated => 'Zmieniono zdjęcie okładki';

  @override
  String get albumNotSaved => 'Nie udało się zapisać zmiany. Spróbuj ponownie.';

  @override
  String get coverClassic => 'Klasyczny';

  @override
  String get coverTravel => 'Podróże';

  @override
  String get coverMinimal => 'Minimalizm';

  @override
  String get coverFloral => 'Kwiaty';

  @override
  String get coverArtistic => 'Artystyczny';

  @override
  String get coverVintage => 'Vintage';

  @override
  String get justNow => 'Przed chwilą';

  @override
  String minutesAgo(int n) {
    return '$n min temu';
  }

  @override
  String hoursAgo(int n) {
    return '$n godz. temu';
  }

  @override
  String daysAgo(int n) {
    return '$n d. temu';
  }

  @override
  String weeksAgo(int n) {
    return '$n tyg. temu';
  }

  @override
  String monthsAgo(int n) {
    return '$n mies. temu';
  }

  @override
  String yearsAgo(int n) {
    return '$n l. temu';
  }

  @override
  String albumDeleted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Usunięto album · $n znaczka przeniesione do Bez albumu',
      many: 'Usunięto album · $n znaczków przeniesionych do Bez albumu',
      few: 'Usunięto album · $n znaczki przeniesione do Bez albumu',
      one: 'Usunięto album · $n znaczek przeniesiony do Bez albumu',
      zero: 'Usunięto album',
    );
    return '$_temp0';
  }

  @override
  String get collectionMenu => 'Opcje kolekcji';

  @override
  String get editCollection => 'Edytuj kolekcję';

  @override
  String get renameCollectionTitle => 'Zmień nazwę kolekcji';

  @override
  String get deleteCollection => 'Usuń kolekcję';

  @override
  String get collectionCoverUpdated => 'Zmieniono okładkę kolekcji';

  @override
  String get albumDeletedKept => 'Usunięto album · znaczki zachowane';

  @override
  String get stampsHeading => 'Znaczki';

  @override
  String get sortStamps => 'Sortuj znaczki';

  @override
  String get sortOldest => 'Najstarsze';

  @override
  String get sortName => 'Nazwa';

  @override
  String get nothingCollected => 'Jeszcze nic tu nie ma.';

  @override
  String get addStamp => 'Dodaj znaczek';

  @override
  String stampOptions(String name) {
    return 'Opcje: $name';
  }

  @override
  String get edit => 'Edytuj';

  @override
  String get moveToAnother => 'Przenieś do innej kolekcji';

  @override
  String get moveToCollectionMenu => 'Przenieś do kolekcji';

  @override
  String get moveToCollection => 'Przenieś do kolekcji';

  @override
  String get duplicate => 'Duplikuj';

  @override
  String get removeFromCollection => 'Usuń z kolekcji';

  @override
  String get deleteStamp => 'Usuń znaczek';

  @override
  String get delete => 'Usuń';

  @override
  String get deleteAlbumTitle => 'Usunąć album?';

  @override
  String deleteAlbumBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          '$n znaczka z tego albumu nie zostanie usunięte, tylko przeniesione do Bez albumu.',
      many:
          '$n znaczków z tego albumu nie zostanie usuniętych, tylko przeniesionych do Bez albumu.',
      few:
          '$n znaczki z tego albumu nie zostaną usunięte, tylko przeniesione do Bez albumu.',
      one:
          '$n znaczek z tego albumu nie zostanie usunięty, tylko przeniesiony do Bez albumu.',
      zero: 'W tym albumie nie ma znaczków.',
    );
    return '$_temp0';
  }

  @override
  String get deleteStampTitle => 'Usunąć znaczek?';

  @override
  String get deleteStampBody =>
      'Znaczek zostanie trwale usunięty z Twojej biblioteki.';

  @override
  String get removeStampBody => 'Znaczek na stałe zniknie z Twojej biblioteki.';

  @override
  String duplicated(String name) {
    return 'Zduplikowano „$name”';
  }

  @override
  String removedFromAlbum(String name) {
    return 'Usunięto „$name” z albumu · znaczek zachowany';
  }

  @override
  String deletedNamed(String name) {
    return 'Usunięto „$name”';
  }

  @override
  String get stampDeleted => 'Usunięto znaczek';

  @override
  String movedTo(String name) {
    return 'Przeniesiono do: $name';
  }

  @override
  String get renameStamp => 'Zmień nazwę znaczka';

  @override
  String get toggleFavourite => 'Dodaj lub usuń z ulubionych';

  @override
  String get stampAddedToFavourites => 'Dodano do ulubionych';

  @override
  String get moreOptionsMenu => 'Więcej opcji';

  @override
  String get openFullScreen => 'Otwórz podgląd pełnoekranowy';

  @override
  String get closeFullScreen => 'Zamknij podgląd pełnoekranowy';

  @override
  String get zoomStamp => 'Powiększ znaczek';

  @override
  String get share => 'Udostępnij';

  @override
  String get shareStamp => 'Udostępnij znaczek';

  @override
  String get instagramStory => 'Relacja na Instagramie';

  @override
  String get instagramPost => 'Post na Instagramie';

  @override
  String get moreApps => 'Więcej aplikacji';

  @override
  String get removeLabel => 'Usuń podpis POSTMARK';

  @override
  String get savedToGallery => 'Zapisano w galerii';

  @override
  String get imageUnavailable => 'Plik obrazu niedostępny';

  @override
  String get settingsTitle => 'Ustawienia';

  @override
  String get appearance => 'Wygląd';

  @override
  String get accentColour => 'Kolor akcentu';

  @override
  String get accentCoral => 'Ciepły koral';

  @override
  String get accentLavender => 'Lawenda';

  @override
  String get accentSage => 'Szałwia';

  @override
  String get accentButter => 'Maślany';

  @override
  String get accentRose => 'Róż';

  @override
  String get accentTeal => 'Morski';

  @override
  String themeApplied(String name) {
    return 'Zastosowano motyw $name';
  }

  @override
  String get editorAppearance => 'Wygląd edytora';

  @override
  String get editorAppearanceNote => 'Dotyczy tylko edytora znaczków';

  @override
  String get lightMode => 'Jasny';

  @override
  String get darkMode => 'Ciemny';

  @override
  String get editorSetLight => 'Edytor w trybie jasnym';

  @override
  String get editorSetDark => 'Edytor w trybie ciemnym';

  @override
  String get storageAndBackup => 'Pamięć i kopia';

  @override
  String get backupAndRestore => 'Kopia i przywracanie';

  @override
  String get googleDrive => 'Dysk Google';

  @override
  String get localStorage => 'Pamięć lokalna';

  @override
  String get calculating => 'Obliczanie...';

  @override
  String storageUsed(String size) {
    return 'Zajęte: $size';
  }

  @override
  String get storageRefreshed => 'Odświeżono pamięć lokalną';

  @override
  String get preferences => 'Preferencje';

  @override
  String get hapticFeedback => 'Wibracje dotykowe';

  @override
  String get hapticsOn => 'Wibracje włączone';

  @override
  String get hapticsOff => 'Wibracje wyłączone';

  @override
  String get exportFormat => 'Domyślny format eksportu';

  @override
  String exportFormatSet(String format) {
    return 'Domyślny eksport: $format';
  }

  @override
  String get autoSaveDrafts => 'Autozapis szkiców';

  @override
  String get autoSaveOn => 'Autozapis szkiców włączony';

  @override
  String get autoSaveOff => 'Autozapis szkiców wyłączony';

  @override
  String get appLanguage => 'Język aplikacji';

  @override
  String languageSet(String name) {
    return 'Język: $name';
  }

  @override
  String get postmarkPremium => 'POSTMARK Premium';

  @override
  String get managePremium => 'Zarządzaj Premium';

  @override
  String get aboutAndSupport => 'Informacje i pomoc';

  @override
  String get privacyPolicy => 'Polityka prywatności';

  @override
  String get termsOfService => 'Warunki korzystania';

  @override
  String get contactSupport => 'Kontakt z pomocą';

  @override
  String get ratePostmark => 'Oceń POSTMARK';

  @override
  String get appVersionLabel => 'Wersja aplikacji';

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
  String get notConnected => 'Niepołączono';

  @override
  String get driveConnected => 'Połączono';

  @override
  String get connectDrive => 'Połącz Dysk';

  @override
  String get disconnect => 'Rozłącz';

  @override
  String get driveNowConnected => 'Połączono z Dyskiem Google';

  @override
  String get driveNowDisconnected => 'Rozłączono Dysk Google';

  @override
  String get driveNotSetUp =>
      'Kopia na Dysku Google nie jest jeszcze dostępna w tej wersji.';

  @override
  String get driveOffline =>
      'Brak internetu. Spróbuj ponownie, gdy będziesz online.';

  @override
  String get driveFull => 'Twój Dysk Google jest pełny.';

  @override
  String get driveAccessLost =>
      'Dysk Google wymaga Twojej zgody. Połącz go ponownie.';

  @override
  String get driveUnknown =>
      'Coś poszło nie tak z Dyskiem Google. Spróbuj później.';

  @override
  String get appDataBackup => 'Kopia danych aplikacji';

  @override
  String get lastBackup => 'Ostatnia';

  @override
  String get never => 'Nigdy';

  @override
  String get backupSize => 'Rozmiar';

  @override
  String get backupStatus => 'Stan';

  @override
  String get notBackedUp => 'Brak kopii';

  @override
  String get backupSuccess => 'Udana';

  @override
  String get backUpNow => 'Utwórz kopię teraz';

  @override
  String get backingUp => 'Tworzenie kopii...';

  @override
  String backingUpPercent(String percent) {
    return 'Tworzenie kopii... $percent';
  }

  @override
  String get backupFailed => 'Nieudana';

  @override
  String get backupSaved => 'Kopia zapisana na Dysku Google';

  @override
  String backupSavedWithout(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Kopia bez $n znaczka, któremu brakuje zdjęcia',
      many: 'Kopia bez $n znaczków, którym brakuje zdjęć',
      few: 'Kopia bez $n znaczków, którym brakuje zdjęć',
      one: 'Kopia bez $n znaczka, któremu brakuje zdjęcia',
    );
    return '$_temp0';
  }

  @override
  String get connectDriveFirst =>
      'Najpierw połącz Dysk Google, aby utworzyć kopię';

  @override
  String get automaticBackup => 'Automatyczna kopia';

  @override
  String get automaticBackupOn => 'Automatyczna kopia włączona';

  @override
  String get automaticBackupOff => 'Automatyczna kopia wyłączona';

  @override
  String get frequency => 'Częstotliwość';

  @override
  String get daily => 'Codziennie';

  @override
  String get weekly => 'Co tydzień';

  @override
  String frequencySet(String name) {
    return 'Częstotliwość kopii: $name';
  }

  @override
  String get previousBackups => 'Poprzednie kopie';

  @override
  String backupCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kopii',
      many: '$n kopii',
      few: '$n kopie',
      one: '$n kopia',
    );
    return '$_temp0';
  }

  @override
  String get noBackupsYet => 'Nie ma jeszcze kopii.';

  @override
  String get backupActions => 'Działania na kopii';

  @override
  String get backupOptions => 'Opcje kopii';

  @override
  String get backupDeleted => 'Usunięto kopię';

  @override
  String get restoreBackup => 'Przywróć kopię';

  @override
  String get restoreBackupBody =>
      'Przywrócić tę kopię? Obecna kolekcja zostanie zastąpiona.';

  @override
  String get restoringBackup => 'Przywracanie znaczków i kolekcji...';

  @override
  String get phoneFull => 'Na tym telefonie brakuje wolnego miejsca.';

  @override
  String get backupTooNew => 'Zaktualizuj POSTMARK, aby przywrócić tę kopię';

  @override
  String get backupDamaged =>
      'Ta kopia jest uszkodzona i nie można jej przywrócić. Twoja kolekcja się nie zmieniła.';

  @override
  String get backupBusy => 'Poczekaj, aż kopia będzie gotowa.';

  @override
  String get backupRestored => 'Przywrócono kolekcję';

  @override
  String get closePremium => 'Zamknij Premium';

  @override
  String get premiumHeadline => 'Niech każde wspomnienie\nbędzie wyjątkowe.';

  @override
  String get premiumSubtitle =>
      'Odblokuj ekskluzywne projekty i więcej swobody twórczej.';

  @override
  String get benefitTemplates => 'Ekskluzywne szablony';

  @override
  String get benefitTemplatesNote => 'Cała biblioteka Premium.';

  @override
  String get benefitDesigns => 'Projekty specjalne';

  @override
  String get benefitDesignsNote => 'Wyjątkowe ramki i tekstury.';

  @override
  String get benefitFreedom => 'Swoboda twórcza';

  @override
  String get benefitFreedomNote => 'Własne rozmiary i układy.';

  @override
  String get benefitExport => 'Eksport w wysokiej jakości';

  @override
  String get benefitExportNote => 'Większe, ostrzejsze obrazy.';

  @override
  String get bestValue => 'Najkorzystniej';

  @override
  String get yearlyAccess => 'Dostęp odnawiany co rok';

  @override
  String get monthlyAccess => 'Dostęp odnawiany co miesiąc';

  @override
  String get weeklyAccess => 'Dostęp odnawiany co tydzień';

  @override
  String get yearlyBilling =>
      'Płatność co rok przez Google Play. Anuluj w dowolnej chwili.';

  @override
  String get monthlyBilling =>
      'Płatność co miesiąc przez Google Play. Anuluj w dowolnej chwili.';

  @override
  String get weeklyBilling =>
      'Płatność co tydzień przez Google Play. Anuluj w dowolnej chwili.';

  @override
  String openingBilling(String plan) {
    return 'Otwieranie płatności Google Play ($plan)';
  }

  @override
  String get checkingPurchases => 'Sprawdzanie zakupów w Google Play...';

  @override
  String get restorePurchases => 'Przywróć zakupy';

  @override
  String get currentPlan => 'Obecny plan';

  @override
  String get premiumWelcome => 'Witaj w POSTMARK Premium';

  @override
  String get premiumRestored => 'Twoje Premium jest aktywne';

  @override
  String planChanged(String plan) {
    return 'Twój plan to teraz: $plan';
  }

  @override
  String get alreadyYourPlan => 'To już jest Twój plan';

  @override
  String get haveCode => 'Masz kod?';

  @override
  String get reviewCode => 'Kod';

  @override
  String get wrongCode =>
      'Ten kod jest nieprawidłowy. Sprawdź go i spróbuj ponownie.';

  @override
  String get reviewAccessOn => 'Premium jest włączone (dostęp do weryfikacji)';

  @override
  String get turnOff => 'Wyłącz';

  @override
  String get reviewAccessOff => 'Dostęp do weryfikacji jest wyłączony';

  @override
  String get noPurchasesFound => 'Nie znaleziono zakupów';

  @override
  String get purchasePending =>
      'Płatność jest w toku. Premium odblokuje się, gdy dotrze.';

  @override
  String get purchaseFailed =>
      'Zakup się nie powiódł. Możesz spróbować ponownie.';

  @override
  String get storeUnavailable =>
      'Google Play jest teraz niedostępne. Spróbuj później.';

  @override
  String get terms => 'Warunki';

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
    return '$name (kopia)';
  }

  @override
  String get newAlbumTag => 'NOWY';

  @override
  String get albumTagFallback => 'ALBUM';

  @override
  String sliderValue(String label, String value) {
    return '$label $value';
  }

  @override
  String get albumRecent => 'Ostatnie';

  @override
  String get albumCamera => 'Aparat';

  @override
  String get albumFavourites => 'Ulubione';

  @override
  String get albumDownloads => 'Pobrane';

  @override
  String get photoNotOpened =>
      'Nie można otworzyć tego zdjęcia. Spróbuj innego.';

  @override
  String get noRoomForPhoto =>
      'Nie ma miejsca na to zdjęcie. Zwolnij miejsce i spróbuj ponownie.';

  @override
  String get continueDraft => 'Kontynuować szkic?';

  @override
  String get draftOrNew =>
      'Masz niedokończony znaczek. Rozpoczęcie nowego go usunie.';

  @override
  String get draftOrEdit =>
      'Masz niedokończony znaczek. Edycja tego go usunie.';

  @override
  String get draftOrStartOver =>
      'Ten znaczek ma niezapisane zmiany. Rozpoczęcie od nowa je usunie.';

  @override
  String get startNew => 'Zacznij nowy';

  @override
  String get editThisOne => 'Edytuj ten';

  @override
  String get startOver => 'Zacznij od nowa';

  @override
  String get draftNotSaved =>
      'Nie udało się zapisać szkicu. Zwolnij miejsce i spróbuj ponownie.';

  @override
  String get effectVivid => 'Żywy';

  @override
  String get effectCinema => 'Kino';

  @override
  String get effectCoolMist => 'Chłodna mgła';

  @override
  String get effectRose => 'Róż';

  @override
  String get effectSepia => 'Sepia';

  @override
  String get effectDusk => 'Zmierzch';

  @override
  String get saveChangesTitle => 'Zapisać zmiany?';

  @override
  String get saveChangesBody => 'Nie są jeszcze zapisane w szkicu.';

  @override
  String get discard => 'Odrzuć';

  @override
  String get madeWithPostmark => 'Zrobione w POSTMARK';

  @override
  String get preparingImage => 'Przygotowujemy znaczek…';

  @override
  String get galleryRefused =>
      'Aby zapisywać znaczki, zezwól POSTMARK na dodawanie zdjęć w ustawieniach telefonu.';

  @override
  String get noRoomForStamp =>
      'Nie ma miejsca na ten znaczek. Zwolnij miejsce i spróbuj ponownie.';

  @override
  String get imageNotMade => 'Nie udało się utworzyć obrazu. Spróbuj ponownie.';

  @override
  String get bookView => 'Widok książki';

  @override
  String get previousPage => 'Poprzednia strona';

  @override
  String get nextPage => 'Następna strona';

  @override
  String openingOf(String n, String total) {
    return '$n / $total';
  }

  @override
  String openingLabel(String n, String total) {
    return 'Strony $n z $total';
  }

  @override
  String bookPage(String n) {
    return 'Strona $n';
  }

  @override
  String get titlePage => 'Strona tytułowa';

  @override
  String bookImprint(String stamps, String years) {
    return '$stamps · $years';
  }

  @override
  String yearRange(String from, String to) {
    return '$from–$to';
  }

  @override
  String get styleArtistic => 'Artystyczny';

  @override
  String get styleMemories => 'Wspomnienia';

  @override
  String get styleCute => 'Urocze';

  @override
  String get styleSpecialMoments => 'Wyjątkowe chwile';

  @override
  String get styleNature => 'Natura';

  @override
  String get styleDecorative => 'Dekoracyjny';

  @override
  String get styleModern => 'Nowoczesny';

  @override
  String get styleWarm => 'Ciepły';

  @override
  String get styleEditorial => 'Magazynowy';

  @override
  String get styleClean => 'Czysty';

  @override
  String get shapeRectangular => 'Prostokątny';

  @override
  String get orientationVertical => 'Pionowa';

  @override
  String get orientationHorizontal => 'Pozioma';

  @override
  String get layoutFramed => 'W ramce';

  @override
  String get layoutFullFrame => 'Pełny kadr';

  @override
  String get layoutDoubleFrame => 'Podwójna ramka';

  @override
  String get borderPerforated => 'Ząbkowana';

  @override
  String get featureBorder => 'Ząbkowana krawędź';

  @override
  String get featurePostmark => 'Ozdoba ze stempla';

  @override
  String get featureDate => 'Własna data';

  @override
  String get featureText => 'Edytowalny tekst';

  @override
  String get featurePhoto => 'Wymienne zdjęcie';

  @override
  String get featureSerif => 'Podpis szeryfowy';

  @override
  String get featureTravelType => 'Typografia podróżna';

  @override
  String get featureAtelierType => 'Typografia atelier';

  @override
  String get sortPopular => 'Popularne';

  @override
  String get sortRecentlyAdded => 'Ostatnio dodane';

  @override
  String templateCollection(String category) {
    return 'Kolekcja: $category';
  }

  @override
  String get aboutSundayMemories =>
      'Ciepłe weekendowe poranki, stoliki w słońcu i spokojna, ponadczasowa ramka.';

  @override
  String get aboutSomewhereBeautiful =>
      'Dla miejsc, podróży i chwil, których nie chcesz nigdy zapomnieć.';

  @override
  String get aboutLittleBlooms =>
      'Świeże łodygi i miękkie światło, delikatnie odciśnięte na stronie.';

  @override
  String get aboutModernMoments =>
      'Czyste linie i przestrzeń dla codziennych scen, które kochasz.';

  @override
  String get aboutDearSummer =>
      'Długie dni, słone włosy i przyjaciele, dzięki którym były złote.';

  @override
  String get aboutGoldenHour =>
      'Miękkie wieczorne światło, cienkie linie i proporcje jak w galerii.';

  @override
  String get aboutPressedLinen =>
      'Spokojna zieleń na miękkim lnie, na powolne i proste dni.';

  @override
  String get aboutEveningToast =>
      'Stoły w blasku świec i wzniesione kieliszki, zachowane na lata.';

  @override
  String get aboutWildflowerPost =>
      'Spacer w wysokiej trawie, wysłany do domu z miłością.';

  @override
  String get aboutSomewhereNew =>
      'Czyste górskie powietrze, otwarte drogi i wyraźne stemple na następną podróż.';

  @override
  String get aboutVintageAir =>
      'Wyblakłe w słońcu barwy ze złotych dni poczty lotniczej.';

  @override
  String get aboutCoastalPost =>
      'Jasne schody, błękitna woda i pocztówka znad brzegu.';

  @override
  String get aboutBotanical =>
      'Strona z zasuszonymi kwiatami: ogrody, targi i bukiety.';

  @override
  String get aboutCleanFrame =>
      'Tylko zdjęcie, cienka linia i mnóstwo przestrzeni.';

  @override
  String get aboutAtelier =>
      'Galeryjne tony i ciepły papier dla najmocniejszych zdjęć.';

  @override
  String get aboutKeepsake =>
      'Na wieczory, o których za rok wciąż będziecie mówić.';

  @override
  String get linkUnavailable => 'Jeszcze niedostępne w tej wersji.';

  @override
  String get linkNotOpened =>
      'Nie udało się otworzyć tej strony. Spróbuj ponownie.';

  @override
  String supportAddress(String address) {
    return 'Napisz do nas: $address';
  }
}
