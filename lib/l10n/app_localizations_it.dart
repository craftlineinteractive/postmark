// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'Postmark';

  @override
  String get brandName => 'POSTMARK';

  @override
  String get cancel => 'Annulla';

  @override
  String get save => 'Salva';

  @override
  String get close => 'Chiudi';

  @override
  String get back => 'Indietro';

  @override
  String get premium => 'Premium';

  @override
  String get navHome => 'Home';

  @override
  String get navExplore => 'Esplora';

  @override
  String get navCreate => 'Crea';

  @override
  String get navCollection => 'Raccolta';

  @override
  String get navSettings => 'Opzioni';

  @override
  String get createNewStamp => 'Crea un nuovo francobollo';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get skip => 'Salta';

  @override
  String get continueLabel => 'Continua';

  @override
  String get getStarted => 'Inizia';

  @override
  String get tagline => 'Rendi memorabili i tuoi momenti.';

  @override
  String get preparingMemories => 'Preparazione dei tuoi ricordi';

  @override
  String onboardingStep(int step, int total) {
    return 'Pagina $step di $total';
  }

  @override
  String get onboarding1Title => 'Le tue foto,\nreinventate in francobolli.';

  @override
  String get onboarding1Body =>
      'Trasforma i tuoi momenti preferiti in piccoli ricordi. Crea francobolli personalizzati con stili che senti tuoi.';

  @override
  String get onboarding2Title => 'Piccoli momenti.\nRaccolti con cura.';

  @override
  String get onboarding2Body =>
      'Crea i tuoi album, organizza i francobolli preferiti e costruisci una raccolta di ricordi da conservare.';

  @override
  String get onboarding3Title => 'I tuoi ricordi,\nsempre tuoi.';

  @override
  String get onboarding3Body =>
      'I francobolli restano sul tuo dispositivo. Salva la raccolta su Google Drive e ripristinala quando vuoi.';

  @override
  String get travelCollection => 'Raccolta di viaggio';

  @override
  String get momentsAndPlaces => 'Momenti e luoghi';

  @override
  String memoriesCount(String n) {
    return '$n ricordi';
  }

  @override
  String get travels => 'Viaggi';

  @override
  String get family => 'Famiglia';

  @override
  String get moments => 'Momenti';

  @override
  String get privateAlbum => 'Album privato';

  @override
  String get onDevice => 'Sul dispositivo';

  @override
  String get backup => 'Backup';

  @override
  String get restore => 'Ripristina';

  @override
  String get storedOnDevice =>
      'Salvato sul tuo dispositivo. Backup quando vuoi tu.';

  @override
  String get yourMemoryStudio => 'Il tuo studio dei ricordi';

  @override
  String get homeTitle => 'Crea qualcosa di memorabile.';

  @override
  String get homeSubtitle =>
      'Trasforma le foto preferite in francobolli da collezione.';

  @override
  String get nextMemoryAwaits => 'Il tuo prossimo ricordo ti aspetta.';

  @override
  String get createStamp => 'Crea francobollo';

  @override
  String get exploreTemplates => 'Esplora i modelli';

  @override
  String get findYourStyle => 'Trova il tuo stile';

  @override
  String get seeAll => 'Vedi tutto';

  @override
  String get viewAll => 'Mostra tutto';

  @override
  String get yourCollection => 'La tua raccolta';

  @override
  String get memoriesWillLiveHere => 'I tuoi ricordi vivranno qui.';

  @override
  String get createCollection => 'Crea raccolta';

  @override
  String get styleVintage => 'Vintage';

  @override
  String get styleTravel => 'Viaggio';

  @override
  String get styleFloral => 'Floreale';

  @override
  String get styleMinimal => 'Minimal';

  @override
  String albumCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n album',
      one: '$n album',
    );
    return '$_temp0';
  }

  @override
  String stampCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n francobolli',
      one: '$n francobollo',
    );
    return '$_temp0';
  }

  @override
  String unsortedStampCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n francobolli da ordinare',
      one: '$n francobollo da ordinare',
    );
    return '$_temp0';
  }

  @override
  String albumsAndStamps(String albums, String stamps) {
    return '$albums · $stamps';
  }

  @override
  String get stampLibrary => 'La biblioteca dei francobolli';

  @override
  String get exploreTitle => 'Trova il tuo stile.';

  @override
  String get exploreSubtitle => 'Bei design per ogni piccolo ricordo.';

  @override
  String get searchTemplatesHint => 'Cerca stili, temi...';

  @override
  String get searchTemplatesLabel => 'Cerca stili e temi di francobolli';

  @override
  String get clearSearch => 'Cancella ricerca';

  @override
  String get filterAll => 'Tutti';

  @override
  String get free => 'Gratis';

  @override
  String get filter => 'Filtra';

  @override
  String get editorsPick => 'La nostra scelta';

  @override
  String get editorsPickTitle => 'Un pezzetto di ogni luogo';

  @override
  String get editorsPickBody => 'Una bella raccolta ispirata ai viaggi.';

  @override
  String get exploreCollection => 'Esplora la raccolta';

  @override
  String get exploreDesigns => 'Esplora i design';

  @override
  String get noStampsFound => 'Nessun francobollo trovato.';

  @override
  String get noStampsFoundBody =>
      'Prova un’altra ricerca o esplora un altro stile.';

  @override
  String get freshlyAdded => 'Appena aggiunti';

  @override
  String get freshlyAddedBody => 'Nuovi design per il tuo prossimo ricordo.';

  @override
  String get newLabel => 'Nuovo';

  @override
  String get filterAndSort => 'Filtra e ordina';

  @override
  String get format => 'Formato';

  @override
  String get style => 'Stile';

  @override
  String get sortBy => 'Ordina per';

  @override
  String get clearAll => 'Cancella tutto';

  @override
  String get apply => 'Applica';

  @override
  String get template => 'Modello';

  @override
  String get addToFavourites => 'Aggiungi ai preferiti';

  @override
  String get removeFromFavourites => 'Rimuovi dai preferiti';

  @override
  String get savedToFavourites => 'Salvato nei preferiti';

  @override
  String get removedFromFavourites => 'Rimosso dai preferiti';

  @override
  String get shareTemplatePreview => 'Condividi anteprima del modello';

  @override
  String get designPreview => 'Anteprima del design';

  @override
  String get original => 'Originale';

  @override
  String get alternate => 'Alternativo';

  @override
  String get photoWillReplace =>
      'La tua foto sostituirà l’immagine di esempio.';

  @override
  String get specifications => 'Specifiche';

  @override
  String get specOrientation => 'Orientamento';

  @override
  String get specShape => 'Forma';

  @override
  String get specPhotoLayout => 'Layout foto';

  @override
  String get specDesignStyle => 'Stile del design';

  @override
  String get specBorder => 'Bordo';

  @override
  String get whatsIncluded => 'Cosa include';

  @override
  String get youMightAlsoLike => 'Potrebbe piacerti anche';

  @override
  String get unlockPremium => 'Sblocca Premium';

  @override
  String get useThisTemplate => 'Usa questo modello';

  @override
  String get exploreFreeTemplates => 'Vedi i modelli gratuiti';

  @override
  String get postmarkStudio => 'Postmark Studio';

  @override
  String get unlockAllDesigns => 'Sblocca tutti i design';

  @override
  String get unlockAllDesignsBody =>
      'Accesso illimitato a tutti i modelli da collezione, ai bordi esclusivi e alle edizioni di viaggio.';

  @override
  String get unlockAndUse => 'Sblocca e usa questo modello';

  @override
  String get planYearly => 'Annuale';

  @override
  String get planMonthly => 'Mensile';

  @override
  String get planWeekly => 'Settimanale';

  @override
  String pricePerYear(String price) {
    return '$price / anno';
  }

  @override
  String pricePerMonth(String price) {
    return '$price / mese';
  }

  @override
  String pricePerWeek(String price) {
    return '$price / sett.';
  }

  @override
  String designCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n design',
      one: '$n design',
    );
    return '$_temp0';
  }

  @override
  String get newStamp => 'Nuovo francobollo';

  @override
  String get chooseYourPhoto => 'Scegli la tua foto.';

  @override
  String get chooseYourPhotoBody =>
      'Scegli un momento da trasformare in francobollo.';

  @override
  String get yourSelectedTemplate => 'Il modello scelto';

  @override
  String get change => 'Cambia';

  @override
  String get chooseFromGallery => 'Scegli dalla galleria';

  @override
  String get selectFromPhotos => 'Scegli tra le tue foto';

  @override
  String get takeAPhoto => 'Scatta una foto';

  @override
  String get captureNewMoment => 'Cattura un nuovo momento';

  @override
  String get recentPhotos => 'Foto recenti';

  @override
  String get recent => 'Recenti';

  @override
  String get albums => 'Album';

  @override
  String get photos => 'Foto';

  @override
  String get screenshots => 'Screenshot';

  @override
  String get noPhotosYet => 'Ancora nessuna foto.';

  @override
  String get noPhotosYetBody =>
      'Scegli una foto dal dispositivo o cattura un nuovo momento.';

  @override
  String get selectedPhoto => 'Foto scelta';

  @override
  String get removeSelectedPhoto => 'Rimuovi la foto scelta';

  @override
  String get photoStaysOnDevice => 'La tua foto resta sul tuo dispositivo.';

  @override
  String get photoAlbums => 'Album di foto';

  @override
  String get chooseMorePhotos => 'Scegli altre foto';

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
      one: '$n foto',
    );
    return '$_temp0';
  }

  @override
  String photoTile(int n) {
    return 'Foto $n';
  }

  @override
  String get closeCamera => 'Chiudi fotocamera';

  @override
  String get flash => 'Flash';

  @override
  String get auto => 'Auto';

  @override
  String get on => 'Sì';

  @override
  String get off => 'No';

  @override
  String get toggleGrid => 'Mostra o nascondi la griglia';

  @override
  String get moreCameraOptions => 'Altre opzioni della fotocamera';

  @override
  String get timer => 'Timer';

  @override
  String get grid => 'Griglia';

  @override
  String get aspectRatio => 'Proporzioni';

  @override
  String get cameraSettings => 'Impostazioni fotocamera';

  @override
  String get cameraAccessNeeded => 'Serve l’accesso alla fotocamera';

  @override
  String get cameraAccessNeededBody =>
      'Consenti l’uso della fotocamera per scattare una foto per il tuo francobollo.';

  @override
  String get tryAgain => 'Riprova';

  @override
  String get useGallery => 'Usa galleria';

  @override
  String get openPhotoSelection => 'Apri la selezione foto';

  @override
  String get capturePhoto => 'Scatta foto';

  @override
  String get switchCamera => 'Passa tra fotocamera anteriore e posteriore';

  @override
  String get photoMode => 'Foto';

  @override
  String get portraitMode => 'Ritratto';

  @override
  String get cameraFailed => 'Impossibile scattare la foto. Riprova.';

  @override
  String labelValue(String label, String value) {
    return '$label: $value';
  }

  @override
  String get retake => 'Rifai';

  @override
  String get editPhoto => 'Modifica foto';

  @override
  String get replace => 'Sostituisci';

  @override
  String get replacePhoto => 'Sostituisci foto';

  @override
  String get takeNewPhoto => 'Scatta una nuova foto';

  @override
  String get stampShape => 'Forma del francobollo';

  @override
  String get stampSize => 'Misura del francobollo';

  @override
  String get shapePortrait => 'Verticale';

  @override
  String get shapeLandscape => 'Orizzontale';

  @override
  String get shapeSquare => 'Quadrato';

  @override
  String get shapeCircle => 'Cerchio';

  @override
  String get sizeSmall => 'Piccolo';

  @override
  String get sizeMedium => 'Medio';

  @override
  String get sizeLarge => 'Grande';

  @override
  String sizeInMm(String width, String height) {
    return '$width×$height mm';
  }

  @override
  String get chooseAStyle => 'Scegli uno stile';

  @override
  String get seeAllTitle => 'Vedi tutto';

  @override
  String get continueToEditor => 'Vai all’editor';

  @override
  String get reset => 'Reimposta';

  @override
  String get crop => 'Ritaglia';

  @override
  String get rotate => 'Ruota';

  @override
  String get flip => 'Rifletti';

  @override
  String get brightness => 'Luminosità';

  @override
  String get contrast => 'Contrasto';

  @override
  String get saturation => 'Saturazione';

  @override
  String timerSeconds(int n) {
    return '${n}s';
  }

  @override
  String get stampSetup => 'Formato del francobollo';

  @override
  String get makeItYours => 'Rendilo tuo';

  @override
  String get shapeYourStamp => 'Dai forma al francobollo.';

  @override
  String get shapeYourStampBody =>
      'Scegli un formato che dia carattere al tuo ricordo.';

  @override
  String get livePreview => 'Anteprima dal vivo';

  @override
  String get chooseYourShape => 'Scegli la forma';

  @override
  String get selectYourSize => 'Scegli la misura';

  @override
  String get customSize => 'Misura personalizzata';

  @override
  String get sizeSmallHint => 'Compatto';

  @override
  String get sizeMediumHint => 'Consigliato';

  @override
  String get sizeLargeHint => 'Più dettagli';

  @override
  String get photoFraming => 'Inquadratura della foto';

  @override
  String get adjustPhoto => 'Regola foto';

  @override
  String get adjustPhotoHint => 'Trascina o pizzica la foto per posizionarla';

  @override
  String get done => 'Fatto';

  @override
  String get fillFrame => 'Riempi';

  @override
  String get fillFrameHint => 'Da bordo a bordo';

  @override
  String get fitPhoto => 'Adatta foto';

  @override
  String get fitPhotoHint => 'Immagine intera';

  @override
  String get detailShape => 'Forma';

  @override
  String get detailSize => 'Misura';

  @override
  String get detailRatio => 'Proporzioni';

  @override
  String get detailExport => 'Esporta';

  @override
  String get printAndWeb => 'Stampa e web';

  @override
  String get templateDefaultsRestored => 'Valori del modello ripristinati';

  @override
  String get premiumCustomDimensions => 'Dimensioni personalizzate Premium';

  @override
  String get customStampSize => 'Misura personalizzata del francobollo';

  @override
  String get lockRatio => 'Blocca proporzioni';

  @override
  String get width => 'Larghezza';

  @override
  String get height => 'Altezza';

  @override
  String recommendedRange(String min, String max, String unit) {
    return 'Intervallo consigliato: $min – $max $unit.';
  }

  @override
  String widthOutOfRange(String min, String max, String unit) {
    return 'La larghezza deve essere $min – $max $unit.';
  }

  @override
  String heightOutOfRange(String min, String max, String unit) {
    return 'L’altezza deve essere $min – $max $unit.';
  }

  @override
  String get applySize => 'Applica misura';

  @override
  String get customSizeApplied => 'Misura personalizzata applicata';

  @override
  String get editor => 'Editor';

  @override
  String get closeEditor => 'Chiudi editor';

  @override
  String get undo => 'Annulla ultima modifica';

  @override
  String get redo => 'Ripeti modifica';

  @override
  String get lightWorkspace => 'Area di lavoro chiara';

  @override
  String get darkWorkspace => 'Area di lavoro scura';

  @override
  String get moreEditorOptions => 'Altre opzioni dell’editor';

  @override
  String get zoomIn => 'Ingrandisci';

  @override
  String get zoomOut => 'Riduci';

  @override
  String get fit => 'Adatta';

  @override
  String get layers => 'Livelli';

  @override
  String get showGuides => 'Mostra guide';

  @override
  String get hideGuides => 'Nascondi guide';

  @override
  String get resetDesign => 'Reimposta design';

  @override
  String get saveDraft => 'Salva bozza';

  @override
  String get saveDraftMenu => 'Salva bozza';

  @override
  String get draftSaved => 'Bozza salvata sul dispositivo';

  @override
  String get selectPhotoLayer => 'Scegli il livello della foto';

  @override
  String get selectCaptionLayer => 'Modifica il testo della didascalia';

  @override
  String get editCaption => 'Modifica didascalia';

  @override
  String get toolPhoto => 'Foto';

  @override
  String get toolFrame => 'Cornice';

  @override
  String get toolBorder => 'Bordo';

  @override
  String get toolBackground => 'Sfondo';

  @override
  String get toolText => 'Testo';

  @override
  String get toolElements => 'Elementi';

  @override
  String get toolEffects => 'Effetti';

  @override
  String get toolLayout => 'Layout';

  @override
  String get photoAdjustments => 'Regolazioni foto';

  @override
  String get restoreOriginal => 'Ripristina originale';

  @override
  String get photoRestored => 'Foto ripristinata';

  @override
  String get flipHorizontal => 'Rifletti O';

  @override
  String get flipVertical => 'Rifletti V';

  @override
  String get warmth => 'Calore';

  @override
  String get stampFrame => 'Cornice del francobollo';

  @override
  String get frameClassic => 'Classico';

  @override
  String get frameMinimal => 'Minimal';

  @override
  String get frameDouble => 'Doppio';

  @override
  String get frameOrnate => 'Ornato';

  @override
  String get perforatedBorder => 'Bordo dentellato';

  @override
  String get edgeStyle => 'Stile del bordo';

  @override
  String get edgeClassic => 'Dentellatura classica';

  @override
  String get edgeFine => 'Dentellatura fine';

  @override
  String get edgeScalloped => 'Smerlato';

  @override
  String get edgeStraight => 'Dritto';

  @override
  String get stampPaperColour => 'Colore della carta';

  @override
  String get artworkOnly => 'Solo il design';

  @override
  String get paperWhite => 'Carta bianca';

  @override
  String get paperIvory => 'Carta avorio caldo';

  @override
  String get paperBlush => 'Carta rosa pallido';

  @override
  String get paperPeach => 'Carta pesca';

  @override
  String get paperSage => 'Carta salvia';

  @override
  String get paperButter => 'Carta giallo burro';

  @override
  String get typographyCaptions => 'Tipografia e didascalie';

  @override
  String get cycleCaption => 'Cambia didascalia';

  @override
  String get fontSerif => 'Instrument Serif';

  @override
  String get fontSans => 'Manrope';

  @override
  String get fontItalic => 'Corsivo editoriale';

  @override
  String get postalDetails => 'Dettagli postali e adesivi';

  @override
  String get tapToToggle => 'Tocca per attivare';

  @override
  String get postmarkSeal => 'Timbro postale';

  @override
  String get destinationBadge => 'Distintivo destinazione';

  @override
  String get botanicalPack => 'Pacchetto botanico';

  @override
  String get photoEffects => 'Effetti foto';

  @override
  String get photoOnly => 'Solo foto';

  @override
  String get effectNatural => 'Naturale';

  @override
  String get effectWarm => 'Pellicola calda';

  @override
  String get effectVintage => 'Vintage tenue';

  @override
  String get effectMatte => 'Opaco';

  @override
  String get effectBw => 'B/N';

  @override
  String get compositionLayout => 'Composizione';

  @override
  String get preservesPhoto => 'Conserva la foto';

  @override
  String get layoutClassic => 'Francobollo classico';

  @override
  String get layoutFull => 'Foto intera';

  @override
  String get layoutEditorial => 'Editoriale';

  @override
  String get stampLayers => 'Livelli del francobollo';

  @override
  String get layerPostmark => 'Decorazione timbro postale';

  @override
  String get layerTitle => 'Titolo e data';

  @override
  String get layerFrame => 'Cornice interna';

  @override
  String get layerPhoto => 'Foto principale';

  @override
  String get layerPaper => 'Sfondo carta';

  @override
  String showLayer(String name) {
    return 'Mostra $name';
  }

  @override
  String hideLayer(String name) {
    return 'Nascondi $name';
  }

  @override
  String styleCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n stili',
      one: '$n stile',
    );
    return '$_temp0';
  }

  @override
  String get saveStamp => 'Salva francobollo';

  @override
  String get saving => 'Salvataggio...';

  @override
  String get stampName => 'Nome del francobollo';

  @override
  String get stampNameHint => 'Dai un nome al francobollo';

  @override
  String get clearStampName => 'Cancella il nome del francobollo';

  @override
  String get date => 'Data';

  @override
  String get location => 'Luogo';

  @override
  String get addLocation => 'Aggiungi luogo';

  @override
  String get saveToCollection => 'Salva in una raccolta';

  @override
  String get newCollection => 'Nuova raccolta';

  @override
  String get collectionName => 'Nome della raccolta';

  @override
  String get collectionNameHint => 'es. Estate 2026';

  @override
  String get createCollectionButton => 'Crea raccolta';

  @override
  String get untitledStamp => 'Francobollo senza titolo';

  @override
  String createdNamed(String name) {
    return '“$name” creata';
  }

  @override
  String savedTo(String name) {
    return 'Salvato in $name';
  }

  @override
  String get stampSavedLocally => 'Francobollo salvato sul dispositivo';

  @override
  String get stampNotSaved => 'Impossibile salvare il francobollo. Riprova.';

  @override
  String get collectionNotCreated => 'Impossibile creare la raccolta. Riprova.';

  @override
  String get myCollections => 'Le mie raccolte';

  @override
  String get createNewCollection => 'Crea una nuova raccolta';

  @override
  String get searchCollections => 'Cerca nelle raccolte';

  @override
  String get gridView => 'Vista griglia';

  @override
  String get listView => 'Vista elenco';

  @override
  String get sortCollections => 'Ordina raccolte';

  @override
  String get sortRecent => 'Recenti';

  @override
  String get sortRecentLong => 'Aggiornati di recente';

  @override
  String get sortNewest => 'Più recenti';

  @override
  String get sortAlphabetical => 'Alfabetico';

  @override
  String get sortAlphabeticalShort => 'A–Z';

  @override
  String get noAlbumsTitle => 'Dai una casa ai tuoi ricordi.';

  @override
  String get noAlbumsBody =>
      'Riunisci i francobolli preferiti in album personali.';

  @override
  String noAlbumsMatch(String text) {
    return 'Nessuna raccolta corrisponde a “$text”.';
  }

  @override
  String get unsorted => 'Da ordinare';

  @override
  String get unsortedBody => 'In attesa di un album';

  @override
  String get organize => 'Organizza';

  @override
  String collectionOptions(String name) {
    return 'Opzioni della raccolta $name';
  }

  @override
  String get favourited => 'Preferito';

  @override
  String get rename => 'Rinomina';

  @override
  String get changeCover => 'Cambia copertina';

  @override
  String get favourite => 'Preferito';

  @override
  String get removeFavourite => 'Rimuovi preferito';

  @override
  String get deleteAlbum => 'Elimina album';

  @override
  String addedToFavourites(String name) {
    return '“$name” aggiunto ai preferiti';
  }

  @override
  String renamedTo(String name) {
    return 'Rinominato in “$name”';
  }

  @override
  String updatedCover(String name) {
    return 'Copertina di “$name” aggiornata';
  }

  @override
  String get newCollectionTitle => 'Nuova raccolta';

  @override
  String get renameCollection => 'Rinomina raccolta';

  @override
  String get saveName => 'Salva nome';

  @override
  String get albumName => 'Nome dell’album';

  @override
  String get albumNameHint => 'es. Cartoline d’estate';

  @override
  String get coverPalette => 'Colori della copertina';

  @override
  String get tintBlush => 'Tinta rosa pallido';

  @override
  String get tintSage => 'Tinta salvia';

  @override
  String get tintButter => 'Tinta burro';

  @override
  String get tintPaper => 'Tinta carta';

  @override
  String get untitledAlbum => 'Album senza titolo';

  @override
  String get changeCoverTitle => 'Cambia copertina';

  @override
  String get giveAlbumName => 'Dai un nome al tuo album';

  @override
  String get coverStyle => 'Stile della copertina';

  @override
  String get useYourOwnPhoto => 'Usa una tua foto';

  @override
  String get addDescription => 'Aggiungi descrizione (facoltativa)';

  @override
  String get descriptionHint => 'Nota facoltativa su questo album';

  @override
  String get coverFromGallery => 'Scegli una foto dalla galleria';

  @override
  String get coverCycle => 'Cambia copertina inclusa';

  @override
  String get coverPhotoUpdated => 'Foto di copertina aggiornata';

  @override
  String get albumNotSaved => 'Impossibile salvare la modifica. Riprova.';

  @override
  String get coverClassic => 'Classico';

  @override
  String get coverTravel => 'Viaggio';

  @override
  String get coverMinimal => 'Minimal';

  @override
  String get coverFloral => 'Floreale';

  @override
  String get coverArtistic => 'Artistico';

  @override
  String get coverVintage => 'Vintage';

  @override
  String get justNow => 'Proprio ora';

  @override
  String minutesAgo(int n) {
    return '$n min fa';
  }

  @override
  String hoursAgo(int n) {
    return '$n h fa';
  }

  @override
  String daysAgo(int n) {
    return '$n g fa';
  }

  @override
  String weeksAgo(int n) {
    return '$n sett. fa';
  }

  @override
  String monthsAgo(int n) {
    return '$n mesi fa';
  }

  @override
  String yearsAgo(int n) {
    return '$n anni fa';
  }

  @override
  String albumDeleted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Album eliminato · $n francobolli spostati in Da ordinare',
      one: 'Album eliminato · $n francobollo spostato in Da ordinare',
      zero: 'Album eliminato',
    );
    return '$_temp0';
  }

  @override
  String get collectionMenu => 'Opzioni della raccolta';

  @override
  String get editCollection => 'Modifica raccolta';

  @override
  String get renameCollectionTitle => 'Rinomina raccolta';

  @override
  String get deleteCollection => 'Elimina raccolta';

  @override
  String get collectionCoverUpdated => 'Copertina della raccolta aggiornata';

  @override
  String get albumDeletedKept => 'Album eliminato · francobolli conservati';

  @override
  String get stampsHeading => 'Francobolli';

  @override
  String get sortStamps => 'Ordina francobolli';

  @override
  String get sortOldest => 'Meno recenti';

  @override
  String get sortName => 'Nome';

  @override
  String get nothingCollected => 'Ancora niente qui.';

  @override
  String get addStamp => 'Aggiungi francobollo';

  @override
  String stampOptions(String name) {
    return 'Opzioni di $name';
  }

  @override
  String get edit => 'Modifica';

  @override
  String get moveToAnother => 'Sposta in un’altra raccolta';

  @override
  String get moveToCollectionMenu => 'Sposta in una raccolta';

  @override
  String get moveToCollection => 'Sposta in una raccolta';

  @override
  String get duplicate => 'Duplica';

  @override
  String get removeFromCollection => 'Rimuovi dalla raccolta';

  @override
  String get deleteStamp => 'Elimina francobollo';

  @override
  String get delete => 'Elimina';

  @override
  String get deleteAlbumTitle => 'Eliminare l’album?';

  @override
  String deleteAlbumBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          'I suoi $n francobolli non vengono eliminati: passano in Da ordinare.',
      one: 'Il suo $n francobollo non viene eliminato: passa in Da ordinare.',
      zero: 'Questo album non contiene francobolli.',
    );
    return '$_temp0';
  }

  @override
  String get deleteStampTitle => 'Eliminare il francobollo?';

  @override
  String get deleteStampBody =>
      'Il francobollo verrà eliminato per sempre dalla tua biblioteca.';

  @override
  String get removeStampBody =>
      'Il francobollo verrà rimosso per sempre dalla tua biblioteca.';

  @override
  String duplicated(String name) {
    return '“$name” duplicato';
  }

  @override
  String removedFromAlbum(String name) {
    return '“$name” rimosso dall’album · francobollo conservato';
  }

  @override
  String deletedNamed(String name) {
    return '“$name” eliminato';
  }

  @override
  String get stampDeleted => 'Francobollo eliminato';

  @override
  String movedTo(String name) {
    return 'Spostato in $name';
  }

  @override
  String get renameStamp => 'Rinomina francobollo';

  @override
  String get toggleFavourite => 'Aggiungi o togli dai preferiti';

  @override
  String get stampAddedToFavourites => 'Aggiunto ai preferiti';

  @override
  String get moreOptionsMenu => 'Altre opzioni';

  @override
  String get openFullScreen => 'Apri l’anteprima a schermo intero';

  @override
  String get closeFullScreen => 'Chiudi lo schermo intero';

  @override
  String get zoomStamp => 'Ingrandisci francobollo';

  @override
  String get share => 'Condividi';

  @override
  String get shareStamp => 'Condividi francobollo';

  @override
  String get instagramStory => 'Storia Instagram';

  @override
  String get instagramPost => 'Post Instagram';

  @override
  String get moreApps => 'Altre app';

  @override
  String get removeLabel => 'Rimuovi etichetta POSTMARK';

  @override
  String get savedToGallery => 'Salvato nella galleria';

  @override
  String get imageUnavailable => 'File immagine non disponibile';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get appearance => 'Aspetto';

  @override
  String get accentColour => 'Colore principale';

  @override
  String get accentCoral => 'Corallo caldo';

  @override
  String get accentLavender => 'Lavanda';

  @override
  String get accentSage => 'Salvia';

  @override
  String get accentButter => 'Burro';

  @override
  String get accentRose => 'Rosa';

  @override
  String get accentTeal => 'Ottanio';

  @override
  String themeApplied(String name) {
    return 'Tema $name applicato';
  }

  @override
  String get editorAppearance => 'Aspetto dell’editor';

  @override
  String get editorAppearanceNote => 'Vale solo per l’editor';

  @override
  String get lightMode => 'Chiaro';

  @override
  String get darkMode => 'Scuro';

  @override
  String get editorSetLight => 'Editor in modalità chiara';

  @override
  String get editorSetDark => 'Editor in modalità scura';

  @override
  String get storageAndBackup => 'Spazio e backup';

  @override
  String get backupAndRestore => 'Backup e ripristino';

  @override
  String get googleDrive => 'Google Drive';

  @override
  String get localStorage => 'Spazio locale';

  @override
  String get calculating => 'Calcolo...';

  @override
  String storageUsed(String size) {
    return '$size usati';
  }

  @override
  String get storageRefreshed => 'Spazio locale aggiornato';

  @override
  String get preferences => 'Preferenze';

  @override
  String get hapticFeedback => 'Feedback aptico';

  @override
  String get hapticsOn => 'Feedback aptico attivato';

  @override
  String get hapticsOff => 'Feedback aptico disattivato';

  @override
  String get exportFormat => 'Formato di esportazione';

  @override
  String exportFormatSet(String format) {
    return 'Esportazione predefinita: $format';
  }

  @override
  String get autoSaveDrafts => 'Salva bozze in automatico';

  @override
  String get autoSaveOn => 'Salvataggio automatico delle bozze attivato';

  @override
  String get autoSaveOff => 'Salvataggio automatico delle bozze disattivato';

  @override
  String get appLanguage => 'Lingua dell’app';

  @override
  String languageSet(String name) {
    return 'Lingua: $name';
  }

  @override
  String get postmarkPremium => 'POSTMARK Premium';

  @override
  String get managePremium => 'Gestisci Premium';

  @override
  String get aboutAndSupport => 'Info e assistenza';

  @override
  String get privacyPolicy => 'Informativa sulla privacy';

  @override
  String get termsOfService => 'Termini di servizio';

  @override
  String get contactSupport => 'Contatta l’assistenza';

  @override
  String get ratePostmark => 'Valuta POSTMARK';

  @override
  String get appVersionLabel => 'Versione dell’app';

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
  String get notConnected => 'Non connesso';

  @override
  String get driveConnected => 'Connesso';

  @override
  String get connectDrive => 'Connetti Drive';

  @override
  String get disconnect => 'Disconnetti';

  @override
  String get driveNowConnected => 'Google Drive connesso';

  @override
  String get driveNowDisconnected => 'Google Drive disconnesso';

  @override
  String get driveNotSetUp =>
      'Il backup su Google Drive non è ancora disponibile in questa versione.';

  @override
  String get driveOffline =>
      'Nessuna connessione a internet. Riprova quando sei online.';

  @override
  String get driveFull => 'Il tuo Google Drive è pieno.';

  @override
  String get driveAccessLost =>
      'Google Drive ha bisogno del tuo permesso. Connettilo di nuovo.';

  @override
  String get driveUnknown =>
      'Qualcosa è andato storto con Google Drive. Riprova più tardi.';

  @override
  String get appDataBackup => 'Backup dei dati';

  @override
  String get lastBackup => 'Ultimo backup';

  @override
  String get never => 'Mai';

  @override
  String get backupSize => 'Misura';

  @override
  String get backupStatus => 'Stato';

  @override
  String get notBackedUp => 'Nessun backup';

  @override
  String get backupSuccess => 'Riuscito';

  @override
  String get backUpNow => 'Esegui backup';

  @override
  String get backingUp => 'Backup in corso...';

  @override
  String backingUpPercent(String percent) {
    return 'Backup in corso... $percent';
  }

  @override
  String get backupFailed => 'Non riuscito';

  @override
  String get backupSaved => 'Backup salvato su Google Drive';

  @override
  String backupSavedWithout(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Backup salvato senza $n francobolli con foto mancante',
      one: 'Backup salvato senza $n francobollo con foto mancante',
    );
    return '$_temp0';
  }

  @override
  String get connectDriveFirst => 'Connetti prima Google Drive per il backup';

  @override
  String get automaticBackup => 'Backup automatico';

  @override
  String get automaticBackupOn => 'Backup automatico attivato';

  @override
  String get automaticBackupOff => 'Backup automatico disattivato';

  @override
  String get frequency => 'Frequenza';

  @override
  String get daily => 'Giornaliero';

  @override
  String get weekly => 'Settimanale';

  @override
  String frequencySet(String name) {
    return 'Frequenza del backup: $name';
  }

  @override
  String get previousBackups => 'Backup precedenti';

  @override
  String backupCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n backup',
      one: '$n backup',
    );
    return '$_temp0';
  }

  @override
  String get noBackupsYet => 'Ancora nessun backup.';

  @override
  String get backupActions => 'Azioni del backup';

  @override
  String get backupOptions => 'Opzioni del backup';

  @override
  String get backupDeleted => 'Backup eliminato';

  @override
  String get restoreBackup => 'Ripristina backup';

  @override
  String get restoreBackupBody =>
      'Ripristinare questo backup? La tua raccolta attuale verrà sostituita.';

  @override
  String get restoringBackup => 'Ripristino di francobolli e raccolte...';

  @override
  String get phoneFull =>
      'Non c’è abbastanza spazio libero su questo telefono.';

  @override
  String get backupTooNew => 'Aggiorna POSTMARK per ripristinare questo backup';

  @override
  String get backupDamaged =>
      'Questo backup è danneggiato e non può essere ripristinato. La tua raccolta non è cambiata.';

  @override
  String get backupBusy => 'Attendi la fine del backup.';

  @override
  String get backupRestored => 'Raccolta ripristinata';

  @override
  String get closePremium => 'Chiudi Premium';

  @override
  String get premiumHeadline => 'Rendi ogni ricordo\nstraordinario.';

  @override
  String get premiumSubtitle =>
      'Sblocca design esclusivi e più libertà creativa.';

  @override
  String get benefitTemplates => 'Modelli esclusivi';

  @override
  String get benefitTemplatesNote => 'L’intera biblioteca Premium.';

  @override
  String get benefitDesigns => 'Design avanzati';

  @override
  String get benefitDesignsNote => 'Cornici e trame speciali.';

  @override
  String get benefitFreedom => 'Libertà creativa';

  @override
  String get benefitFreedomNote => 'Misure e caratteri su misura.';

  @override
  String get benefitExport => 'Esportazione HD';

  @override
  String get benefitExportNote => 'Immagini più grandi e nitide.';

  @override
  String get bestValue => 'Più conveniente';

  @override
  String get yearlyAccess => 'Accesso annuale ricorrente';

  @override
  String get monthlyAccess => 'Accesso mensile ricorrente';

  @override
  String get weeklyAccess => 'Accesso settimanale ricorrente';

  @override
  String get yearlyBilling =>
      'Addebito annuale ricorrente con Google Play. Annulla quando vuoi.';

  @override
  String get monthlyBilling =>
      'Addebito mensile ricorrente con Google Play. Annulla quando vuoi.';

  @override
  String get weeklyBilling =>
      'Addebito settimanale ricorrente con Google Play. Annulla quando vuoi.';

  @override
  String openingBilling(String plan) {
    return 'Apertura di Google Play ($plan)';
  }

  @override
  String get checkingPurchases => 'Controllo degli acquisti di Google Play...';

  @override
  String get restorePurchases => 'Ripristina acquisti';

  @override
  String get currentPlan => 'Piano attuale';

  @override
  String get premiumWelcome => 'Ti diamo il benvenuto in POSTMARK Premium';

  @override
  String get premiumRestored => 'Il tuo Premium è attivo';

  @override
  String planChanged(String plan) {
    return 'Il tuo piano ora è: $plan';
  }

  @override
  String get alreadyYourPlan => 'È già il tuo piano';

  @override
  String get haveCode => 'Hai un codice?';

  @override
  String get reviewCode => 'Codice';

  @override
  String get wrongCode =>
      'Questo codice non è corretto. Controllalo e riprova.';

  @override
  String get reviewAccessOn => 'Premium è attivo (accesso per revisione)';

  @override
  String get turnOff => 'Disattiva';

  @override
  String get reviewAccessOff => 'L’accesso per revisione è disattivato';

  @override
  String get noPurchasesFound => 'Nessun acquisto trovato';

  @override
  String get purchasePending =>
      'Il pagamento è in sospeso. Premium si sblocca quando arriva.';

  @override
  String get purchaseFailed =>
      'L’acquisto non è andato a buon fine. Puoi riprovare.';

  @override
  String get storeUnavailable =>
      'Google Play non è disponibile al momento. Riprova più tardi.';

  @override
  String get terms => 'Termini';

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
    return '$name (copia)';
  }

  @override
  String get newAlbumTag => 'NUOVO';

  @override
  String get albumTagFallback => 'ALBUM';

  @override
  String sliderValue(String label, String value) {
    return '$label $value';
  }

  @override
  String get albumRecent => 'Recenti';

  @override
  String get albumCamera => 'Fotocamera';

  @override
  String get albumFavourites => 'Preferiti';

  @override
  String get albumDownloads => 'Download';

  @override
  String get photoNotOpened =>
      'Impossibile aprire questa foto. Provane un’altra.';

  @override
  String get noRoomForPhoto =>
      'Non c’è spazio per questa foto. Libera spazio e riprova.';

  @override
  String get continueDraft => 'Continuare la bozza?';

  @override
  String get draftOrNew =>
      'Hai un francobollo non finito. Iniziandone uno nuovo verrà eliminato.';

  @override
  String get draftOrEdit =>
      'Hai un francobollo non finito. Modificando questo verrà eliminato.';

  @override
  String get draftOrStartOver =>
      'Questo francobollo ha modifiche non salvate. Ricominciando verranno eliminate.';

  @override
  String get startNew => 'Inizia nuovo';

  @override
  String get editThisOne => 'Modifica questo';

  @override
  String get startOver => 'Ricomincia';

  @override
  String get draftNotSaved =>
      'Impossibile salvare la bozza. Libera spazio e riprova.';

  @override
  String get effectVivid => 'Vivido';

  @override
  String get effectCinema => 'Cinema';

  @override
  String get effectCoolMist => 'Nebbia fredda';

  @override
  String get effectRose => 'Rosa';

  @override
  String get effectSepia => 'Seppia';

  @override
  String get effectDusk => 'Crepuscolo';

  @override
  String get saveChangesTitle => 'Salvare le modifiche?';

  @override
  String get saveChangesBody => 'Non sono ancora in una bozza.';

  @override
  String get discard => 'Scarta';

  @override
  String get madeWithPostmark => 'Creato con POSTMARK';

  @override
  String get preparingImage => 'Preparazione del francobollo…';

  @override
  String get galleryRefused =>
      'Per salvare i francobolli, consenti a POSTMARK di aggiungere foto nelle impostazioni del telefono.';

  @override
  String get noRoomForStamp =>
      'Non c’è spazio per questo francobollo. Libera spazio e riprova.';

  @override
  String get imageNotMade => 'Impossibile creare l’immagine. Riprova.';

  @override
  String get bookView => 'Vista libro';

  @override
  String get previousPage => 'Pagina precedente';

  @override
  String get nextPage => 'Pagina successiva';

  @override
  String openingOf(String n, String total) {
    return '$n / $total';
  }

  @override
  String openingLabel(String n, String total) {
    return 'Pagine $n di $total';
  }

  @override
  String bookPage(String n) {
    return 'Pagina $n';
  }

  @override
  String get titlePage => 'Frontespizio';

  @override
  String bookImprint(String stamps, String years) {
    return '$stamps · $years';
  }

  @override
  String yearRange(String from, String to) {
    return '$from–$to';
  }

  @override
  String get styleArtistic => 'Artistico';

  @override
  String get styleMemories => 'Ricordi';

  @override
  String get styleCute => 'Carino';

  @override
  String get styleSpecialMoments => 'Momenti speciali';

  @override
  String get styleNature => 'Natura';

  @override
  String get styleDecorative => 'Decorativo';

  @override
  String get styleModern => 'Moderno';

  @override
  String get styleWarm => 'Caldo';

  @override
  String get styleEditorial => 'Editoriale';

  @override
  String get styleClean => 'Pulito';

  @override
  String get shapeRectangular => 'Rettangolare';

  @override
  String get orientationVertical => 'Verticale';

  @override
  String get orientationHorizontal => 'Orizzontale';

  @override
  String get layoutFramed => 'Incorniciato';

  @override
  String get layoutFullFrame => 'A tutta cornice';

  @override
  String get layoutDoubleFrame => 'Doppia cornice';

  @override
  String get borderPerforated => 'Dentellato';

  @override
  String get featureBorder => 'Bordo dentellato';

  @override
  String get featurePostmark => 'Decorazione timbro postale';

  @override
  String get featureDate => 'Data personalizzata';

  @override
  String get featureText => 'Testo modificabile';

  @override
  String get featurePhoto => 'Foto sostituibile';

  @override
  String get featureSerif => 'Didascalia con grazie';

  @override
  String get featureTravelType => 'Tipografia di viaggio';

  @override
  String get featureAtelierType => 'Tipografia d’atelier';

  @override
  String get sortPopular => 'Popolari';

  @override
  String get sortRecentlyAdded => 'Aggiunti di recente';

  @override
  String templateCollection(String category) {
    return 'Collezione $category';
  }

  @override
  String get aboutSundayMemories =>
      'Calde mattine del fine settimana, tavolini al sole e una cornice quieta e senza tempo.';

  @override
  String get aboutSomewhereBeautiful =>
      'Per i luoghi, i viaggi e i momenti che non vuoi mai dimenticare.';

  @override
  String get aboutLittleBlooms =>
      'Steli freschi e luce morbida, pressati con delicatezza sulla pagina.';

  @override
  String get aboutModernMoments =>
      'Linee pulite e spazi aperti per le scene quotidiane che ami.';

  @override
  String get aboutDearSummer =>
      'Giornate lunghe, capelli salati e gli amici che le hanno rese dorate.';

  @override
  String get aboutGoldenHour =>
      'Morbida luce serale, sottili linee editoriali e proporzioni da galleria.';

  @override
  String get aboutPressedLinen =>
      'Verdi quieti su lino morbido, per giornate lente e semplici.';

  @override
  String get aboutEveningToast =>
      'Tavole a lume di candela e calici alzati, da conservare negli anni.';

  @override
  String get aboutWildflowerPost =>
      'Una passeggiata nell’erba alta, spedita a casa con amore.';

  @override
  String get aboutSomewhereNew =>
      'Aria alpina, strade aperte e timbri postali nitidi per il tuo prossimo viaggio.';

  @override
  String get aboutVintageAir =>
      'Toni schiariti dal sole dei giorni d’oro della posta aerea.';

  @override
  String get aboutCoastalPost =>
      'Gradini luminosi, acqua blu e una cartolina dalla riva.';

  @override
  String get aboutBotanical =>
      'Una pagina di fiori pressati per giardini, mercati e bouquet.';

  @override
  String get aboutCleanFrame =>
      'Solo la tua foto, una linea sottile e tanto spazio per respirare.';

  @override
  String get aboutAtelier =>
      'Toni da galleria e carta calda per le tue foto più intense.';

  @override
  String get aboutKeepsake =>
      'Per le serate di cui parlerai ancora l’anno prossimo.';

  @override
  String get linkUnavailable => 'Non ancora disponibile in questa versione.';

  @override
  String get linkNotOpened => 'Impossibile aprire la pagina. Riprova.';

  @override
  String supportAddress(String address) {
    return 'Scrivici a $address';
  }
}
