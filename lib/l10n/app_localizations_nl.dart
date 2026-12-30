// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appTitle => 'Postmark';

  @override
  String get brandName => 'POSTMARK';

  @override
  String get cancel => 'Annuleren';

  @override
  String get save => 'Opslaan';

  @override
  String get close => 'Sluiten';

  @override
  String get back => 'Terug';

  @override
  String get premium => 'Premium';

  @override
  String get navHome => 'Home';

  @override
  String get navExplore => 'Ontdek';

  @override
  String get navCreate => 'Maken';

  @override
  String get navCollection => 'Collectie';

  @override
  String get navSettings => 'Opties';

  @override
  String get createNewStamp => 'Nieuwe postzegel maken';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get skip => 'Overslaan';

  @override
  String get continueLabel => 'Doorgaan';

  @override
  String get getStarted => 'Beginnen';

  @override
  String get tagline => 'Maak momenten onvergetelijk.';

  @override
  String get preparingMemories => 'Je herinneringen worden voorbereid';

  @override
  String onboardingStep(int step, int total) {
    return 'Pagina $step van $total';
  }

  @override
  String get onboarding1Title => 'Je foto’s,\nals postzegels.';

  @override
  String get onboarding1Body =>
      'Maak van je favoriete momenten mooie kleine aandenkens. Maak persoonlijke postzegels in stijlen die bij je passen.';

  @override
  String get onboarding2Title => 'Kleine momenten.\nMooi verzameld.';

  @override
  String get onboarding2Body =>
      'Maak je eigen albums, orden je favoriete postzegels en bouw een collectie vol herinneringen op.';

  @override
  String get onboarding3Title => 'Je herinneringen,\naltijd van jou.';

  @override
  String get onboarding3Body =>
      'Je postzegels blijven op je toestel. Maak een back-up in Google Drive en zet die terug wanneer je wilt.';

  @override
  String get travelCollection => 'Reiscollectie';

  @override
  String get momentsAndPlaces => 'Momenten en plekken';

  @override
  String memoriesCount(String n) {
    return '$n herinneringen';
  }

  @override
  String get travels => 'Reizen';

  @override
  String get family => 'Familie';

  @override
  String get moments => 'Momenten';

  @override
  String get privateAlbum => 'Privéalbum';

  @override
  String get onDevice => 'Op het toestel';

  @override
  String get backup => 'Back-up';

  @override
  String get restore => 'Terugzetten';

  @override
  String get storedOnDevice =>
      'Bewaard op je toestel. Back-up wanneer jij dat wilt.';

  @override
  String get yourMemoryStudio => 'Je herinneringenstudio';

  @override
  String get homeTitle => 'Maak iets onvergetelijks.';

  @override
  String get homeSubtitle =>
      'Maak van favoriete foto’s postzegels om te verzamelen.';

  @override
  String get nextMemoryAwaits => 'Je volgende herinnering wacht.';

  @override
  String get createStamp => 'Postzegel maken';

  @override
  String get exploreTemplates => 'Sjablonen bekijken';

  @override
  String get findYourStyle => 'Vind je stijl';

  @override
  String get seeAll => 'Alles zien';

  @override
  String get viewAll => 'Alles tonen';

  @override
  String get yourCollection => 'Jouw collectie';

  @override
  String get memoriesWillLiveHere => 'Hier wonen straks je herinneringen.';

  @override
  String get createCollection => 'Collectie maken';

  @override
  String get styleVintage => 'Vintage';

  @override
  String get styleTravel => 'Reizen';

  @override
  String get styleFloral => 'Bloemen';

  @override
  String get styleMinimal => 'Minimaal';

  @override
  String albumCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n albums',
      one: '$n album',
    );
    return '$_temp0';
  }

  @override
  String stampCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n postzegels',
      one: '$n postzegel',
    );
    return '$_temp0';
  }

  @override
  String unsortedStampCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n losse postzegels',
      one: '$n losse postzegel',
    );
    return '$_temp0';
  }

  @override
  String albumsAndStamps(String albums, String stamps) {
    return '$albums · $stamps';
  }

  @override
  String get stampLibrary => 'De postzegelbibliotheek';

  @override
  String get exploreTitle => 'Vind je stijl.';

  @override
  String get exploreSubtitle => 'Mooie ontwerpen voor elke kleine herinnering.';

  @override
  String get searchTemplatesHint => 'Zoek stijlen, thema’s...';

  @override
  String get searchTemplatesLabel => 'Zoek postzegelstijlen en thema’s';

  @override
  String get clearSearch => 'Zoekopdracht wissen';

  @override
  String get filterAll => 'Alle';

  @override
  String get free => 'Gratis';

  @override
  String get filter => 'Filter';

  @override
  String get editorsPick => 'Onze keuze';

  @override
  String get editorsPickTitle => 'Een stukje van overal';

  @override
  String get editorsPickBody => 'Een mooie collectie, geïnspireerd op reizen.';

  @override
  String get exploreCollection => 'Collectie bekijken';

  @override
  String get exploreDesigns => 'Ontwerpen bekijken';

  @override
  String get noStampsFound => 'Geen postzegels gevonden.';

  @override
  String get noStampsFoundBody =>
      'Probeer een andere zoekopdracht of bekijk een andere stijl.';

  @override
  String get freshlyAdded => 'Net toegevoegd';

  @override
  String get freshlyAddedBody =>
      'Nieuwe ontwerpen voor je volgende herinnering.';

  @override
  String get newLabel => 'Nieuw';

  @override
  String get filterAndSort => 'Filteren en sorteren';

  @override
  String get format => 'Formaat';

  @override
  String get style => 'Stijl';

  @override
  String get sortBy => 'Sorteren op';

  @override
  String get clearAll => 'Alles wissen';

  @override
  String get apply => 'Toepassen';

  @override
  String get template => 'Sjabloon';

  @override
  String get addToFavourites => 'Toevoegen aan favorieten';

  @override
  String get removeFromFavourites => 'Verwijderen uit favorieten';

  @override
  String get savedToFavourites => 'Opgeslagen in favorieten';

  @override
  String get removedFromFavourites => 'Verwijderd uit favorieten';

  @override
  String get shareTemplatePreview => 'Voorbeeld van sjabloon delen';

  @override
  String get designPreview => 'Voorbeeld van ontwerp';

  @override
  String get original => 'Origineel';

  @override
  String get alternate => 'Alternatief';

  @override
  String get photoWillReplace => 'Je foto vervangt de voorbeeldfoto.';

  @override
  String get specifications => 'Specificaties';

  @override
  String get specOrientation => 'Richting';

  @override
  String get specShape => 'Vorm';

  @override
  String get specPhotoLayout => 'Foto-indeling';

  @override
  String get specDesignStyle => 'Ontwerpstijl';

  @override
  String get specBorder => 'Rand';

  @override
  String get whatsIncluded => 'Wat je krijgt';

  @override
  String get youMightAlsoLike => 'Dit vind je misschien ook mooi';

  @override
  String get unlockPremium => 'Premium ontgrendelen';

  @override
  String get useThisTemplate => 'Dit sjabloon gebruiken';

  @override
  String get exploreFreeTemplates => 'Gratis sjablonen bekijken';

  @override
  String get postmarkStudio => 'Postmark Studio';

  @override
  String get unlockAllDesigns => 'Ontgrendel alle ontwerpen';

  @override
  String get unlockAllDesignsBody =>
      'Onbeperkte toegang tot alle verzamelsjablonen, speciale randen en reisedities.';

  @override
  String get unlockAndUse => 'Ontgrendelen en gebruiken';

  @override
  String get planYearly => 'Per jaar';

  @override
  String get planMonthly => 'Per maand';

  @override
  String get planWeekly => 'Per week';

  @override
  String pricePerYear(String price) {
    return '$price / jaar';
  }

  @override
  String pricePerMonth(String price) {
    return '$price / mnd';
  }

  @override
  String pricePerWeek(String price) {
    return '$price / week';
  }

  @override
  String designCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ontwerpen',
      one: '$n ontwerp',
    );
    return '$_temp0';
  }

  @override
  String get newStamp => 'Nieuwe postzegel';

  @override
  String get chooseYourPhoto => 'Kies je foto.';

  @override
  String get chooseYourPhotoBody =>
      'Kies een moment waar je een postzegel van wilt maken.';

  @override
  String get yourSelectedTemplate => 'Je gekozen sjabloon';

  @override
  String get change => 'Wijzigen';

  @override
  String get chooseFromGallery => 'Kiezen uit galerij';

  @override
  String get selectFromPhotos => 'Kies uit je foto’s';

  @override
  String get takeAPhoto => 'Een foto maken';

  @override
  String get captureNewMoment => 'Leg een nieuw moment vast';

  @override
  String get recentPhotos => 'Recente foto’s';

  @override
  String get recent => 'Recent';

  @override
  String get albums => 'Albums';

  @override
  String get photos => 'Foto’s';

  @override
  String get screenshots => 'Schermafbeeldingen';

  @override
  String get noPhotosYet => 'Nog geen foto’s.';

  @override
  String get noPhotosYetBody =>
      'Kies een foto van je toestel of leg een nieuw moment vast.';

  @override
  String get selectedPhoto => 'Gekozen foto';

  @override
  String get removeSelectedPhoto => 'Gekozen foto verwijderen';

  @override
  String get photoStaysOnDevice => 'Je foto blijft op je toestel.';

  @override
  String get photoAlbums => 'Fotoalbums';

  @override
  String get chooseMorePhotos => 'Meer foto’s kiezen';

  @override
  String photoSize(String width, String height, String format) {
    return '$width × $height · $format';
  }

  @override
  String photoCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n foto’s',
      one: '$n foto',
    );
    return '$_temp0';
  }

  @override
  String photoTile(int n) {
    return 'Foto $n';
  }

  @override
  String get closeCamera => 'Camera sluiten';

  @override
  String get flash => 'Flits';

  @override
  String get auto => 'Auto';

  @override
  String get on => 'Aan';

  @override
  String get off => 'Uit';

  @override
  String get toggleGrid => 'Raster tonen of verbergen';

  @override
  String get moreCameraOptions => 'Meer camera-opties';

  @override
  String get timer => 'Timer';

  @override
  String get grid => 'Raster';

  @override
  String get aspectRatio => 'Beeldverhouding';

  @override
  String get cameraSettings => 'Camera-instellingen';

  @override
  String get cameraAccessNeeded => 'Toegang tot camera nodig';

  @override
  String get cameraAccessNeededBody =>
      'Geef toegang tot de camera om een foto voor je postzegel te maken.';

  @override
  String get tryAgain => 'Opnieuw proberen';

  @override
  String get useGallery => 'Galerij gebruiken';

  @override
  String get openPhotoSelection => 'Fotokeuze openen';

  @override
  String get capturePhoto => 'Foto maken';

  @override
  String get switchCamera => 'Wisselen tussen voor- en achtercamera';

  @override
  String get photoMode => 'Foto';

  @override
  String get portraitMode => 'Portret';

  @override
  String get cameraFailed =>
      'De foto kon niet worden gemaakt. Probeer het opnieuw.';

  @override
  String labelValue(String label, String value) {
    return '$label: $value';
  }

  @override
  String get retake => 'Opnieuw';

  @override
  String get editPhoto => 'Foto bewerken';

  @override
  String get replace => 'Vervangen';

  @override
  String get replacePhoto => 'Foto vervangen';

  @override
  String get takeNewPhoto => 'Nieuwe foto maken';

  @override
  String get stampShape => 'Vorm van de postzegel';

  @override
  String get stampSize => 'Maat van de postzegel';

  @override
  String get shapePortrait => 'Staand';

  @override
  String get shapeLandscape => 'Liggend';

  @override
  String get shapeSquare => 'Vierkant';

  @override
  String get shapeCircle => 'Cirkel';

  @override
  String get sizeSmall => 'Klein';

  @override
  String get sizeMedium => 'Middel';

  @override
  String get sizeLarge => 'Groot';

  @override
  String sizeInMm(String width, String height) {
    return '$width×$height mm';
  }

  @override
  String get chooseAStyle => 'Kies een stijl';

  @override
  String get seeAllTitle => 'Alles zien';

  @override
  String get continueToEditor => 'Verder naar de editor';

  @override
  String get reset => 'Herstellen';

  @override
  String get crop => 'Bijsnijden';

  @override
  String get rotate => 'Draaien';

  @override
  String get flip => 'Spiegelen';

  @override
  String get brightness => 'Helderheid';

  @override
  String get contrast => 'Contrast';

  @override
  String get saturation => 'Verzadiging';

  @override
  String timerSeconds(int n) {
    return '${n}s';
  }

  @override
  String get stampSetup => 'Postzegelformaat';

  @override
  String get makeItYours => 'Maak hem van jou';

  @override
  String get shapeYourStamp => 'Geef je postzegel vorm.';

  @override
  String get shapeYourStampBody =>
      'Kies een formaat dat je herinnering karakter geeft.';

  @override
  String get livePreview => 'Livevoorbeeld';

  @override
  String get chooseYourShape => 'Kies je vorm';

  @override
  String get selectYourSize => 'Kies je maat';

  @override
  String get customSize => 'Eigen maat';

  @override
  String get sizeSmallHint => 'Compact';

  @override
  String get sizeMediumHint => 'Aanbevolen';

  @override
  String get sizeLargeHint => 'Meer detail';

  @override
  String get photoFraming => 'Uitsnede van de foto';

  @override
  String get adjustPhoto => 'Foto aanpassen';

  @override
  String get adjustPhotoHint => 'Sleep de foto of knijp om hem te plaatsen';

  @override
  String get done => 'Klaar';

  @override
  String get fillFrame => 'Kader vullen';

  @override
  String get fillFrameHint => 'Van rand tot rand';

  @override
  String get fitPhoto => 'Foto passend';

  @override
  String get fitPhotoHint => 'Hele foto';

  @override
  String get detailShape => 'Vorm';

  @override
  String get detailSize => 'Maat';

  @override
  String get detailRatio => 'Verhouding';

  @override
  String get detailExport => 'Export';

  @override
  String get printAndWeb => 'Druk en web';

  @override
  String get templateDefaultsRestored => 'Standaard van sjabloon hersteld';

  @override
  String get premiumCustomDimensions => 'Eigen maten met Premium';

  @override
  String get customStampSize => 'Eigen postzegelmaat';

  @override
  String get lockRatio => 'Verhouding vast';

  @override
  String get width => 'Breedte';

  @override
  String get height => 'Hoogte';

  @override
  String recommendedRange(String min, String max, String unit) {
    return 'Aanbevolen bereik: $min – $max $unit.';
  }

  @override
  String widthOutOfRange(String min, String max, String unit) {
    return 'De breedte moet $min – $max $unit zijn.';
  }

  @override
  String heightOutOfRange(String min, String max, String unit) {
    return 'De hoogte moet $min – $max $unit zijn.';
  }

  @override
  String get applySize => 'Maat toepassen';

  @override
  String get customSizeApplied => 'Eigen maat toegepast';

  @override
  String get editor => 'Editor';

  @override
  String get closeEditor => 'Editor sluiten';

  @override
  String get undo => 'Laatste wijziging ongedaan maken';

  @override
  String get redo => 'Wijziging opnieuw doen';

  @override
  String get lightWorkspace => 'Lichte werkruimte';

  @override
  String get darkWorkspace => 'Donkere werkruimte';

  @override
  String get moreEditorOptions => 'Meer editoropties';

  @override
  String get zoomIn => 'Inzoomen';

  @override
  String get zoomOut => 'Uitzoomen';

  @override
  String get fit => 'Passend';

  @override
  String get layers => 'Lagen';

  @override
  String get showGuides => 'Hulplijnen tonen';

  @override
  String get hideGuides => 'Hulplijnen verbergen';

  @override
  String get resetDesign => 'Ontwerp herstellen';

  @override
  String get saveDraft => 'Concept opslaan';

  @override
  String get saveDraftMenu => 'Concept opslaan';

  @override
  String get draftSaved => 'Concept op je toestel opgeslagen';

  @override
  String get selectPhotoLayer => 'Fotolaag kiezen';

  @override
  String get selectCaptionLayer => 'Tekst van bijschrift bewerken';

  @override
  String get editCaption => 'Bijschrift bewerken';

  @override
  String get toolPhoto => 'Foto';

  @override
  String get toolFrame => 'Kader';

  @override
  String get toolBorder => 'Rand';

  @override
  String get toolBackground => 'Achtergrond';

  @override
  String get toolText => 'Tekst';

  @override
  String get toolElements => 'Elementen';

  @override
  String get toolEffects => 'Effecten';

  @override
  String get toolLayout => 'Indeling';

  @override
  String get photoAdjustments => 'Foto aanpassen';

  @override
  String get restoreOriginal => 'Origineel herstellen';

  @override
  String get photoRestored => 'Foto hersteld';

  @override
  String get flipHorizontal => 'Spiegel H';

  @override
  String get flipVertical => 'Spiegel V';

  @override
  String get warmth => 'Warmte';

  @override
  String get stampFrame => 'Postzegelkader';

  @override
  String get frameClassic => 'Klassiek';

  @override
  String get frameMinimal => 'Minimaal';

  @override
  String get frameDouble => 'Dubbel';

  @override
  String get frameOrnate => 'Sierlijk';

  @override
  String get perforatedBorder => 'Getande rand';

  @override
  String get edgeStyle => 'Randstijl';

  @override
  String get edgeClassic => 'Klassieke tanding';

  @override
  String get edgeFine => 'Fijne tanding';

  @override
  String get edgeScalloped => 'Geschulpt';

  @override
  String get edgeStraight => 'Recht';

  @override
  String get stampPaperColour => 'Papierkleur van de postzegel';

  @override
  String get artworkOnly => 'Alleen het ontwerp';

  @override
  String get paperWhite => 'Wit papier';

  @override
  String get paperIvory => 'Warm ivoorpapier';

  @override
  String get paperBlush => 'Lichtroze papier';

  @override
  String get paperPeach => 'Warm perzikpapier';

  @override
  String get paperSage => 'Zacht saliepapier';

  @override
  String get paperButter => 'Botergeel papier';

  @override
  String get typographyCaptions => 'Letters en bijschriften';

  @override
  String get cycleCaption => 'Ander bijschrift';

  @override
  String get fontSerif => 'Instrument Serif';

  @override
  String get fontSans => 'Manrope';

  @override
  String get fontItalic => 'Editorial cursief';

  @override
  String get postalDetails => 'Postdetails en stickers';

  @override
  String get tapToToggle => 'Tik om te wisselen';

  @override
  String get postmarkSeal => 'Poststempel';

  @override
  String get destinationBadge => 'Bestemmingsbadge';

  @override
  String get botanicalPack => 'Botanische set';

  @override
  String get photoEffects => 'Foto-effecten';

  @override
  String get photoOnly => 'Alleen de foto';

  @override
  String get effectNatural => 'Natuurlijk';

  @override
  String get effectWarm => 'Warme film';

  @override
  String get effectVintage => 'Zacht vintage';

  @override
  String get effectMatte => 'Mat';

  @override
  String get effectBw => 'Z/W';

  @override
  String get compositionLayout => 'Compositie';

  @override
  String get preservesPhoto => 'Foto blijft behouden';

  @override
  String get layoutClassic => 'Klassieke zegel';

  @override
  String get layoutFull => 'Volledige foto';

  @override
  String get layoutEditorial => 'Redactioneel';

  @override
  String get stampLayers => 'Postzegellagen';

  @override
  String get layerPostmark => 'Poststempelversiering';

  @override
  String get layerTitle => 'Titel en datum';

  @override
  String get layerFrame => 'Binnenkader';

  @override
  String get layerPhoto => 'Hoofdfoto';

  @override
  String get layerPaper => 'Papieren achtergrond';

  @override
  String showLayer(String name) {
    return '$name tonen';
  }

  @override
  String hideLayer(String name) {
    return '$name verbergen';
  }

  @override
  String styleCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n stijlen',
      one: '$n stijl',
    );
    return '$_temp0';
  }

  @override
  String get saveStamp => 'Postzegel opslaan';

  @override
  String get saving => 'Opslaan...';

  @override
  String get stampName => 'Naam van de postzegel';

  @override
  String get stampNameHint => 'Geef je postzegel een naam';

  @override
  String get clearStampName => 'Naam van postzegel wissen';

  @override
  String get date => 'Datum';

  @override
  String get location => 'Plaats';

  @override
  String get addLocation => 'Plaats toevoegen';

  @override
  String get saveToCollection => 'Opslaan in collectie';

  @override
  String get newCollection => 'Nieuwe collectie';

  @override
  String get collectionName => 'Naam van de collectie';

  @override
  String get collectionNameHint => 'bijv. Zomer 2026';

  @override
  String get createCollectionButton => 'Collectie maken';

  @override
  String get untitledStamp => 'Naamloze postzegel';

  @override
  String createdNamed(String name) {
    return '‘$name’ gemaakt';
  }

  @override
  String savedTo(String name) {
    return 'Opgeslagen in $name';
  }

  @override
  String get stampSavedLocally => 'Postzegel op je toestel opgeslagen';

  @override
  String get stampNotSaved =>
      'De postzegel kon niet worden opgeslagen. Probeer het opnieuw.';

  @override
  String get collectionNotCreated =>
      'De collectie kon niet worden gemaakt. Probeer het opnieuw.';

  @override
  String get myCollections => 'Mijn collecties';

  @override
  String get createNewCollection => 'Nieuwe collectie maken';

  @override
  String get searchCollections => 'Collecties zoeken';

  @override
  String get gridView => 'Rasterweergave';

  @override
  String get listView => 'Lijstweergave';

  @override
  String get sortCollections => 'Collecties sorteren';

  @override
  String get sortRecent => 'Recent';

  @override
  String get sortRecentLong => 'Laatst bijgewerkt';

  @override
  String get sortNewest => 'Nieuwste';

  @override
  String get sortAlphabetical => 'Alfabetisch';

  @override
  String get sortAlphabeticalShort => 'A–Z';

  @override
  String get noAlbumsTitle => 'Geef je herinneringen een thuis.';

  @override
  String get noAlbumsBody => 'Bundel je favoriete postzegels in eigen albums.';

  @override
  String noAlbumsMatch(String text) {
    return 'Geen collecties gevonden voor ‘$text’.';
  }

  @override
  String get unsorted => 'Los';

  @override
  String get unsortedBody => 'Wacht op een album';

  @override
  String get organize => 'Ordenen';

  @override
  String collectionOptions(String name) {
    return 'Opties voor collectie $name';
  }

  @override
  String get favourited => 'Favoriet';

  @override
  String get rename => 'Naam wijzigen';

  @override
  String get changeCover => 'Omslag wijzigen';

  @override
  String get favourite => 'Favoriet maken';

  @override
  String get removeFavourite => 'Favoriet verwijderen';

  @override
  String get deleteAlbum => 'Album verwijderen';

  @override
  String addedToFavourites(String name) {
    return '‘$name’ toegevoegd aan favorieten';
  }

  @override
  String renamedTo(String name) {
    return 'Nieuwe naam: ‘$name’';
  }

  @override
  String updatedCover(String name) {
    return 'Omslag van ‘$name’ bijgewerkt';
  }

  @override
  String get newCollectionTitle => 'Nieuwe collectie';

  @override
  String get renameCollection => 'Naam van collectie wijzigen';

  @override
  String get saveName => 'Naam opslaan';

  @override
  String get albumName => 'Naam van het album';

  @override
  String get albumNameHint => 'bijv. Zomerkaarten';

  @override
  String get coverPalette => 'Omslagkleuren';

  @override
  String get tintBlush => 'Roze tint';

  @override
  String get tintSage => 'Salietint';

  @override
  String get tintButter => 'Botertint';

  @override
  String get tintPaper => 'Papiertint';

  @override
  String get untitledAlbum => 'Naamloos album';

  @override
  String get changeCoverTitle => 'Omslag wijzigen';

  @override
  String get giveAlbumName => 'Geef je album een naam';

  @override
  String get coverStyle => 'Omslagstijl';

  @override
  String get useYourOwnPhoto => 'Je eigen foto gebruiken';

  @override
  String get addDescription => 'Beschrijving toevoegen (optioneel)';

  @override
  String get descriptionHint => 'Optionele notitie bij dit album';

  @override
  String get coverFromGallery => 'Kies een foto uit de galerij';

  @override
  String get coverCycle => 'Ander ingebouwd omslag';

  @override
  String get coverPhotoUpdated => 'Omslagfoto bijgewerkt';

  @override
  String get albumNotSaved =>
      'De wijziging kon niet worden opgeslagen. Probeer het opnieuw.';

  @override
  String get coverClassic => 'Klassiek';

  @override
  String get coverTravel => 'Reizen';

  @override
  String get coverMinimal => 'Minimaal';

  @override
  String get coverFloral => 'Bloemen';

  @override
  String get coverArtistic => 'Artistiek';

  @override
  String get coverVintage => 'Vintage';

  @override
  String get justNow => 'Zojuist';

  @override
  String minutesAgo(int n) {
    return '$n min geleden';
  }

  @override
  String hoursAgo(int n) {
    return '$n u geleden';
  }

  @override
  String daysAgo(int n) {
    return '$n d geleden';
  }

  @override
  String weeksAgo(int n) {
    return '$n wk geleden';
  }

  @override
  String monthsAgo(int n) {
    return '$n mnd geleden';
  }

  @override
  String yearsAgo(int n) {
    return '$n jr geleden';
  }

  @override
  String albumDeleted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Album verwijderd · $n postzegels verplaatst naar Los',
      one: 'Album verwijderd · $n postzegel verplaatst naar Los',
      zero: 'Album verwijderd',
    );
    return '$_temp0';
  }

  @override
  String get collectionMenu => 'Collectie-opties';

  @override
  String get editCollection => 'Collectie bewerken';

  @override
  String get renameCollectionTitle => 'Naam van collectie wijzigen';

  @override
  String get deleteCollection => 'Collectie verwijderen';

  @override
  String get collectionCoverUpdated => 'Omslag van collectie bijgewerkt';

  @override
  String get albumDeletedKept => 'Album verwijderd · postzegels bewaard';

  @override
  String get stampsHeading => 'Postzegels';

  @override
  String get sortStamps => 'Postzegels sorteren';

  @override
  String get sortOldest => 'Oudste';

  @override
  String get sortName => 'Naam';

  @override
  String get nothingCollected => 'Nog niets verzameld.';

  @override
  String get addStamp => 'Zegel toevoegen';

  @override
  String stampOptions(String name) {
    return 'Opties voor $name';
  }

  @override
  String get edit => 'Bewerken';

  @override
  String get moveToAnother => 'Naar andere collectie verplaatsen';

  @override
  String get moveToCollectionMenu => 'Naar collectie verplaatsen';

  @override
  String get moveToCollection => 'Naar collectie verplaatsen';

  @override
  String get duplicate => 'Dupliceren';

  @override
  String get removeFromCollection => 'Uit collectie halen';

  @override
  String get deleteStamp => 'Postzegel verwijderen';

  @override
  String get delete => 'Verwijderen';

  @override
  String get deleteAlbumTitle => 'Album verwijderen?';

  @override
  String deleteAlbumBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          'De $n postzegels erin worden niet gewist, maar verplaatst naar Los.',
      one: 'De $n postzegel erin wordt niet gewist, maar verplaatst naar Los.',
      zero: 'Dit album bevat geen postzegels.',
    );
    return '$_temp0';
  }

  @override
  String get deleteStampTitle => 'Postzegel verwijderen?';

  @override
  String get deleteStampBody =>
      'De postzegel wordt voorgoed uit je bibliotheek gewist.';

  @override
  String get removeStampBody =>
      'De postzegel wordt voorgoed uit je bibliotheek verwijderd.';

  @override
  String duplicated(String name) {
    return '‘$name’ gedupliceerd';
  }

  @override
  String removedFromAlbum(String name) {
    return '‘$name’ uit het album gehaald · postzegel bewaard';
  }

  @override
  String deletedNamed(String name) {
    return '‘$name’ verwijderd';
  }

  @override
  String get stampDeleted => 'Postzegel verwijderd';

  @override
  String movedTo(String name) {
    return 'Verplaatst naar $name';
  }

  @override
  String get renameStamp => 'Naam van postzegel wijzigen';

  @override
  String get toggleFavourite => 'Favoriet aan of uit';

  @override
  String get stampAddedToFavourites => 'Toegevoegd aan favorieten';

  @override
  String get moreOptionsMenu => 'Meer opties';

  @override
  String get openFullScreen => 'Postzegel op volledig scherm openen';

  @override
  String get closeFullScreen => 'Volledig scherm sluiten';

  @override
  String get zoomStamp => 'Zoomen op postzegel';

  @override
  String get share => 'Delen';

  @override
  String get shareStamp => 'Postzegel delen';

  @override
  String get instagramStory => 'Instagram-verhaal';

  @override
  String get instagramPost => 'Instagram-bericht';

  @override
  String get moreApps => 'Meer apps';

  @override
  String get removeLabel => 'POSTMARK-label verwijderen';

  @override
  String get savedToGallery => 'Opgeslagen in de galerij';

  @override
  String get imageUnavailable => 'Afbeelding niet beschikbaar';

  @override
  String get settingsTitle => 'Instellingen';

  @override
  String get appearance => 'Uiterlijk';

  @override
  String get accentColour => 'Accentkleur';

  @override
  String get accentCoral => 'Warm koraal';

  @override
  String get accentLavender => 'Lavendel';

  @override
  String get accentSage => 'Salie';

  @override
  String get accentButter => 'Boter';

  @override
  String get accentRose => 'Roze';

  @override
  String get accentTeal => 'Blauwgroen';

  @override
  String themeApplied(String name) {
    return 'Thema $name toegepast';
  }

  @override
  String get editorAppearance => 'Uiterlijk van de editor';

  @override
  String get editorAppearanceNote => 'Geldt alleen voor de editor';

  @override
  String get lightMode => 'Licht';

  @override
  String get darkMode => 'Donker';

  @override
  String get editorSetLight => 'Editor staat op licht';

  @override
  String get editorSetDark => 'Editor staat op donker';

  @override
  String get storageAndBackup => 'Opslag en back-up';

  @override
  String get backupAndRestore => 'Back-up en terugzetten';

  @override
  String get googleDrive => 'Google Drive';

  @override
  String get localStorage => 'Lokale opslag';

  @override
  String get calculating => 'Berekenen...';

  @override
  String storageUsed(String size) {
    return '$size gebruikt';
  }

  @override
  String get storageRefreshed => 'Lokale opslag bijgewerkt';

  @override
  String get preferences => 'Voorkeuren';

  @override
  String get hapticFeedback => 'Trilfeedback';

  @override
  String get hapticsOn => 'Trilfeedback ingeschakeld';

  @override
  String get hapticsOff => 'Trilfeedback uitgeschakeld';

  @override
  String get exportFormat => 'Standaard exportformaat';

  @override
  String exportFormatSet(String format) {
    return 'Standaardexport: $format';
  }

  @override
  String get autoSaveDrafts => 'Concepten zelf bewaren';

  @override
  String get autoSaveOn => 'Concepten worden automatisch opgeslagen';

  @override
  String get autoSaveOff => 'Concepten worden niet automatisch opgeslagen';

  @override
  String get appLanguage => 'Taal van de app';

  @override
  String languageSet(String name) {
    return 'Taal: $name';
  }

  @override
  String get postmarkPremium => 'POSTMARK Premium';

  @override
  String get managePremium => 'Premium beheren';

  @override
  String get aboutAndSupport => 'Over en hulp';

  @override
  String get privacyPolicy => 'Privacybeleid';

  @override
  String get termsOfService => 'Servicevoorwaarden';

  @override
  String get contactSupport => 'Contact opnemen';

  @override
  String get ratePostmark => 'POSTMARK beoordelen';

  @override
  String get appVersionLabel => 'App-versie';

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
  String get notConnected => 'Niet verbonden';

  @override
  String get driveConnected => 'Verbonden';

  @override
  String get connectDrive => 'Verbinden';

  @override
  String get disconnect => 'Verbreken';

  @override
  String get driveNowConnected => 'Google Drive verbonden';

  @override
  String get driveNowDisconnected => 'Google Drive losgekoppeld';

  @override
  String get driveNotSetUp =>
      'Back-up naar Google Drive is in deze versie nog niet beschikbaar.';

  @override
  String get driveOffline =>
      'Geen internetverbinding. Probeer het opnieuw als je online bent.';

  @override
  String get driveFull => 'Je Google Drive is vol.';

  @override
  String get driveAccessLost =>
      'Google Drive heeft je toestemming nodig. Verbind het opnieuw.';

  @override
  String get driveUnknown =>
      'Er ging iets mis met Google Drive. Probeer het later opnieuw.';

  @override
  String get appDataBackup => 'Back-up van appgegevens';

  @override
  String get lastBackup => 'Laatste';

  @override
  String get never => 'Nooit';

  @override
  String get backupSize => 'Maat';

  @override
  String get backupStatus => 'Status';

  @override
  String get notBackedUp => 'Geen back-up';

  @override
  String get backupSuccess => 'Gelukt';

  @override
  String get backUpNow => 'Nu back-up maken';

  @override
  String get backingUp => 'Back-up maken...';

  @override
  String backingUpPercent(String percent) {
    return 'Back-up maken... $percent';
  }

  @override
  String get backupFailed => 'Mislukt';

  @override
  String get backupSaved => 'Back-up opgeslagen in Google Drive';

  @override
  String backupSavedWithout(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Back-up gemaakt zonder $n postzegels waarvan de foto ontbreekt',
      one: 'Back-up gemaakt zonder $n postzegel waarvan de foto ontbreekt',
    );
    return '$_temp0';
  }

  @override
  String get connectDriveFirst =>
      'Verbind eerst Google Drive om een back-up te maken';

  @override
  String get automaticBackup => 'Automatische back-up';

  @override
  String get automaticBackupOn => 'Automatische back-up ingeschakeld';

  @override
  String get automaticBackupOff => 'Automatische back-up uitgeschakeld';

  @override
  String get frequency => 'Frequentie';

  @override
  String get daily => 'Dagelijks';

  @override
  String get weekly => 'Wekelijks';

  @override
  String frequencySet(String name) {
    return 'Frequentie van back-up: $name';
  }

  @override
  String get previousBackups => 'Eerdere back-ups';

  @override
  String backupCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n back-ups',
      one: '$n back-up',
    );
    return '$_temp0';
  }

  @override
  String get noBackupsYet => 'Nog geen back-ups.';

  @override
  String get backupActions => 'Acties voor back-up';

  @override
  String get backupOptions => 'Back-upopties';

  @override
  String get backupDeleted => 'Back-up verwijderd';

  @override
  String get restoreBackup => 'Back-up terugzetten';

  @override
  String get restoreBackupBody =>
      'Deze back-up terugzetten? Je huidige collectie wordt vervangen.';

  @override
  String get restoringBackup => 'Postzegels en collecties terugzetten...';

  @override
  String get phoneFull => 'Er is niet genoeg vrije ruimte op deze telefoon.';

  @override
  String get backupTooNew =>
      'Werk POSTMARK bij om deze back-up terug te zetten';

  @override
  String get backupDamaged =>
      'Deze back-up is beschadigd en kan niet worden teruggezet. Je collectie is niet veranderd.';

  @override
  String get backupBusy => 'Wacht tot de back-up klaar is.';

  @override
  String get backupRestored => 'Collectie teruggezet';

  @override
  String get closePremium => 'Premium sluiten';

  @override
  String get premiumHeadline => 'Maak elke herinnering\nbuitengewoon.';

  @override
  String get premiumSubtitle =>
      'Ontgrendel exclusieve ontwerpen en meer creatieve vrijheid.';

  @override
  String get benefitTemplates => 'Exclusieve sjablonen';

  @override
  String get benefitTemplatesNote => 'De hele Premium-bibliotheek.';

  @override
  String get benefitDesigns => 'Extra ontwerpen';

  @override
  String get benefitDesignsNote => 'Speciale kaders en texturen.';

  @override
  String get benefitFreedom => 'Creatieve vrijheid';

  @override
  String get benefitFreedomNote => 'Eigen maten en indelingen.';

  @override
  String get benefitExport => 'Export in hoge resolutie';

  @override
  String get benefitExportNote => 'Grotere, scherpere beelden.';

  @override
  String get bestValue => 'Voordeligst';

  @override
  String get yearlyAccess => 'Jaarlijks doorlopende toegang';

  @override
  String get monthlyAccess => 'Maandelijks doorlopende toegang';

  @override
  String get weeklyAccess => 'Wekelijks doorlopende toegang';

  @override
  String get yearlyBilling =>
      'Jaarlijkse betaling via Google Play. Altijd opzegbaar.';

  @override
  String get monthlyBilling =>
      'Maandelijkse betaling via Google Play. Altijd opzegbaar.';

  @override
  String get weeklyBilling =>
      'Wekelijkse betaling via Google Play. Altijd opzegbaar.';

  @override
  String openingBilling(String plan) {
    return 'Google Play wordt geopend ($plan)';
  }

  @override
  String get checkingPurchases => 'Aankopen in Google Play controleren...';

  @override
  String get restorePurchases => 'Aankopen herstellen';

  @override
  String get currentPlan => 'Huidig abonnement';

  @override
  String get premiumWelcome => 'Welkom bij POSTMARK Premium';

  @override
  String get premiumRestored => 'Je Premium is actief';

  @override
  String planChanged(String plan) {
    return 'Je abonnement is nu: $plan';
  }

  @override
  String get alreadyYourPlan => 'Dit is al je abonnement';

  @override
  String get haveCode => 'Heb je een code?';

  @override
  String get reviewCode => 'Code';

  @override
  String get wrongCode =>
      'Deze code klopt niet. Controleer hem en probeer het opnieuw.';

  @override
  String get reviewAccessOn => 'Premium staat aan (toegang voor beoordeling)';

  @override
  String get turnOff => 'Uitzetten';

  @override
  String get reviewAccessOff => 'Toegang voor beoordeling staat uit';

  @override
  String get noPurchasesFound => 'Geen aankopen gevonden';

  @override
  String get purchasePending =>
      'Je betaling is in behandeling. Premium gaat open zodra die binnen is.';

  @override
  String get purchaseFailed =>
      'De aankoop is niet gelukt. Je kunt het opnieuw proberen.';

  @override
  String get storeUnavailable =>
      'Google Play is nu niet beschikbaar. Probeer het later opnieuw.';

  @override
  String get terms => 'Voorwaarden';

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
    return '$name (kopie)';
  }

  @override
  String get newAlbumTag => 'NIEUW';

  @override
  String get albumTagFallback => 'ALBUM';

  @override
  String sliderValue(String label, String value) {
    return '$label $value';
  }

  @override
  String get albumRecent => 'Recent';

  @override
  String get albumCamera => 'Camera';

  @override
  String get albumFavourites => 'Favorieten';

  @override
  String get albumDownloads => 'Downloads';

  @override
  String get photoNotOpened =>
      'Deze foto kan niet worden geopend. Probeer een andere.';

  @override
  String get noRoomForPhoto =>
      'Er is geen ruimte voor deze foto. Maak ruimte vrij en probeer het opnieuw.';

  @override
  String get continueDraft => 'Verdergaan met je concept?';

  @override
  String get draftOrNew =>
      'Je hebt een onvoltooide postzegel. Als je een nieuwe begint, wordt die verwijderd.';

  @override
  String get draftOrEdit =>
      'Je hebt een onvoltooide postzegel. Als je deze bewerkt, wordt die verwijderd.';

  @override
  String get draftOrStartOver =>
      'Deze postzegel heeft niet-opgeslagen wijzigingen. Als je opnieuw begint, gaan ze verloren.';

  @override
  String get startNew => 'Nieuwe beginnen';

  @override
  String get editThisOne => 'Deze bewerken';

  @override
  String get startOver => 'Opnieuw beginnen';

  @override
  String get draftNotSaved =>
      'Het concept kon niet worden opgeslagen. Maak ruimte vrij en probeer het opnieuw.';

  @override
  String get effectVivid => 'Levendig';

  @override
  String get effectCinema => 'Bioscoop';

  @override
  String get effectCoolMist => 'Koele nevel';

  @override
  String get effectRose => 'Roze';

  @override
  String get effectSepia => 'Sepia';

  @override
  String get effectDusk => 'Schemering';

  @override
  String get saveChangesTitle => 'Wijzigingen opslaan?';

  @override
  String get saveChangesBody => 'Ze zijn nog niet als concept bewaard.';

  @override
  String get discard => 'Weggooien';

  @override
  String get madeWithPostmark => 'Gemaakt met POSTMARK';

  @override
  String get preparingImage => 'Je postzegel wordt voorbereid…';

  @override
  String get galleryRefused =>
      'Sta in de instellingen van je telefoon toe dat POSTMARK foto’s toevoegt om postzegels op te slaan.';

  @override
  String get noRoomForStamp =>
      'Er is geen ruimte voor deze postzegel. Maak ruimte vrij en probeer het opnieuw.';

  @override
  String get imageNotMade =>
      'De afbeelding kon niet worden gemaakt. Probeer het opnieuw.';

  @override
  String get bookView => 'Boekweergave';

  @override
  String get previousPage => 'Vorige pagina';

  @override
  String get nextPage => 'Volgende pagina';

  @override
  String openingOf(String n, String total) {
    return '$n / $total';
  }

  @override
  String openingLabel(String n, String total) {
    return 'Pagina’s $n van $total';
  }

  @override
  String bookPage(String n) {
    return 'Pagina $n';
  }

  @override
  String get titlePage => 'Titelpagina';

  @override
  String bookImprint(String stamps, String years) {
    return '$stamps · $years';
  }

  @override
  String yearRange(String from, String to) {
    return '$from–$to';
  }

  @override
  String get styleArtistic => 'Artistiek';

  @override
  String get styleMemories => 'Herinneringen';

  @override
  String get styleCute => 'Schattig';

  @override
  String get styleSpecialMoments => 'Bijzondere momenten';

  @override
  String get styleNature => 'Natuur';

  @override
  String get styleDecorative => 'Decoratief';

  @override
  String get styleModern => 'Modern';

  @override
  String get styleWarm => 'Warm';

  @override
  String get styleEditorial => 'Redactioneel';

  @override
  String get styleClean => 'Strak';

  @override
  String get shapeRectangular => 'Rechthoekig';

  @override
  String get orientationVertical => 'Verticaal';

  @override
  String get orientationHorizontal => 'Horizontaal';

  @override
  String get layoutFramed => 'Omkaderd';

  @override
  String get layoutFullFrame => 'Beeldvullend';

  @override
  String get layoutDoubleFrame => 'Dubbel kader';

  @override
  String get borderPerforated => 'Getand';

  @override
  String get featureBorder => 'Getande rand';

  @override
  String get featurePostmark => 'Poststempelversiering';

  @override
  String get featureDate => 'Eigen datum';

  @override
  String get featureText => 'Bewerkbare tekst';

  @override
  String get featurePhoto => 'Vervangbare foto';

  @override
  String get featureSerif => 'Bijschrift met schreef';

  @override
  String get featureTravelType => 'Reistypografie';

  @override
  String get featureAtelierType => 'Ateliertypografie';

  @override
  String get sortPopular => 'Populair';

  @override
  String get sortRecentlyAdded => 'Onlangs toegevoegd';

  @override
  String templateCollection(String category) {
    return 'Collectie $category';
  }

  @override
  String get aboutSundayMemories =>
      'Warme weekendochtenden, zonnige cafétafels en een rustig, tijdloos kader.';

  @override
  String get aboutSomewhereBeautiful =>
      'Voor de plekken, reizen en momenten die je nooit wilt vergeten.';

  @override
  String get aboutLittleBlooms =>
      'Verse stelen en zacht licht, voorzichtig op de pagina geperst.';

  @override
  String get aboutModernMoments =>
      'Strakke lijnen en open ruimte voor de alledaagse taferelen waar je van houdt.';

  @override
  String get aboutDearSummer =>
      'Lange dagen, zout haar en de vrienden die ze goud maakten.';

  @override
  String get aboutGoldenHour =>
      'Zacht avondlicht, fijne lijnen en de verhoudingen van een galerie.';

  @override
  String get aboutPressedLinen =>
      'Stil groen op zacht linnen, voor trage en eenvoudige dagen.';

  @override
  String get aboutEveningToast =>
      'Tafels met kaarslicht en geheven glazen, bewaard voor later.';

  @override
  String get aboutWildflowerPost =>
      'Een wandeling door hoog gras, met liefde naar huis gestuurd.';

  @override
  String get aboutSomewhereNew =>
      'Frisse berglucht, open wegen en strakke stempels voor je volgende reis.';

  @override
  String get aboutVintageAir =>
      'Door de zon verbleekte tinten uit de gouden dagen van de luchtpost.';

  @override
  String get aboutCoastalPost =>
      'Lichte trappen, blauw water en een kaart van de kust.';

  @override
  String get aboutBotanical =>
      'Een pagina met gedroogde bloemen voor tuinen, markten en boeketten.';

  @override
  String get aboutCleanFrame =>
      'Alleen je foto, een dunne lijn en alle ruimte om te ademen.';

  @override
  String get aboutAtelier =>
      'Galerietinten en warm papier voor je sterkste foto’s.';

  @override
  String get aboutKeepsake =>
      'Voor de avonden waar je het volgend jaar nog over hebt.';

  @override
  String get linkUnavailable => 'Nog niet beschikbaar in deze versie.';

  @override
  String get linkNotOpened =>
      'Deze pagina kon niet worden geopend. Probeer het opnieuw.';

  @override
  String supportAddress(String address) {
    return 'Schrijf ons via $address';
  }
}
