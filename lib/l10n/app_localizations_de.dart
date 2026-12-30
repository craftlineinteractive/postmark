// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Postmark';

  @override
  String get brandName => 'POSTMARK';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get save => 'Speichern';

  @override
  String get close => 'Schließen';

  @override
  String get back => 'Zurück';

  @override
  String get premium => 'Premium';

  @override
  String get navHome => 'Start';

  @override
  String get navExplore => 'Entdecken';

  @override
  String get navCreate => 'Erstellen';

  @override
  String get navCollection => 'Sammlung';

  @override
  String get navSettings => 'Optionen';

  @override
  String get createNewStamp => 'Neue Marke erstellen';

  @override
  String percentValue(int value) {
    return '$value %';
  }

  @override
  String get skip => 'Überspringen';

  @override
  String get continueLabel => 'Weiter';

  @override
  String get getStarted => 'Los geht’s';

  @override
  String get tagline => 'Mach Momente unvergesslich.';

  @override
  String get preparingMemories => 'Deine Erinnerungen werden vorbereitet';

  @override
  String onboardingStep(int step, int total) {
    return 'Seite $step von $total';
  }

  @override
  String get onboarding1Title => 'Deine Fotos,\nneu als Briefmarken.';

  @override
  String get onboarding1Body =>
      'Mach aus deinen Lieblingsmomenten kleine Andenken. Gestalte eigene Marken in Stilen, die zu dir passen.';

  @override
  String get onboarding2Title => 'Kleine Momente.\nSchön gesammelt.';

  @override
  String get onboarding2Body =>
      'Lege eigene Alben an, ordne deine Lieblingsmarken und baue eine Sammlung voller Erinnerungen auf.';

  @override
  String get onboarding3Title => 'Deine Erinnerungen,\nimmer deine.';

  @override
  String get onboarding3Body =>
      'Deine Marken bleiben auf deinem Gerät. Sichere deine Sammlung in Google Drive und stelle sie jederzeit wieder her.';

  @override
  String get travelCollection => 'Reisesammlung';

  @override
  String get momentsAndPlaces => 'Momente & Orte';

  @override
  String memoriesCount(String n) {
    return '$n Erinnerungen';
  }

  @override
  String get travels => 'Reisen';

  @override
  String get family => 'Familie';

  @override
  String get moments => 'Momente';

  @override
  String get privateAlbum => 'Privates Album';

  @override
  String get onDevice => 'Auf dem Gerät';

  @override
  String get backup => 'Sicherung';

  @override
  String get restore => 'Wiederherstellen';

  @override
  String get storedOnDevice =>
      'Auf deinem Gerät gespeichert. Gesichert, wann du willst.';

  @override
  String get yourMemoryStudio => 'Dein Erinnerungsstudio';

  @override
  String get homeTitle => 'Gestalte etwas Unvergessliches.';

  @override
  String get homeSubtitle => 'Mach aus Lieblingsfotos sammelbare Briefmarken.';

  @override
  String get nextMemoryAwaits => 'Deine nächste Erinnerung wartet.';

  @override
  String get createStamp => 'Marke erstellen';

  @override
  String get exploreTemplates => 'Vorlagen entdecken';

  @override
  String get findYourStyle => 'Finde deinen Stil';

  @override
  String get seeAll => 'Alle';

  @override
  String get viewAll => 'Alle zeigen';

  @override
  String get yourCollection => 'Deine Sammlung';

  @override
  String get memoriesWillLiveHere => 'Hier wohnen deine Erinnerungen.';

  @override
  String get createCollection => 'Sammlung erstellen';

  @override
  String get styleVintage => 'Vintage';

  @override
  String get styleTravel => 'Reise';

  @override
  String get styleFloral => 'Floral';

  @override
  String get styleMinimal => 'Minimal';

  @override
  String albumCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Alben',
      one: '$n Album',
    );
    return '$_temp0';
  }

  @override
  String stampCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Marken',
      one: '$n Marke',
    );
    return '$_temp0';
  }

  @override
  String unsortedStampCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n unsortierte Marken',
      one: '$n unsortierte Marke',
    );
    return '$_temp0';
  }

  @override
  String albumsAndStamps(String albums, String stamps) {
    return '$albums · $stamps';
  }

  @override
  String get stampLibrary => 'Die Markenbibliothek';

  @override
  String get exploreTitle => 'Finde deinen Stil.';

  @override
  String get exploreSubtitle => 'Schöne Designs für jede kleine Erinnerung.';

  @override
  String get searchTemplatesHint => 'Stile, Themen suchen...';

  @override
  String get searchTemplatesLabel => 'Markenstile und Themen suchen';

  @override
  String get clearSearch => 'Suche löschen';

  @override
  String get filterAll => 'Alle';

  @override
  String get free => 'Gratis';

  @override
  String get filter => 'Filter';

  @override
  String get editorsPick => 'Tipp der Redaktion';

  @override
  String get editorsPickTitle => 'Ein kleines Stück von überall';

  @override
  String get editorsPickBody => 'Eine schöne, vom Reisen inspirierte Sammlung.';

  @override
  String get exploreCollection => 'Sammlung entdecken';

  @override
  String get exploreDesigns => 'Designs entdecken';

  @override
  String get noStampsFound => 'Keine Marken gefunden.';

  @override
  String get noStampsFoundBody =>
      'Versuch eine andere Suche oder entdecke einen anderen Stil.';

  @override
  String get freshlyAdded => 'Frisch dazugekommen';

  @override
  String get freshlyAddedBody => 'Neue Designs für deine nächste Erinnerung.';

  @override
  String get newLabel => 'Neu';

  @override
  String get filterAndSort => 'Filtern & Sortieren';

  @override
  String get format => 'Format';

  @override
  String get style => 'Stil';

  @override
  String get sortBy => 'Sortieren nach';

  @override
  String get clearAll => 'Alles löschen';

  @override
  String get apply => 'Anwenden';

  @override
  String get template => 'Vorlage';

  @override
  String get addToFavourites => 'Zu Favoriten hinzufügen';

  @override
  String get removeFromFavourites => 'Aus Favoriten entfernen';

  @override
  String get savedToFavourites => 'In Favoriten gespeichert';

  @override
  String get removedFromFavourites => 'Aus Favoriten entfernt';

  @override
  String get shareTemplatePreview => 'Vorlagenvorschau teilen';

  @override
  String get designPreview => 'Designvorschau';

  @override
  String get original => 'Original';

  @override
  String get alternate => 'Alternative';

  @override
  String get photoWillReplace => 'Dein Foto ersetzt das Beispielbild.';

  @override
  String get specifications => 'Details';

  @override
  String get specOrientation => 'Ausrichtung';

  @override
  String get specShape => 'Form';

  @override
  String get specPhotoLayout => 'Fotolayout';

  @override
  String get specDesignStyle => 'Designstil';

  @override
  String get specBorder => 'Rand';

  @override
  String get whatsIncluded => 'Das ist dabei';

  @override
  String get youMightAlsoLike => 'Das könnte dir auch gefallen';

  @override
  String get unlockPremium => 'Premium freischalten';

  @override
  String get useThisTemplate => 'Diese Vorlage verwenden';

  @override
  String get exploreFreeTemplates => 'Gratis-Vorlagen ansehen';

  @override
  String get postmarkStudio => 'Postmark Studio';

  @override
  String get unlockAllDesigns => 'Alle Markendesigns freischalten';

  @override
  String get unlockAllDesignsBody =>
      'Unbegrenzter Zugang zu allen Sammlervorlagen, besonderen Rändern und Reise-Editionen.';

  @override
  String get unlockAndUse => 'Freischalten & Vorlage verwenden';

  @override
  String get planYearly => 'Jährlich';

  @override
  String get planMonthly => 'Monatlich';

  @override
  String get planWeekly => 'Wöchentlich';

  @override
  String pricePerYear(String price) {
    return '$price / Jahr';
  }

  @override
  String pricePerMonth(String price) {
    return '$price / Monat';
  }

  @override
  String pricePerWeek(String price) {
    return '$price / Woche';
  }

  @override
  String designCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Designs',
      one: '$n Design',
    );
    return '$_temp0';
  }

  @override
  String get newStamp => 'Neue Marke';

  @override
  String get chooseYourPhoto => 'Wähle dein Foto.';

  @override
  String get chooseYourPhotoBody =>
      'Wähle einen Moment, aus dem eine Briefmarke werden soll.';

  @override
  String get yourSelectedTemplate => 'Deine gewählte Vorlage';

  @override
  String get change => 'Ändern';

  @override
  String get chooseFromGallery => 'Aus Galerie wählen';

  @override
  String get selectFromPhotos => 'Aus deinen Fotos wählen';

  @override
  String get takeAPhoto => 'Foto aufnehmen';

  @override
  String get captureNewMoment => 'Einen neuen Moment festhalten';

  @override
  String get recentPhotos => 'Neueste Fotos';

  @override
  String get recent => 'Neueste';

  @override
  String get albums => 'Alben';

  @override
  String get photos => 'Fotos';

  @override
  String get screenshots => 'Screenshots';

  @override
  String get noPhotosYet => 'Noch keine Fotos.';

  @override
  String get noPhotosYetBody =>
      'Wähle ein Foto vom Gerät oder halte einen neuen Moment fest.';

  @override
  String get selectedPhoto => 'Gewähltes Foto';

  @override
  String get removeSelectedPhoto => 'Gewähltes Foto entfernen';

  @override
  String get photoStaysOnDevice => 'Dein Foto bleibt auf deinem Gerät.';

  @override
  String get photoAlbums => 'Fotoalben';

  @override
  String get chooseMorePhotos => 'Weitere Fotos wählen';

  @override
  String photoSize(String width, String height, String format) {
    return '$width × $height · $format';
  }

  @override
  String photoCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Fotos',
      one: '$n Foto',
    );
    return '$_temp0';
  }

  @override
  String photoTile(int n) {
    return 'Foto $n';
  }

  @override
  String get closeCamera => 'Kamera schließen';

  @override
  String get flash => 'Blitz';

  @override
  String get auto => 'Auto';

  @override
  String get on => 'An';

  @override
  String get off => 'Aus';

  @override
  String get toggleGrid => 'Raster ein- oder ausblenden';

  @override
  String get moreCameraOptions => 'Weitere Kameraoptionen';

  @override
  String get timer => 'Timer';

  @override
  String get grid => 'Raster';

  @override
  String get aspectRatio => 'Seitenverhältnis';

  @override
  String get cameraSettings => 'Kameraeinstellungen';

  @override
  String get cameraAccessNeeded => 'Kamerazugriff nötig';

  @override
  String get cameraAccessNeededBody =>
      'Erlaube den Kamerazugriff, um ein Foto für deine Marke aufzunehmen.';

  @override
  String get tryAgain => 'Erneut versuchen';

  @override
  String get useGallery => 'Galerie nutzen';

  @override
  String get openPhotoSelection => 'Fotoauswahl öffnen';

  @override
  String get capturePhoto => 'Foto aufnehmen';

  @override
  String get switchCamera => 'Front- oder Rückkamera wechseln';

  @override
  String get photoMode => 'Foto';

  @override
  String get portraitMode => 'Porträt';

  @override
  String get cameraFailed =>
      'Das Foto konnte nicht aufgenommen werden. Versuch es noch einmal.';

  @override
  String labelValue(String label, String value) {
    return '$label: $value';
  }

  @override
  String get retake => 'Neu aufnehmen';

  @override
  String get editPhoto => 'Foto bearbeiten';

  @override
  String get replace => 'Ersetzen';

  @override
  String get replacePhoto => 'Foto ersetzen';

  @override
  String get takeNewPhoto => 'Neues Foto aufnehmen';

  @override
  String get stampShape => 'Markenform';

  @override
  String get stampSize => 'Markengröße';

  @override
  String get shapePortrait => 'Hochformat';

  @override
  String get shapeLandscape => 'Querformat';

  @override
  String get shapeSquare => 'Quadrat';

  @override
  String get shapeCircle => 'Kreis';

  @override
  String get sizeSmall => 'Klein';

  @override
  String get sizeMedium => 'Mittel';

  @override
  String get sizeLarge => 'Groß';

  @override
  String sizeInMm(String width, String height) {
    return '$width×$height mm';
  }

  @override
  String get chooseAStyle => 'Wähle einen Stil';

  @override
  String get seeAllTitle => 'Alle';

  @override
  String get continueToEditor => 'Weiter zum Editor';

  @override
  String get reset => 'Zurücksetzen';

  @override
  String get crop => 'Zuschneiden';

  @override
  String get rotate => 'Drehen';

  @override
  String get flip => 'Spiegeln';

  @override
  String get brightness => 'Helligkeit';

  @override
  String get contrast => 'Kontrast';

  @override
  String get saturation => 'Sättigung';

  @override
  String timerSeconds(int n) {
    return '${n}s';
  }

  @override
  String get stampSetup => 'Markenformat';

  @override
  String get makeItYours => 'Mach sie zu deiner';

  @override
  String get shapeYourStamp => 'Forme deine Marke.';

  @override
  String get shapeYourStampBody =>
      'Wähle ein Format, das deiner Erinnerung Charakter gibt.';

  @override
  String get livePreview => 'Live-Vorschau';

  @override
  String get chooseYourShape => 'Wähle deine Form';

  @override
  String get selectYourSize => 'Wähle deine Größe';

  @override
  String get customSize => 'Eigene Größe';

  @override
  String get sizeSmallHint => 'Kompakt';

  @override
  String get sizeMediumHint => 'Empfohlen';

  @override
  String get sizeLargeHint => 'Mehr Details';

  @override
  String get photoFraming => 'Fotoausschnitt';

  @override
  String get adjustPhoto => 'Foto anpassen';

  @override
  String get adjustPhotoHint => 'Ziehe das Foto oder zoome mit zwei Fingern';

  @override
  String get done => 'Fertig';

  @override
  String get fillFrame => 'Rahmen füllen';

  @override
  String get fillFrameHint => 'Bis zum Rand';

  @override
  String get fitPhoto => 'Foto einpassen';

  @override
  String get fitPhotoHint => 'Ganzes Bild';

  @override
  String get detailShape => 'Form';

  @override
  String get detailSize => 'Größe';

  @override
  String get detailRatio => 'Verhältnis';

  @override
  String get detailExport => 'Export';

  @override
  String get printAndWeb => 'Druck & Web';

  @override
  String get templateDefaultsRestored => 'Vorlagenwerte wiederhergestellt';

  @override
  String get premiumCustomDimensions => 'Eigene Maße mit Premium';

  @override
  String get customStampSize => 'Eigene Markengröße';

  @override
  String get lockRatio => 'Verhältnis sperren';

  @override
  String get width => 'Breite';

  @override
  String get height => 'Höhe';

  @override
  String recommendedRange(String min, String max, String unit) {
    return 'Empfohlener Bereich: $min – $max $unit.';
  }

  @override
  String widthOutOfRange(String min, String max, String unit) {
    return 'Die Breite muss $min – $max $unit sein.';
  }

  @override
  String heightOutOfRange(String min, String max, String unit) {
    return 'Die Höhe muss $min – $max $unit sein.';
  }

  @override
  String get applySize => 'Größe anwenden';

  @override
  String get customSizeApplied => 'Eigene Größe angewendet';

  @override
  String get editor => 'Editor';

  @override
  String get closeEditor => 'Editor schließen';

  @override
  String get undo => 'Letzte Änderung rückgängig machen';

  @override
  String get redo => 'Änderung wiederholen';

  @override
  String get lightWorkspace => 'Heller Arbeitsbereich';

  @override
  String get darkWorkspace => 'Dunkler Arbeitsbereich';

  @override
  String get moreEditorOptions => 'Weitere Editoroptionen';

  @override
  String get zoomIn => 'Vergrößern';

  @override
  String get zoomOut => 'Verkleinern';

  @override
  String get fit => 'Einpassen';

  @override
  String get layers => 'Ebenen';

  @override
  String get showGuides => 'Hilfslinien zeigen';

  @override
  String get hideGuides => 'Hilfslinien ausblenden';

  @override
  String get resetDesign => 'Design zurücksetzen';

  @override
  String get saveDraft => 'Entwurf speichern';

  @override
  String get saveDraftMenu => 'Entwurf speichern';

  @override
  String get draftSaved => 'Entwurf auf dem Gerät gespeichert';

  @override
  String get selectPhotoLayer => 'Fotoebene wählen';

  @override
  String get selectCaptionLayer => 'Text der Beschriftung bearbeiten';

  @override
  String get editCaption => 'Beschriftung bearbeiten';

  @override
  String get toolPhoto => 'Foto';

  @override
  String get toolFrame => 'Rahmen';

  @override
  String get toolBorder => 'Rand';

  @override
  String get toolBackground => 'Hintergrund';

  @override
  String get toolText => 'Text';

  @override
  String get toolElements => 'Elemente';

  @override
  String get toolEffects => 'Effekte';

  @override
  String get toolLayout => 'Layout';

  @override
  String get photoAdjustments => 'Fotoanpassungen';

  @override
  String get restoreOriginal => 'Original wiederherstellen';

  @override
  String get photoRestored => 'Foto wiederhergestellt';

  @override
  String get flipHorizontal => 'Spiegeln H';

  @override
  String get flipVertical => 'Spiegeln V';

  @override
  String get warmth => 'Wärme';

  @override
  String get stampFrame => 'Markenrahmen';

  @override
  String get frameClassic => 'Klassisch';

  @override
  String get frameMinimal => 'Minimal';

  @override
  String get frameDouble => 'Doppelt';

  @override
  String get frameOrnate => 'Verziert';

  @override
  String get perforatedBorder => 'Gezähnter Rand';

  @override
  String get edgeStyle => 'Randstil';

  @override
  String get edgeClassic => 'Klassische Zähnung';

  @override
  String get edgeFine => 'Feine Zähnung';

  @override
  String get edgeScalloped => 'Gewellt';

  @override
  String get edgeStraight => 'Gerade';

  @override
  String get stampPaperColour => 'Papierfarbe der Marke';

  @override
  String get artworkOnly => 'Nur das Motiv';

  @override
  String get paperWhite => 'Weißes Papier';

  @override
  String get paperIvory => 'Warmes Elfenbeinpapier';

  @override
  String get paperBlush => 'Zartrosa Papier';

  @override
  String get paperPeach => 'Warmes Pfirsichpapier';

  @override
  String get paperSage => 'Gedämpftes Salbeipapier';

  @override
  String get paperButter => 'Buttergelbes Papier';

  @override
  String get typographyCaptions => 'Schrift & Beschriftung';

  @override
  String get cycleCaption => 'Beschriftung wechseln';

  @override
  String get fontSerif => 'Instrument Serif';

  @override
  String get fontSans => 'Manrope';

  @override
  String get fontItalic => 'Editorial Kursiv';

  @override
  String get postalDetails => 'Postdetails & Sticker';

  @override
  String get tapToToggle => 'Zum Umschalten tippen';

  @override
  String get postmarkSeal => 'Poststempel';

  @override
  String get destinationBadge => 'Zielort-Abzeichen';

  @override
  String get botanicalPack => 'Botanik-Set';

  @override
  String get photoEffects => 'Fotoeffekte';

  @override
  String get photoOnly => 'Nur Foto';

  @override
  String get effectNatural => 'Natürlich';

  @override
  String get effectWarm => 'Warmer Film';

  @override
  String get effectVintage => 'Sanftes Vintage';

  @override
  String get effectMatte => 'Matt';

  @override
  String get effectBw => 'S/W';

  @override
  String get compositionLayout => 'Bildaufbau';

  @override
  String get preservesPhoto => 'Foto bleibt erhalten';

  @override
  String get layoutClassic => 'Klassische Marke';

  @override
  String get layoutFull => 'Ganzes Foto';

  @override
  String get layoutEditorial => 'Editorial';

  @override
  String get stampLayers => 'Markenebenen';

  @override
  String get layerPostmark => 'Poststempel-Dekor';

  @override
  String get layerTitle => 'Titel & Datum';

  @override
  String get layerFrame => 'Innenrahmen';

  @override
  String get layerPhoto => 'Hauptfoto';

  @override
  String get layerPaper => 'Papierhintergrund';

  @override
  String showLayer(String name) {
    return '$name zeigen';
  }

  @override
  String hideLayer(String name) {
    return '$name ausblenden';
  }

  @override
  String styleCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Stile',
      one: '$n Stil',
    );
    return '$_temp0';
  }

  @override
  String get saveStamp => 'Marke speichern';

  @override
  String get saving => 'Speichern...';

  @override
  String get stampName => 'Name der Marke';

  @override
  String get stampNameHint => 'Gib deiner Marke einen Namen';

  @override
  String get clearStampName => 'Namen der Marke löschen';

  @override
  String get date => 'Datum';

  @override
  String get location => 'Ort';

  @override
  String get addLocation => 'Ort hinzufügen';

  @override
  String get saveToCollection => 'In Sammlung speichern';

  @override
  String get newCollection => 'Neue Sammlung';

  @override
  String get collectionName => 'Name der Sammlung';

  @override
  String get collectionNameHint => 'z. B. Sommer 2026';

  @override
  String get createCollectionButton => 'Sammlung erstellen';

  @override
  String get untitledStamp => 'Marke ohne Titel';

  @override
  String createdNamed(String name) {
    return '„$name“ erstellt';
  }

  @override
  String savedTo(String name) {
    return 'In $name gespeichert';
  }

  @override
  String get stampSavedLocally => 'Marke auf dem Gerät gespeichert';

  @override
  String get stampNotSaved =>
      'Die Marke konnte nicht gespeichert werden. Versuch es noch einmal.';

  @override
  String get collectionNotCreated =>
      'Die Sammlung konnte nicht erstellt werden. Versuch es noch einmal.';

  @override
  String get myCollections => 'Meine Sammlungen';

  @override
  String get createNewCollection => 'Neue Sammlung erstellen';

  @override
  String get searchCollections => 'Sammlungen durchsuchen';

  @override
  String get gridView => 'Rasteransicht';

  @override
  String get listView => 'Listenansicht';

  @override
  String get sortCollections => 'Sammlungen sortieren';

  @override
  String get sortRecent => 'Neueste';

  @override
  String get sortRecentLong => 'Zuletzt aktualisiert';

  @override
  String get sortNewest => 'Neueste zuerst';

  @override
  String get sortAlphabetical => 'Alphabetisch';

  @override
  String get sortAlphabeticalShort => 'A–Z';

  @override
  String get noAlbumsTitle => 'Gib deinen Erinnerungen ein Zuhause.';

  @override
  String get noAlbumsBody => 'Ordne deine Lieblingsmarken in eigenen Alben.';

  @override
  String noAlbumsMatch(String text) {
    return 'Keine Sammlung passt zu „$text“.';
  }

  @override
  String get unsorted => 'Unsortiert';

  @override
  String get unsortedBody => 'Wartet auf ein Album';

  @override
  String get organize => 'Ordnen';

  @override
  String collectionOptions(String name) {
    return 'Optionen der Sammlung $name';
  }

  @override
  String get favourited => 'Favorit';

  @override
  String get rename => 'Umbenennen';

  @override
  String get changeCover => 'Cover ändern';

  @override
  String get favourite => 'Als Favorit';

  @override
  String get removeFavourite => 'Favorit entfernen';

  @override
  String get deleteAlbum => 'Album löschen';

  @override
  String addedToFavourites(String name) {
    return '„$name“ zu Favoriten hinzugefügt';
  }

  @override
  String renamedTo(String name) {
    return 'In „$name“ umbenannt';
  }

  @override
  String updatedCover(String name) {
    return 'Cover von „$name“ aktualisiert';
  }

  @override
  String get newCollectionTitle => 'Neue Sammlung';

  @override
  String get renameCollection => 'Sammlung umbenennen';

  @override
  String get saveName => 'Namen speichern';

  @override
  String get albumName => 'Albumname';

  @override
  String get albumNameHint => 'z. B. Sommerpostkarten';

  @override
  String get coverPalette => 'Coverfarben';

  @override
  String get tintBlush => 'Rosaton';

  @override
  String get tintSage => 'Salbeiton';

  @override
  String get tintButter => 'Butterton';

  @override
  String get tintPaper => 'Papierton';

  @override
  String get untitledAlbum => 'Album ohne Titel';

  @override
  String get changeCoverTitle => 'Cover ändern';

  @override
  String get giveAlbumName => 'Gib deinem Album einen Namen';

  @override
  String get coverStyle => 'Coverstil';

  @override
  String get useYourOwnPhoto => 'Eigenes Foto verwenden';

  @override
  String get addDescription => 'Beschreibung hinzufügen (optional)';

  @override
  String get descriptionHint => 'Optionale Notiz zu diesem Album';

  @override
  String get coverFromGallery => 'Foto aus der Galerie wählen';

  @override
  String get coverCycle => 'Mitgeliefertes Cover wechseln';

  @override
  String get coverPhotoUpdated => 'Coverfoto aktualisiert';

  @override
  String get albumNotSaved =>
      'Die Änderung konnte nicht gespeichert werden. Versuch es noch einmal.';

  @override
  String get coverClassic => 'Klassisch';

  @override
  String get coverTravel => 'Reise';

  @override
  String get coverMinimal => 'Minimal';

  @override
  String get coverFloral => 'Floral';

  @override
  String get coverArtistic => 'Künstlerisch';

  @override
  String get coverVintage => 'Vintage';

  @override
  String get justNow => 'Gerade eben';

  @override
  String minutesAgo(int n) {
    return 'vor $n Min.';
  }

  @override
  String hoursAgo(int n) {
    return 'vor $n Std.';
  }

  @override
  String daysAgo(int n) {
    return 'vor $n T.';
  }

  @override
  String weeksAgo(int n) {
    return 'vor $n Wo.';
  }

  @override
  String monthsAgo(int n) {
    return 'vor $n Mon.';
  }

  @override
  String yearsAgo(int n) {
    return 'vor $n J.';
  }

  @override
  String albumDeleted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Album gelöscht · $n Marken nach Unsortiert verschoben',
      one: 'Album gelöscht · $n Marke nach Unsortiert verschoben',
      zero: 'Album gelöscht',
    );
    return '$_temp0';
  }

  @override
  String get collectionMenu => 'Sammlungsoptionen';

  @override
  String get editCollection => 'Sammlung bearbeiten';

  @override
  String get renameCollectionTitle => 'Sammlung umbenennen';

  @override
  String get deleteCollection => 'Sammlung löschen';

  @override
  String get collectionCoverUpdated => 'Cover der Sammlung aktualisiert';

  @override
  String get albumDeletedKept => 'Album gelöscht · Marken bleiben erhalten';

  @override
  String get stampsHeading => 'Marken';

  @override
  String get sortStamps => 'Marken sortieren';

  @override
  String get sortOldest => 'Älteste zuerst';

  @override
  String get sortName => 'Name';

  @override
  String get nothingCollected => 'Noch nichts gesammelt.';

  @override
  String get addStamp => 'Marke hinzufügen';

  @override
  String stampOptions(String name) {
    return 'Optionen für $name';
  }

  @override
  String get edit => 'Bearbeiten';

  @override
  String get moveToAnother => 'In andere Sammlung verschieben';

  @override
  String get moveToCollectionMenu => 'In Sammlung verschieben';

  @override
  String get moveToCollection => 'In Sammlung verschieben';

  @override
  String get duplicate => 'Duplizieren';

  @override
  String get removeFromCollection => 'Aus Sammlung entfernen';

  @override
  String get deleteStamp => 'Marke löschen';

  @override
  String get delete => 'Löschen';

  @override
  String get deleteAlbumTitle => 'Album löschen?';

  @override
  String deleteAlbumBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          'Die $n Marken darin werden nicht gelöscht, sondern nach Unsortiert verschoben.',
      one:
          'Die $n Marke darin wird nicht gelöscht, sondern nach Unsortiert verschoben.',
      zero: 'Dieses Album enthält keine Marken.',
    );
    return '$_temp0';
  }

  @override
  String get deleteStampTitle => 'Marke löschen?';

  @override
  String get deleteStampBody =>
      'Die Marke wird endgültig aus deiner Bibliothek gelöscht.';

  @override
  String get removeStampBody =>
      'Die Marke wird endgültig aus deiner Bibliothek entfernt.';

  @override
  String duplicated(String name) {
    return '„$name“ dupliziert';
  }

  @override
  String removedFromAlbum(String name) {
    return '„$name“ aus dem Album entfernt · Marke bleibt erhalten';
  }

  @override
  String deletedNamed(String name) {
    return '„$name“ gelöscht';
  }

  @override
  String get stampDeleted => 'Marke gelöscht';

  @override
  String movedTo(String name) {
    return 'Nach $name verschoben';
  }

  @override
  String get renameStamp => 'Marke umbenennen';

  @override
  String get toggleFavourite => 'Favorit umschalten';

  @override
  String get stampAddedToFavourites => 'Zu Favoriten hinzugefügt';

  @override
  String get moreOptionsMenu => 'Weitere Optionen';

  @override
  String get openFullScreen => 'Markenvorschau im Vollbild öffnen';

  @override
  String get closeFullScreen => 'Vollbildvorschau schließen';

  @override
  String get zoomStamp => 'Marke vergrößern';

  @override
  String get share => 'Teilen';

  @override
  String get shareStamp => 'Marke teilen';

  @override
  String get instagramStory => 'Instagram-Story';

  @override
  String get instagramPost => 'Instagram-Beitrag';

  @override
  String get moreApps => 'Weitere Apps';

  @override
  String get removeLabel => 'POSTMARK-Hinweis entfernen';

  @override
  String get savedToGallery => 'In der Galerie gespeichert';

  @override
  String get imageUnavailable => 'Bilddatei nicht verfügbar';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get appearance => 'Darstellung';

  @override
  String get accentColour => 'Akzentfarbe';

  @override
  String get accentCoral => 'Warmes Koralle';

  @override
  String get accentLavender => 'Lavendel';

  @override
  String get accentSage => 'Salbei';

  @override
  String get accentButter => 'Butter';

  @override
  String get accentRose => 'Rosé';

  @override
  String get accentTeal => 'Petrol';

  @override
  String themeApplied(String name) {
    return 'Farbe $name angewendet';
  }

  @override
  String get editorAppearance => 'Darstellung des Editors';

  @override
  String get editorAppearanceNote => 'Gilt nur für den Markeneditor';

  @override
  String get lightMode => 'Hell';

  @override
  String get darkMode => 'Dunkel';

  @override
  String get editorSetLight => 'Editor ist jetzt hell';

  @override
  String get editorSetDark => 'Editor ist jetzt dunkel';

  @override
  String get storageAndBackup => 'Speicher & Sicherung';

  @override
  String get backupAndRestore => 'Sichern & Wiederherstellen';

  @override
  String get googleDrive => 'Google Drive';

  @override
  String get localStorage => 'Lokaler Speicher';

  @override
  String get calculating => 'Wird berechnet...';

  @override
  String storageUsed(String size) {
    return '$size belegt';
  }

  @override
  String get storageRefreshed => 'Lokaler Speicher aktualisiert';

  @override
  String get preferences => 'Allgemein';

  @override
  String get hapticFeedback => 'Haptisches Feedback';

  @override
  String get hapticsOn => 'Haptisches Feedback eingeschaltet';

  @override
  String get hapticsOff => 'Haptisches Feedback ausgeschaltet';

  @override
  String get exportFormat => 'Standard-Exportformat';

  @override
  String exportFormatSet(String format) {
    return 'Standardexport: $format';
  }

  @override
  String get autoSaveDrafts => 'Entwürfe automatisch sichern';

  @override
  String get autoSaveOn => 'Entwürfe werden automatisch gespeichert';

  @override
  String get autoSaveOff => 'Entwürfe werden nicht automatisch gespeichert';

  @override
  String get appLanguage => 'App-Sprache';

  @override
  String languageSet(String name) {
    return 'Sprache: $name';
  }

  @override
  String get postmarkPremium => 'POSTMARK Premium';

  @override
  String get managePremium => 'Premium verwalten';

  @override
  String get aboutAndSupport => 'Info & Hilfe';

  @override
  String get privacyPolicy => 'Datenschutzerklärung';

  @override
  String get termsOfService => 'Nutzungsbedingungen';

  @override
  String get contactSupport => 'Support kontaktieren';

  @override
  String get ratePostmark => 'POSTMARK bewerten';

  @override
  String get appVersionLabel => 'App-Version';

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
  String get notConnected => 'Nicht verbunden';

  @override
  String get driveConnected => 'Verbunden';

  @override
  String get connectDrive => 'Verbinden';

  @override
  String get disconnect => 'Trennen';

  @override
  String get driveNowConnected => 'Google Drive verbunden';

  @override
  String get driveNowDisconnected => 'Google Drive getrennt';

  @override
  String get driveNotSetUp =>
      'Die Sicherung in Google Drive ist in dieser Version noch nicht verfügbar.';

  @override
  String get driveOffline =>
      'Keine Internetverbindung. Versuch es erneut, wenn du online bist.';

  @override
  String get driveFull => 'Dein Google Drive ist voll.';

  @override
  String get driveAccessLost =>
      'Google Drive braucht deine Erlaubnis. Verbinde es erneut.';

  @override
  String get driveUnknown =>
      'Mit Google Drive ist etwas schiefgelaufen. Versuch es später noch einmal.';

  @override
  String get appDataBackup => 'App-Daten sichern';

  @override
  String get lastBackup => 'Zuletzt';

  @override
  String get never => 'Nie';

  @override
  String get backupSize => 'Größe';

  @override
  String get backupStatus => 'Status';

  @override
  String get notBackedUp => 'Nicht gesichert';

  @override
  String get backupSuccess => 'Erfolgreich';

  @override
  String get backUpNow => 'Jetzt sichern';

  @override
  String get backingUp => 'Wird gesichert...';

  @override
  String backingUpPercent(String percent) {
    return 'Wird gesichert... $percent';
  }

  @override
  String get backupFailed => 'Fehlgeschlagen';

  @override
  String get backupSaved => 'Sicherung in Google Drive gespeichert';

  @override
  String backupSavedWithout(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Gesichert ohne $n Marken, deren Fotos fehlen',
      one: 'Gesichert ohne $n Marke, deren Foto fehlt',
    );
    return '$_temp0';
  }

  @override
  String get connectDriveFirst => 'Verbinde zuerst Google Drive, um zu sichern';

  @override
  String get automaticBackup => 'Automatische Sicherung';

  @override
  String get automaticBackupOn => 'Automatische Sicherung eingeschaltet';

  @override
  String get automaticBackupOff => 'Automatische Sicherung ausgeschaltet';

  @override
  String get frequency => 'Häufigkeit';

  @override
  String get daily => 'Täglich';

  @override
  String get weekly => 'Wöchentlich';

  @override
  String frequencySet(String name) {
    return 'Häufigkeit der Sicherung: $name';
  }

  @override
  String get previousBackups => 'Frühere Sicherungen';

  @override
  String backupCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Sicherungen',
      one: '$n Sicherung',
    );
    return '$_temp0';
  }

  @override
  String get noBackupsYet => 'Noch keine Sicherungen.';

  @override
  String get backupActions => 'Aktionen für die Sicherung';

  @override
  String get backupOptions => 'Sicherungsoptionen';

  @override
  String get backupDeleted => 'Sicherung gelöscht';

  @override
  String get restoreBackup => 'Sicherung wiederherstellen';

  @override
  String get restoreBackupBody =>
      'Diese Sicherung wiederherstellen? Deine jetzige Sammlung wird ersetzt.';

  @override
  String get restoringBackup =>
      'Marken & Sammlungen werden wiederhergestellt...';

  @override
  String get phoneFull => 'Auf diesem Handy ist nicht genug Platz frei.';

  @override
  String get backupTooNew =>
      'Aktualisiere POSTMARK, um diese Sicherung wiederherzustellen';

  @override
  String get backupDamaged =>
      'Diese Sicherung ist beschädigt und kann nicht wiederhergestellt werden. Deine Sammlung ist unverändert.';

  @override
  String get backupBusy => 'Bitte warte, bis die Sicherung fertig ist.';

  @override
  String get backupRestored => 'Sammlung wiederhergestellt';

  @override
  String get closePremium => 'Premium schließen';

  @override
  String get premiumHeadline => 'Mach jede Erinnerung\naußergewöhnlich.';

  @override
  String get premiumSubtitle =>
      'Schalte exklusive Designs und mehr kreative Freiheit frei.';

  @override
  String get benefitTemplates => 'Exklusive Vorlagen';

  @override
  String get benefitTemplatesNote => 'Die ganze Premium-Bibliothek.';

  @override
  String get benefitDesigns => 'Besondere Designs';

  @override
  String get benefitDesignsNote => 'Spezielle Rahmen & Texturen.';

  @override
  String get benefitFreedom => 'Kreative Freiheit';

  @override
  String get benefitFreedomNote => 'Eigene Größen & Schriften.';

  @override
  String get benefitExport => 'Hochauflösend';

  @override
  String get benefitExportNote => 'Größere, schärfere Bilder.';

  @override
  String get bestValue => 'Bestes Angebot';

  @override
  String get yearlyAccess => 'Zugang im Jahresabo';

  @override
  String get monthlyAccess => 'Zugang im Monatsabo';

  @override
  String get weeklyAccess => 'Zugang im Wochenabo';

  @override
  String get yearlyBilling =>
      'Jährliche Abrechnung über Google Play. Jederzeit kündbar.';

  @override
  String get monthlyBilling =>
      'Monatliche Abrechnung über Google Play. Jederzeit kündbar.';

  @override
  String get weeklyBilling =>
      'Wöchentliche Abrechnung über Google Play. Jederzeit kündbar.';

  @override
  String openingBilling(String plan) {
    return 'Google Play wird geöffnet ($plan)';
  }

  @override
  String get checkingPurchases => 'Google-Play-Käufe werden geprüft...';

  @override
  String get restorePurchases => 'Käufe wiederherstellen';

  @override
  String get currentPlan => 'Aktuelles Abo';

  @override
  String get premiumWelcome => 'Willkommen bei POSTMARK Premium';

  @override
  String get premiumRestored => 'Dein Premium ist aktiv';

  @override
  String planChanged(String plan) {
    return 'Dein Abo ist jetzt: $plan';
  }

  @override
  String get alreadyYourPlan => 'Das ist schon dein Abo';

  @override
  String get haveCode => 'Hast du einen Code?';

  @override
  String get reviewCode => 'Code';

  @override
  String get wrongCode =>
      'Dieser Code stimmt nicht. Prüfe ihn und versuche es erneut.';

  @override
  String get reviewAccessOn => 'Premium ist aktiv (Prüfzugang)';

  @override
  String get turnOff => 'Ausschalten';

  @override
  String get reviewAccessOff => 'Der Prüfzugang ist aus';

  @override
  String get noPurchasesFound => 'Keine Käufe gefunden';

  @override
  String get purchasePending =>
      'Deine Zahlung steht noch aus. Premium wird freigeschaltet, sobald sie eingeht.';

  @override
  String get purchaseFailed =>
      'Der Kauf hat nicht geklappt. Du kannst es noch einmal versuchen.';

  @override
  String get storeUnavailable =>
      'Google Play ist gerade nicht verfügbar. Versuch es später noch einmal.';

  @override
  String get terms => 'Bedingungen';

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
    return '$name (Kopie)';
  }

  @override
  String get newAlbumTag => 'NEU';

  @override
  String get albumTagFallback => 'ALBUM';

  @override
  String sliderValue(String label, String value) {
    return '$label $value';
  }

  @override
  String get albumRecent => 'Neueste';

  @override
  String get albumCamera => 'Kamera';

  @override
  String get albumFavourites => 'Favoriten';

  @override
  String get albumDownloads => 'Downloads';

  @override
  String get photoNotOpened =>
      'Dieses Foto lässt sich nicht öffnen. Versuch ein anderes.';

  @override
  String get noRoomForPhoto =>
      'Für dieses Foto ist kein Platz. Schaffe Platz und versuch es noch einmal.';

  @override
  String get continueDraft => 'Entwurf fortsetzen?';

  @override
  String get draftOrNew =>
      'Du hast eine unfertige Marke. Wenn du neu beginnst, wird sie gelöscht.';

  @override
  String get draftOrEdit =>
      'Du hast eine unfertige Marke. Wenn du diese bearbeitest, wird sie gelöscht.';

  @override
  String get draftOrStartOver =>
      'Diese Marke hat ungespeicherte Änderungen. Wenn du neu beginnst, werden sie gelöscht.';

  @override
  String get startNew => 'Neu beginnen';

  @override
  String get editThisOne => 'Diese bearbeiten';

  @override
  String get startOver => 'Von vorn beginnen';

  @override
  String get draftNotSaved =>
      'Der Entwurf konnte nicht gespeichert werden. Schaffe Platz und versuch es noch einmal.';

  @override
  String get effectVivid => 'Lebhaft';

  @override
  String get effectCinema => 'Kino';

  @override
  String get effectCoolMist => 'Kühler Nebel';

  @override
  String get effectRose => 'Rosé';

  @override
  String get effectSepia => 'Sepia';

  @override
  String get effectDusk => 'Dämmerung';

  @override
  String get saveChangesTitle => 'Änderungen speichern?';

  @override
  String get saveChangesBody => 'Sie sind noch nicht als Entwurf gesichert.';

  @override
  String get discard => 'Verwerfen';

  @override
  String get madeWithPostmark => 'Erstellt mit POSTMARK';

  @override
  String get preparingImage => 'Deine Marke wird vorbereitet…';

  @override
  String get galleryRefused =>
      'Erlaube POSTMARK in den Handyeinstellungen, Fotos hinzuzufügen, um Marken zu speichern.';

  @override
  String get noRoomForStamp =>
      'Für diese Marke ist kein Platz. Schaffe Platz und versuch es noch einmal.';

  @override
  String get imageNotMade =>
      'Das Bild konnte nicht erstellt werden. Versuch es noch einmal.';

  @override
  String get bookView => 'Buchansicht';

  @override
  String get previousPage => 'Vorherige Seite';

  @override
  String get nextPage => 'Nächste Seite';

  @override
  String openingOf(String n, String total) {
    return '$n / $total';
  }

  @override
  String openingLabel(String n, String total) {
    return 'Seiten $n von $total';
  }

  @override
  String bookPage(String n) {
    return 'Seite $n';
  }

  @override
  String get titlePage => 'Titelseite';

  @override
  String bookImprint(String stamps, String years) {
    return '$stamps · $years';
  }

  @override
  String yearRange(String from, String to) {
    return '$from–$to';
  }

  @override
  String get styleArtistic => 'Künstlerisch';

  @override
  String get styleMemories => 'Erinnerungen';

  @override
  String get styleCute => 'Süß';

  @override
  String get styleSpecialMoments => 'Besondere Momente';

  @override
  String get styleNature => 'Natur';

  @override
  String get styleDecorative => 'Dekorativ';

  @override
  String get styleModern => 'Modern';

  @override
  String get styleWarm => 'Warm';

  @override
  String get styleEditorial => 'Editorial';

  @override
  String get styleClean => 'Klar';

  @override
  String get shapeRectangular => 'Rechteckig';

  @override
  String get orientationVertical => 'Vertikal';

  @override
  String get orientationHorizontal => 'Horizontal';

  @override
  String get layoutFramed => 'Gerahmt';

  @override
  String get layoutFullFrame => 'Vollformat';

  @override
  String get layoutDoubleFrame => 'Doppelrahmen';

  @override
  String get borderPerforated => 'Gezähnt';

  @override
  String get featureBorder => 'Gezähnter Rand';

  @override
  String get featurePostmark => 'Poststempel-Dekor';

  @override
  String get featureDate => 'Eigenes Datum';

  @override
  String get featureText => 'Bearbeitbarer Text';

  @override
  String get featurePhoto => 'Austauschbares Foto';

  @override
  String get featureSerif => 'Serifen-Beschriftung';

  @override
  String get featureTravelType => 'Reise-Typografie';

  @override
  String get featureAtelierType => 'Atelier-Typografie';

  @override
  String get sortPopular => 'Beliebt';

  @override
  String get sortRecentlyAdded => 'Kürzlich hinzugefügt';

  @override
  String templateCollection(String category) {
    return 'Kollektion $category';
  }

  @override
  String get aboutSundayMemories =>
      'Warme Wochenendmorgen, sonnige Cafétische und ein ruhiger, zeitloser Rahmen.';

  @override
  String get aboutSomewhereBeautiful =>
      'Für die Orte, Reisen und Momente, die du nie vergessen willst.';

  @override
  String get aboutLittleBlooms =>
      'Frische Stiele und weiches Licht, sanft auf die Seite gepresst.';

  @override
  String get aboutModernMoments =>
      'Klare Linien und viel Raum für die Alltagsszenen, die du liebst.';

  @override
  String get aboutDearSummer =>
      'Lange Tage, salziges Haar und die Freunde, die sie golden machten.';

  @override
  String get aboutGoldenHour =>
      'Weiches Abendlicht, feine Linien und Proportionen wie in einer Galerie.';

  @override
  String get aboutPressedLinen =>
      'Stille Grüntöne auf weichem Leinen, für langsame, einfache Tage.';

  @override
  String get aboutEveningToast =>
      'Tische im Kerzenlicht und erhobene Gläser, bewahrt für kommende Jahre.';

  @override
  String get aboutWildflowerPost =>
      'Ein Spaziergang durch hohes Gras, mit Liebe nach Hause geschickt.';

  @override
  String get aboutSomewhereNew =>
      'Klare Alpenluft, freie Straßen und saubere Poststempel für deine nächste Reise.';

  @override
  String get aboutVintageAir =>
      'Sonnengebleichte Töne aus den goldenen Tagen der Luftpost.';

  @override
  String get aboutCoastalPost =>
      'Helle Stufen, blaues Wasser und eine Postkarte von der Küste.';

  @override
  String get aboutBotanical =>
      'Eine Seite mit gepressten Blüten für Gärten, Märkte und Sträuße.';

  @override
  String get aboutCleanFrame =>
      'Nur dein Foto, eine feine Linie und viel Raum zum Atmen.';

  @override
  String get aboutAtelier =>
      'Galerietöne und warmes Papier für deine eindrucksvollsten Fotos.';

  @override
  String get aboutKeepsake =>
      'Für die Abende, von denen ihr nächstes Jahr noch erzählt.';

  @override
  String get linkUnavailable => 'In dieser Version noch nicht verfügbar.';

  @override
  String get linkNotOpened =>
      'Die Seite konnte nicht geöffnet werden. Versuch es noch einmal.';

  @override
  String supportAddress(String address) {
    return 'Schreib uns an $address';
  }
}
