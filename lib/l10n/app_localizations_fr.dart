// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Postmark';

  @override
  String get brandName => 'POSTMARK';

  @override
  String get cancel => 'Annuler';

  @override
  String get save => 'Enregistrer';

  @override
  String get close => 'Fermer';

  @override
  String get back => 'Retour';

  @override
  String get premium => 'Premium';

  @override
  String get navHome => 'Accueil';

  @override
  String get navExplore => 'Explorer';

  @override
  String get navCreate => 'Créer';

  @override
  String get navCollection => 'Collection';

  @override
  String get navSettings => 'Réglages';

  @override
  String get createNewStamp => 'Créer un nouveau timbre';

  @override
  String percentValue(int value) {
    return '$value %';
  }

  @override
  String get skip => 'Passer';

  @override
  String get continueLabel => 'Continuer';

  @override
  String get getStarted => 'Commencer';

  @override
  String get tagline => 'Rendez vos moments mémorables.';

  @override
  String get preparingMemories => 'Préparation de vos souvenirs';

  @override
  String onboardingStep(int step, int total) {
    return 'Page $step sur $total';
  }

  @override
  String get onboarding1Title => 'Vos photos,\nréinventées en timbres.';

  @override
  String get onboarding1Body =>
      'Transformez vos moments préférés en jolis petits souvenirs. Créez des timbres personnalisés dans des styles qui vous ressemblent.';

  @override
  String get onboarding2Title => 'Petits moments.\nJoliment réunis.';

  @override
  String get onboarding2Body =>
      'Créez vos propres albums, rangez vos timbres préférés et bâtissez une collection de souvenirs précieux.';

  @override
  String get onboarding3Title => 'Vos souvenirs,\ntoujours à vous.';

  @override
  String get onboarding3Body =>
      'Vos timbres restent sur votre appareil. Sauvegardez votre collection sur Google Drive et restaurez-la quand vous voulez.';

  @override
  String get travelCollection => 'Collection Voyage';

  @override
  String get momentsAndPlaces => 'Moments et lieux';

  @override
  String memoriesCount(String n) {
    return '$n souvenirs';
  }

  @override
  String get travels => 'Voyages';

  @override
  String get family => 'Famille';

  @override
  String get moments => 'Moments';

  @override
  String get privateAlbum => 'Album privé';

  @override
  String get onDevice => 'Sur l’appareil';

  @override
  String get backup => 'Sauvegarde';

  @override
  String get restore => 'Restaurer';

  @override
  String get storedOnDevice =>
      'Stocké sur votre appareil. Sauvegardé quand vous le décidez.';

  @override
  String get yourMemoryStudio => 'Votre atelier de souvenirs';

  @override
  String get homeTitle => 'Créez quelque chose de mémorable.';

  @override
  String get homeSubtitle =>
      'Transformez vos photos préférées en timbres de collection.';

  @override
  String get nextMemoryAwaits => 'Votre prochain souvenir vous attend.';

  @override
  String get createStamp => 'Créer un timbre';

  @override
  String get exploreTemplates => 'Explorer les modèles';

  @override
  String get findYourStyle => 'Trouvez votre style';

  @override
  String get seeAll => 'Tout voir';

  @override
  String get viewAll => 'Tout afficher';

  @override
  String get yourCollection => 'Votre collection';

  @override
  String get memoriesWillLiveHere => 'Vos souvenirs vivront ici.';

  @override
  String get createCollection => 'Créer une collection';

  @override
  String get styleVintage => 'Vintage';

  @override
  String get styleTravel => 'Voyage';

  @override
  String get styleFloral => 'Floral';

  @override
  String get styleMinimal => 'Minimaliste';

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
      other: '$n timbres',
      one: '$n timbre',
    );
    return '$_temp0';
  }

  @override
  String unsortedStampCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n timbres non classés',
      one: '$n timbre non classé',
    );
    return '$_temp0';
  }

  @override
  String albumsAndStamps(String albums, String stamps) {
    return '$albums · $stamps';
  }

  @override
  String get stampLibrary => 'La bibliothèque de timbres';

  @override
  String get exploreTitle => 'Trouvez votre style.';

  @override
  String get exploreSubtitle => 'De beaux designs pour chaque petit souvenir.';

  @override
  String get searchTemplatesHint => 'Rechercher styles, thèmes...';

  @override
  String get searchTemplatesLabel =>
      'Rechercher des styles et thèmes de timbres';

  @override
  String get clearSearch => 'Effacer la recherche';

  @override
  String get filterAll => 'Tous';

  @override
  String get free => 'Gratuit';

  @override
  String get filter => 'Filtrer';

  @override
  String get editorsPick => 'Notre coup de cœur';

  @override
  String get editorsPickTitle => 'Un petit bout de partout';

  @override
  String get editorsPickBody => 'Une belle collection inspirée du voyage.';

  @override
  String get exploreCollection => 'Explorer la collection';

  @override
  String get exploreDesigns => 'Explorer les designs';

  @override
  String get noStampsFound => 'Aucun timbre trouvé.';

  @override
  String get noStampsFoundBody =>
      'Essayez une autre recherche ou explorez un autre style.';

  @override
  String get freshlyAdded => 'Tout juste ajoutés';

  @override
  String get freshlyAddedBody =>
      'De nouveaux designs pour votre prochain souvenir.';

  @override
  String get newLabel => 'Nouveau';

  @override
  String get filterAndSort => 'Filtrer et trier';

  @override
  String get format => 'Format';

  @override
  String get style => 'Style';

  @override
  String get sortBy => 'Trier par';

  @override
  String get clearAll => 'Tout effacer';

  @override
  String get apply => 'Appliquer';

  @override
  String get template => 'Modèle';

  @override
  String get addToFavourites => 'Ajouter aux favoris';

  @override
  String get removeFromFavourites => 'Retirer des favoris';

  @override
  String get savedToFavourites => 'Ajouté aux favoris';

  @override
  String get removedFromFavourites => 'Retiré des favoris';

  @override
  String get shareTemplatePreview => 'Partager l’aperçu du modèle';

  @override
  String get designPreview => 'Aperçu du design';

  @override
  String get original => 'Original';

  @override
  String get alternate => 'Variante';

  @override
  String get photoWillReplace => 'Votre photo remplacera l’image d’exemple.';

  @override
  String get specifications => 'Caractéristiques';

  @override
  String get specOrientation => 'Orientation';

  @override
  String get specShape => 'Forme';

  @override
  String get specPhotoLayout => 'Disposition photo';

  @override
  String get specDesignStyle => 'Style de design';

  @override
  String get specBorder => 'Bordure';

  @override
  String get whatsIncluded => 'Ce qui est inclus';

  @override
  String get youMightAlsoLike => 'Vous aimerez peut-être aussi';

  @override
  String get unlockPremium => 'Débloquer Premium';

  @override
  String get useThisTemplate => 'Utiliser ce modèle';

  @override
  String get exploreFreeTemplates => 'Voir les modèles gratuits';

  @override
  String get postmarkStudio => 'Postmark Studio';

  @override
  String get unlockAllDesigns => 'Débloquez tous les designs';

  @override
  String get unlockAllDesignsBody =>
      'Accès illimité à tous les modèles de collection, aux bordures signature et aux éditions de voyage.';

  @override
  String get unlockAndUse => 'Débloquer et utiliser ce modèle';

  @override
  String get planYearly => 'Annuel';

  @override
  String get planMonthly => 'Mensuel';

  @override
  String get planWeekly => 'Hebdomadaire';

  @override
  String pricePerYear(String price) {
    return '$price / an';
  }

  @override
  String pricePerMonth(String price) {
    return '$price / mois';
  }

  @override
  String pricePerWeek(String price) {
    return '$price / sem.';
  }

  @override
  String designCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n designs',
      one: '$n design',
    );
    return '$_temp0';
  }

  @override
  String get newStamp => 'Nouveau timbre';

  @override
  String get chooseYourPhoto => 'Choisissez votre photo.';

  @override
  String get chooseYourPhotoBody =>
      'Choisissez un moment que vous aimeriez transformer en timbre.';

  @override
  String get yourSelectedTemplate => 'Votre modèle choisi';

  @override
  String get change => 'Changer';

  @override
  String get chooseFromGallery => 'Choisir dans la galerie';

  @override
  String get selectFromPhotos => 'Choisir parmi vos photos';

  @override
  String get takeAPhoto => 'Prendre une photo';

  @override
  String get captureNewMoment => 'Capturer un nouveau moment';

  @override
  String get recentPhotos => 'Photos récentes';

  @override
  String get recent => 'Récents';

  @override
  String get albums => 'Albums';

  @override
  String get photos => 'Photos';

  @override
  String get screenshots => 'Captures d’écran';

  @override
  String get noPhotosYet => 'Pas encore de photos.';

  @override
  String get noPhotosYetBody =>
      'Choisissez une photo de votre appareil ou capturez un nouveau moment.';

  @override
  String get selectedPhoto => 'Photo choisie';

  @override
  String get removeSelectedPhoto => 'Retirer la photo choisie';

  @override
  String get photoStaysOnDevice => 'Votre photo reste sur votre appareil.';

  @override
  String get photoAlbums => 'Albums photo';

  @override
  String get chooseMorePhotos => 'Choisir d’autres photos';

  @override
  String photoSize(String width, String height, String format) {
    return '$width × $height · $format';
  }

  @override
  String photoCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n photos',
      one: '$n photo',
    );
    return '$_temp0';
  }

  @override
  String photoTile(int n) {
    return 'Photo n° $n';
  }

  @override
  String get closeCamera => 'Fermer l’appareil photo';

  @override
  String get flash => 'Flash';

  @override
  String get auto => 'Auto';

  @override
  String get on => 'Activé';

  @override
  String get off => 'Désactivé';

  @override
  String get toggleGrid => 'Afficher ou masquer la grille';

  @override
  String get moreCameraOptions => 'Plus d’options de l’appareil photo';

  @override
  String get timer => 'Minuteur';

  @override
  String get grid => 'Grille';

  @override
  String get aspectRatio => 'Format d’image';

  @override
  String get cameraSettings => 'Réglages photo';

  @override
  String get cameraAccessNeeded => 'Accès à l’appareil photo requis';

  @override
  String get cameraAccessNeededBody =>
      'Autorisez l’appareil photo pour prendre une photo pour votre timbre.';

  @override
  String get tryAgain => 'Réessayer';

  @override
  String get useGallery => 'Utiliser la galerie';

  @override
  String get openPhotoSelection => 'Ouvrir la sélection de photos';

  @override
  String get capturePhoto => 'Prendre la photo';

  @override
  String get switchCamera => 'Changer de caméra avant ou arrière';

  @override
  String get photoMode => 'Photo';

  @override
  String get portraitMode => 'Portrait';

  @override
  String get cameraFailed => 'La photo n’a pas pu être prise. Réessayez.';

  @override
  String labelValue(String label, String value) {
    return '$label : $value';
  }

  @override
  String get retake => 'Reprendre';

  @override
  String get editPhoto => 'Modifier la photo';

  @override
  String get replace => 'Remplacer';

  @override
  String get replacePhoto => 'Remplacer la photo';

  @override
  String get takeNewPhoto => 'Prendre une nouvelle photo';

  @override
  String get stampShape => 'Forme du timbre';

  @override
  String get stampSize => 'Taille du timbre';

  @override
  String get shapePortrait => 'Portrait';

  @override
  String get shapeLandscape => 'Paysage';

  @override
  String get shapeSquare => 'Carré';

  @override
  String get shapeCircle => 'Cercle';

  @override
  String get sizeSmall => 'Petit';

  @override
  String get sizeMedium => 'Moyen';

  @override
  String get sizeLarge => 'Grand';

  @override
  String sizeInMm(String width, String height) {
    return '$width×$height mm';
  }

  @override
  String get chooseAStyle => 'Choisissez un style';

  @override
  String get seeAllTitle => 'Tout voir';

  @override
  String get continueToEditor => 'Aller à l’éditeur';

  @override
  String get reset => 'Réinitialiser';

  @override
  String get crop => 'Recadrer';

  @override
  String get rotate => 'Pivoter';

  @override
  String get flip => 'Retourner';

  @override
  String get brightness => 'Luminosité';

  @override
  String get contrast => 'Contraste';

  @override
  String get saturation => 'Saturation';

  @override
  String timerSeconds(int n) {
    return '${n}s';
  }

  @override
  String get stampSetup => 'Format du timbre';

  @override
  String get makeItYours => 'Faites-le vôtre';

  @override
  String get shapeYourStamp => 'Façonnez votre timbre.';

  @override
  String get shapeYourStampBody =>
      'Choisissez un format qui donne du caractère à votre souvenir.';

  @override
  String get livePreview => 'Aperçu en direct';

  @override
  String get chooseYourShape => 'Choisissez la forme';

  @override
  String get selectYourSize => 'Choisissez la taille';

  @override
  String get customSize => 'Taille personnalisée';

  @override
  String get sizeSmallHint => 'Compact';

  @override
  String get sizeMediumHint => 'Recommandé';

  @override
  String get sizeLargeHint => 'Plus de détails';

  @override
  String get photoFraming => 'Cadrage de la photo';

  @override
  String get adjustPhoto => 'Ajuster la photo';

  @override
  String get adjustPhotoHint =>
      'Faites glisser ou pincez la photo pour la placer';

  @override
  String get done => 'OK';

  @override
  String get fillFrame => 'Remplir le cadre';

  @override
  String get fillFrameHint => 'Bord à bord';

  @override
  String get fitPhoto => 'Photo entière';

  @override
  String get fitPhotoHint => 'Image complète';

  @override
  String get detailShape => 'Forme';

  @override
  String get detailSize => 'Taille';

  @override
  String get detailRatio => 'Proportions';

  @override
  String get detailExport => 'Export';

  @override
  String get printAndWeb => 'Impression et web';

  @override
  String get templateDefaultsRestored => 'Réglages du modèle rétablis';

  @override
  String get premiumCustomDimensions => 'Dimensions personnalisées Premium';

  @override
  String get customStampSize => 'Taille de timbre personnalisée';

  @override
  String get lockRatio => 'Verrouiller les proportions';

  @override
  String get width => 'Largeur';

  @override
  String get height => 'Hauteur';

  @override
  String recommendedRange(String min, String max, String unit) {
    return 'Plage recommandée : $min – $max $unit.';
  }

  @override
  String widthOutOfRange(String min, String max, String unit) {
    return 'La largeur doit être de $min à $max $unit.';
  }

  @override
  String heightOutOfRange(String min, String max, String unit) {
    return 'La hauteur doit être de $min à $max $unit.';
  }

  @override
  String get applySize => 'Appliquer la taille';

  @override
  String get customSizeApplied => 'Taille personnalisée appliquée';

  @override
  String get editor => 'Éditeur';

  @override
  String get closeEditor => 'Fermer l’éditeur';

  @override
  String get undo => 'Annuler la dernière modification';

  @override
  String get redo => 'Rétablir la modification';

  @override
  String get lightWorkspace => 'Espace de travail clair';

  @override
  String get darkWorkspace => 'Espace de travail sombre';

  @override
  String get moreEditorOptions => 'Plus d’options de l’éditeur';

  @override
  String get zoomIn => 'Zoom avant';

  @override
  String get zoomOut => 'Zoom arrière';

  @override
  String get fit => 'Ajuster';

  @override
  String get layers => 'Calques';

  @override
  String get showGuides => 'Afficher les repères';

  @override
  String get hideGuides => 'Masquer les repères';

  @override
  String get resetDesign => 'Réinitialiser le design';

  @override
  String get saveDraft => 'Enregistrer le brouillon';

  @override
  String get saveDraftMenu => 'Enregistrer le brouillon';

  @override
  String get draftSaved => 'Brouillon enregistré sur l’appareil';

  @override
  String get selectPhotoLayer => 'Choisir le calque photo';

  @override
  String get selectCaptionLayer => 'Modifier le texte de la légende';

  @override
  String get editCaption => 'Modifier la légende';

  @override
  String get toolPhoto => 'Photo';

  @override
  String get toolFrame => 'Cadre';

  @override
  String get toolBorder => 'Bordure';

  @override
  String get toolBackground => 'Fond';

  @override
  String get toolText => 'Texte';

  @override
  String get toolElements => 'Éléments';

  @override
  String get toolEffects => 'Effets';

  @override
  String get toolLayout => 'Disposition';

  @override
  String get photoAdjustments => 'Réglages de la photo';

  @override
  String get restoreOriginal => 'Rétablir l’original';

  @override
  String get photoRestored => 'Photo rétablie';

  @override
  String get flipHorizontal => 'Miroir H';

  @override
  String get flipVertical => 'Miroir V';

  @override
  String get warmth => 'Chaleur';

  @override
  String get stampFrame => 'Cadre du timbre';

  @override
  String get frameClassic => 'Classique';

  @override
  String get frameMinimal => 'Minimaliste';

  @override
  String get frameDouble => 'Double';

  @override
  String get frameOrnate => 'Orné';

  @override
  String get perforatedBorder => 'Bordure dentelée';

  @override
  String get edgeStyle => 'Style du bord';

  @override
  String get edgeClassic => 'Dentelure classique';

  @override
  String get edgeFine => 'Dentelure fine';

  @override
  String get edgeScalloped => 'Festonné';

  @override
  String get edgeStraight => 'Droit';

  @override
  String get stampPaperColour => 'Couleur du papier';

  @override
  String get artworkOnly => 'Design seulement';

  @override
  String get paperWhite => 'Papier blanc';

  @override
  String get paperIvory => 'Papier ivoire chaud';

  @override
  String get paperBlush => 'Papier rose pâle';

  @override
  String get paperPeach => 'Papier pêche';

  @override
  String get paperSage => 'Papier sauge';

  @override
  String get paperButter => 'Papier jaune beurre';

  @override
  String get typographyCaptions => 'Typographie et légendes';

  @override
  String get cycleCaption => 'Changer de légende';

  @override
  String get fontSerif => 'Instrument Serif';

  @override
  String get fontSans => 'Manrope';

  @override
  String get fontItalic => 'Italique éditorial';

  @override
  String get postalDetails => 'Détails postaux et autocollants';

  @override
  String get tapToToggle => 'Touchez pour activer';

  @override
  String get postmarkSeal => 'Cachet postal';

  @override
  String get destinationBadge => 'Badge de destination';

  @override
  String get botanicalPack => 'Pack botanique';

  @override
  String get photoEffects => 'Effets photo';

  @override
  String get photoOnly => 'Photo seulement';

  @override
  String get effectNatural => 'Naturel';

  @override
  String get effectWarm => 'Film chaud';

  @override
  String get effectVintage => 'Vintage doux';

  @override
  String get effectMatte => 'Mat';

  @override
  String get effectBw => 'N&B';

  @override
  String get compositionLayout => 'Composition';

  @override
  String get preservesPhoto => 'La photo est conservée';

  @override
  String get layoutClassic => 'Timbre classique';

  @override
  String get layoutFull => 'Photo pleine';

  @override
  String get layoutEditorial => 'Éditorial';

  @override
  String get stampLayers => 'Calques du timbre';

  @override
  String get layerPostmark => 'Décor cachet postal';

  @override
  String get layerTitle => 'Titre et date';

  @override
  String get layerFrame => 'Cadre intérieur';

  @override
  String get layerPhoto => 'Photo principale';

  @override
  String get layerPaper => 'Fond papier';

  @override
  String showLayer(String name) {
    return 'Afficher $name';
  }

  @override
  String hideLayer(String name) {
    return 'Masquer $name';
  }

  @override
  String styleCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n styles',
      one: '$n style',
    );
    return '$_temp0';
  }

  @override
  String get saveStamp => 'Enregistrer le timbre';

  @override
  String get saving => 'Enregistrement...';

  @override
  String get stampName => 'Nom du timbre';

  @override
  String get stampNameHint => 'Donnez un nom à votre timbre';

  @override
  String get clearStampName => 'Effacer le nom du timbre';

  @override
  String get date => 'Date';

  @override
  String get location => 'Lieu';

  @override
  String get addLocation => 'Ajouter un lieu';

  @override
  String get saveToCollection => 'Ranger dans une collection';

  @override
  String get newCollection => 'Nouvelle collection';

  @override
  String get collectionName => 'Nom de la collection';

  @override
  String get collectionNameHint => 'ex. : Été 2026';

  @override
  String get createCollectionButton => 'Créer une collection';

  @override
  String get untitledStamp => 'Timbre sans titre';

  @override
  String createdNamed(String name) {
    return '« $name » créée';
  }

  @override
  String savedTo(String name) {
    return 'Enregistré dans $name';
  }

  @override
  String get stampSavedLocally => 'Timbre enregistré sur l’appareil';

  @override
  String get stampNotSaved =>
      'Le timbre n’a pas pu être enregistré. Réessayez.';

  @override
  String get collectionNotCreated =>
      'La collection n’a pas pu être créée. Réessayez.';

  @override
  String get myCollections => 'Mes collections';

  @override
  String get createNewCollection => 'Créer une nouvelle collection';

  @override
  String get searchCollections => 'Rechercher des collections';

  @override
  String get gridView => 'Vue en grille';

  @override
  String get listView => 'Vue en liste';

  @override
  String get sortCollections => 'Trier les collections';

  @override
  String get sortRecent => 'Récents';

  @override
  String get sortRecentLong => 'Dernière mise à jour';

  @override
  String get sortNewest => 'Plus récents';

  @override
  String get sortAlphabetical => 'Alphabétique';

  @override
  String get sortAlphabeticalShort => 'A–Z';

  @override
  String get noAlbumsTitle => 'Donnez un foyer à vos souvenirs.';

  @override
  String get noAlbumsBody =>
      'Regroupez vos timbres préférés dans des albums personnels.';

  @override
  String noAlbumsMatch(String text) {
    return 'Aucune collection ne correspond à « $text ».';
  }

  @override
  String get unsorted => 'Non classés';

  @override
  String get unsortedBody => 'En attente d’un album';

  @override
  String get organize => 'Ranger';

  @override
  String collectionOptions(String name) {
    return 'Options de la collection $name';
  }

  @override
  String get favourited => 'Favori';

  @override
  String get rename => 'Renommer';

  @override
  String get changeCover => 'Changer la couverture';

  @override
  String get favourite => 'Mettre en favori';

  @override
  String get removeFavourite => 'Retirer le favori';

  @override
  String get deleteAlbum => 'Supprimer l’album';

  @override
  String addedToFavourites(String name) {
    return '« $name » ajouté aux favoris';
  }

  @override
  String renamedTo(String name) {
    return 'Renommé en « $name »';
  }

  @override
  String updatedCover(String name) {
    return 'Couverture de « $name » mise à jour';
  }

  @override
  String get newCollectionTitle => 'Nouvelle collection';

  @override
  String get renameCollection => 'Renommer la collection';

  @override
  String get saveName => 'Enregistrer le nom';

  @override
  String get albumName => 'Nom de l’album';

  @override
  String get albumNameHint => 'ex. : Cartes postales d’été';

  @override
  String get coverPalette => 'Palette de couverture';

  @override
  String get tintBlush => 'Teinte rose pâle';

  @override
  String get tintSage => 'Teinte sauge';

  @override
  String get tintButter => 'Teinte beurre';

  @override
  String get tintPaper => 'Teinte papier';

  @override
  String get untitledAlbum => 'Album sans titre';

  @override
  String get changeCoverTitle => 'Changer la couverture';

  @override
  String get giveAlbumName => 'Donnez un nom à votre album';

  @override
  String get coverStyle => 'Style de couverture';

  @override
  String get useYourOwnPhoto => 'Utiliser votre propre photo';

  @override
  String get addDescription => 'Ajouter une description (facultatif)';

  @override
  String get descriptionHint => 'Note facultative sur cet album';

  @override
  String get coverFromGallery => 'Choisir une photo dans la galerie';

  @override
  String get coverCycle => 'Changer de couverture intégrée';

  @override
  String get coverPhotoUpdated => 'Photo de couverture mise à jour';

  @override
  String get albumNotSaved =>
      'La modification n’a pas pu être enregistrée. Réessayez.';

  @override
  String get coverClassic => 'Classique';

  @override
  String get coverTravel => 'Voyage';

  @override
  String get coverMinimal => 'Minimaliste';

  @override
  String get coverFloral => 'Floral';

  @override
  String get coverArtistic => 'Artistique';

  @override
  String get coverVintage => 'Vintage';

  @override
  String get justNow => 'À l’instant';

  @override
  String minutesAgo(int n) {
    return 'il y a $n min';
  }

  @override
  String hoursAgo(int n) {
    return 'il y a $n h';
  }

  @override
  String daysAgo(int n) {
    return 'il y a $n j';
  }

  @override
  String weeksAgo(int n) {
    return 'il y a $n sem.';
  }

  @override
  String monthsAgo(int n) {
    return 'il y a $n mois';
  }

  @override
  String yearsAgo(int n) {
    return 'il y a $n an(s)';
  }

  @override
  String albumDeleted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Album supprimé · $n timbres déplacés dans Non classés',
      one: 'Album supprimé · $n timbre déplacé dans Non classés',
      zero: 'Album supprimé',
    );
    return '$_temp0';
  }

  @override
  String get collectionMenu => 'Options de la collection';

  @override
  String get editCollection => 'Modifier la collection';

  @override
  String get renameCollectionTitle => 'Renommer la collection';

  @override
  String get deleteCollection => 'Supprimer la collection';

  @override
  String get collectionCoverUpdated =>
      'Couverture de la collection mise à jour';

  @override
  String get albumDeletedKept => 'Album supprimé · timbres conservés';

  @override
  String get stampsHeading => 'Timbres';

  @override
  String get sortStamps => 'Trier les timbres';

  @override
  String get sortOldest => 'Plus anciens';

  @override
  String get sortName => 'Nom';

  @override
  String get nothingCollected => 'Rien de collectionné pour l’instant.';

  @override
  String get addStamp => 'Ajouter un timbre';

  @override
  String stampOptions(String name) {
    return 'Options de $name';
  }

  @override
  String get edit => 'Modifier';

  @override
  String get moveToAnother => 'Déplacer vers une autre collection';

  @override
  String get moveToCollectionMenu => 'Déplacer vers une collection';

  @override
  String get moveToCollection => 'Déplacer vers une collection';

  @override
  String get duplicate => 'Dupliquer';

  @override
  String get removeFromCollection => 'Retirer de la collection';

  @override
  String get deleteStamp => 'Supprimer le timbre';

  @override
  String get delete => 'Supprimer';

  @override
  String get deleteAlbumTitle => 'Supprimer l’album ?';

  @override
  String deleteAlbumBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          'Ses $n timbres ne sont pas supprimés : ils sont déplacés dans Non classés.',
      one:
          'Son $n timbre n’est pas supprimé : il est déplacé dans Non classés.',
      zero: 'Cet album ne contient aucun timbre.',
    );
    return '$_temp0';
  }

  @override
  String get deleteStampTitle => 'Supprimer le timbre ?';

  @override
  String get deleteStampBody =>
      'Le timbre sera définitivement supprimé de votre bibliothèque.';

  @override
  String get removeStampBody =>
      'Le timbre sera définitivement retiré de votre bibliothèque.';

  @override
  String duplicated(String name) {
    return '« $name » dupliqué';
  }

  @override
  String removedFromAlbum(String name) {
    return '« $name » retiré de l’album · timbre conservé';
  }

  @override
  String deletedNamed(String name) {
    return '« $name » supprimé';
  }

  @override
  String get stampDeleted => 'Timbre supprimé';

  @override
  String movedTo(String name) {
    return 'Déplacé vers $name';
  }

  @override
  String get renameStamp => 'Renommer le timbre';

  @override
  String get toggleFavourite => 'Ajouter ou retirer des favoris';

  @override
  String get stampAddedToFavourites => 'Ajouté aux favoris';

  @override
  String get moreOptionsMenu => 'Plus d’options';

  @override
  String get openFullScreen => 'Ouvrir l’aperçu plein écran du timbre';

  @override
  String get closeFullScreen => 'Fermer l’aperçu plein écran';

  @override
  String get zoomStamp => 'Zoomer sur le timbre';

  @override
  String get share => 'Partager';

  @override
  String get shareStamp => 'Partager le timbre';

  @override
  String get instagramStory => 'Story Instagram';

  @override
  String get instagramPost => 'Publication Instagram';

  @override
  String get moreApps => 'Autres applis';

  @override
  String get removeLabel => 'Retirer la mention POSTMARK';

  @override
  String get savedToGallery => 'Enregistré dans la galerie';

  @override
  String get imageUnavailable => 'Fichier image indisponible';

  @override
  String get settingsTitle => 'Réglages';

  @override
  String get appearance => 'Apparence';

  @override
  String get accentColour => 'Couleur d’accent';

  @override
  String get accentCoral => 'Corail chaud';

  @override
  String get accentLavender => 'Lavande';

  @override
  String get accentSage => 'Sauge';

  @override
  String get accentButter => 'Beurre';

  @override
  String get accentRose => 'Rose';

  @override
  String get accentTeal => 'Bleu canard';

  @override
  String themeApplied(String name) {
    return 'Thème $name appliqué';
  }

  @override
  String get editorAppearance => 'Apparence de l’éditeur';

  @override
  String get editorAppearanceNote => 'S’applique uniquement à l’éditeur';

  @override
  String get lightMode => 'Clair';

  @override
  String get darkMode => 'Sombre';

  @override
  String get editorSetLight => 'Éditeur en mode clair';

  @override
  String get editorSetDark => 'Éditeur en mode sombre';

  @override
  String get storageAndBackup => 'Stockage et sauvegarde';

  @override
  String get backupAndRestore => 'Sauvegarde et restauration';

  @override
  String get googleDrive => 'Google Drive';

  @override
  String get localStorage => 'Stockage local';

  @override
  String get calculating => 'Calcul...';

  @override
  String storageUsed(String size) {
    return '$size utilisés';
  }

  @override
  String get storageRefreshed => 'Stockage local actualisé';

  @override
  String get preferences => 'Préférences';

  @override
  String get hapticFeedback => 'Retour haptique';

  @override
  String get hapticsOn => 'Retour haptique activé';

  @override
  String get hapticsOff => 'Retour haptique désactivé';

  @override
  String get exportFormat => 'Format d’export par défaut';

  @override
  String exportFormatSet(String format) {
    return 'Export par défaut : $format';
  }

  @override
  String get autoSaveDrafts => 'Enregistrement auto des brouillons';

  @override
  String get autoSaveOn => 'Enregistrement auto des brouillons activé';

  @override
  String get autoSaveOff => 'Enregistrement auto des brouillons désactivé';

  @override
  String get appLanguage => 'Langue de l’appli';

  @override
  String languageSet(String name) {
    return 'Langue : $name';
  }

  @override
  String get postmarkPremium => 'POSTMARK Premium';

  @override
  String get managePremium => 'Gérer Premium';

  @override
  String get aboutAndSupport => 'À propos et aide';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String get termsOfService => 'Conditions d’utilisation';

  @override
  String get contactSupport => 'Contacter l’assistance';

  @override
  String get ratePostmark => 'Noter POSTMARK';

  @override
  String get appVersionLabel => 'Version de l’appli';

  @override
  String versionValue(String version) {
    return 'v$version';
  }

  @override
  String sizeBytes(String n) {
    return '$n o';
  }

  @override
  String sizeKilobytes(String n) {
    return '$n Ko';
  }

  @override
  String sizeMegabytes(String n) {
    return '$n Mo';
  }

  @override
  String sizeGigabytes(String n) {
    return '$n Go';
  }

  @override
  String get notConnected => 'Non connecté';

  @override
  String get driveConnected => 'Connecté';

  @override
  String get connectDrive => 'Connecter Drive';

  @override
  String get disconnect => 'Déconnecter';

  @override
  String get driveNowConnected => 'Google Drive connecté';

  @override
  String get driveNowDisconnected => 'Google Drive déconnecté';

  @override
  String get driveNotSetUp =>
      'La sauvegarde Google Drive n’est pas encore disponible dans cette version.';

  @override
  String get driveOffline =>
      'Pas de connexion Internet. Réessayez une fois en ligne.';

  @override
  String get driveFull => 'Votre Google Drive est plein.';

  @override
  String get driveAccessLost =>
      'Google Drive a besoin de votre autorisation. Reconnectez-le.';

  @override
  String get driveUnknown =>
      'Un problème est survenu avec Google Drive. Réessayez plus tard.';

  @override
  String get appDataBackup => 'Sauvegarde des données';

  @override
  String get lastBackup => 'Dernière';

  @override
  String get never => 'Jamais';

  @override
  String get backupSize => 'Taille';

  @override
  String get backupStatus => 'État';

  @override
  String get notBackedUp => 'Non sauvegardé';

  @override
  String get backupSuccess => 'Réussie';

  @override
  String get backUpNow => 'Sauvegarder';

  @override
  String get backingUp => 'Sauvegarde...';

  @override
  String backingUpPercent(String percent) {
    return 'Sauvegarde... $percent';
  }

  @override
  String get backupFailed => 'Échec';

  @override
  String get backupSaved => 'Sauvegarde enregistrée sur Google Drive';

  @override
  String backupSavedWithout(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Sauvegarde faite sans $n timbres dont la photo manque',
      one: 'Sauvegarde faite sans $n timbre dont la photo manque',
    );
    return '$_temp0';
  }

  @override
  String get connectDriveFirst =>
      'Connectez d’abord Google Drive pour sauvegarder';

  @override
  String get automaticBackup => 'Sauvegarde automatique';

  @override
  String get automaticBackupOn => 'Sauvegarde automatique activée';

  @override
  String get automaticBackupOff => 'Sauvegarde automatique désactivée';

  @override
  String get frequency => 'Fréquence';

  @override
  String get daily => 'Quotidienne';

  @override
  String get weekly => 'Hebdomadaire';

  @override
  String frequencySet(String name) {
    return 'Fréquence de sauvegarde : $name';
  }

  @override
  String get previousBackups => 'Sauvegardes précédentes';

  @override
  String backupCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sauvegardes',
      one: '$n sauvegarde',
    );
    return '$_temp0';
  }

  @override
  String get noBackupsYet => 'Pas encore de sauvegarde.';

  @override
  String get backupActions => 'Actions de sauvegarde';

  @override
  String get backupOptions => 'Options de sauvegarde';

  @override
  String get backupDeleted => 'Sauvegarde supprimée';

  @override
  String get restoreBackup => 'Restaurer la sauvegarde';

  @override
  String get restoreBackupBody =>
      'Restaurer cette sauvegarde ? Votre collection actuelle sera remplacée.';

  @override
  String get restoringBackup => 'Restauration des timbres et collections...';

  @override
  String get phoneFull => 'Il n’y a pas assez d’espace libre sur ce téléphone.';

  @override
  String get backupTooNew =>
      'Mettez POSTMARK à jour pour restaurer cette sauvegarde';

  @override
  String get backupDamaged =>
      'Cette sauvegarde est endommagée et ne peut pas être restaurée. Votre collection est inchangée.';

  @override
  String get backupBusy => 'Attendez la fin de la sauvegarde.';

  @override
  String get backupRestored => 'Collection restaurée';

  @override
  String get closePremium => 'Fermer Premium';

  @override
  String get premiumHeadline => 'Rendez chaque\nsouvenir extraordinaire.';

  @override
  String get premiumSubtitle =>
      'Débloquez des designs exclusifs et plus de liberté créative.';

  @override
  String get benefitTemplates => 'Modèles exclusifs';

  @override
  String get benefitTemplatesNote => 'Toute la bibliothèque Premium.';

  @override
  String get benefitDesigns => 'Designs avancés';

  @override
  String get benefitDesignsNote => 'Cadres et textures spéciaux.';

  @override
  String get benefitFreedom => 'Liberté créative';

  @override
  String get benefitFreedomNote => 'Tailles et typographies libres.';

  @override
  String get benefitExport => 'Export haute résolution';

  @override
  String get benefitExportNote => 'Images plus grandes et plus nettes.';

  @override
  String get bestValue => 'Meilleure offre';

  @override
  String get yearlyAccess => 'Accès annuel renouvelable';

  @override
  String get monthlyAccess => 'Accès mensuel renouvelable';

  @override
  String get weeklyAccess => 'Accès hebdomadaire renouvelable';

  @override
  String get yearlyBilling =>
      'Paiement annuel récurrent via Google Play. Annulez à tout moment.';

  @override
  String get monthlyBilling =>
      'Paiement mensuel récurrent via Google Play. Annulez à tout moment.';

  @override
  String get weeklyBilling =>
      'Paiement hebdomadaire récurrent via Google Play. Annulez à tout moment.';

  @override
  String openingBilling(String plan) {
    return 'Ouverture de Google Play ($plan)';
  }

  @override
  String get checkingPurchases => 'Vérification des achats Google Play...';

  @override
  String get restorePurchases => 'Restaurer les achats';

  @override
  String get currentPlan => 'Forfait actuel';

  @override
  String get premiumWelcome => 'Bienvenue dans POSTMARK Premium';

  @override
  String get premiumRestored => 'Votre Premium est actif';

  @override
  String planChanged(String plan) {
    return 'Votre forfait est maintenant : $plan';
  }

  @override
  String get alreadyYourPlan => 'C’est déjà votre forfait';

  @override
  String get haveCode => 'Vous avez un code ?';

  @override
  String get reviewCode => 'Code';

  @override
  String get wrongCode => 'Ce code est incorrect. Vérifiez-le et réessayez.';

  @override
  String get reviewAccessOn => 'Premium est activé (accès d’évaluation)';

  @override
  String get turnOff => 'Désactiver';

  @override
  String get reviewAccessOff => 'L’accès d’évaluation est désactivé';

  @override
  String get noPurchasesFound => 'Aucun achat trouvé';

  @override
  String get purchasePending =>
      'Votre paiement est en attente. Premium se débloquera à sa réception.';

  @override
  String get purchaseFailed => 'L’achat n’a pas abouti. Vous pouvez réessayer.';

  @override
  String get storeUnavailable =>
      'Google Play n’est pas disponible pour le moment. Réessayez plus tard.';

  @override
  String get terms => 'Conditions';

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
    return '$name (copie)';
  }

  @override
  String get newAlbumTag => 'NOUVEAU';

  @override
  String get albumTagFallback => 'ALBUM';

  @override
  String sliderValue(String label, String value) {
    return '$label $value';
  }

  @override
  String get albumRecent => 'Récents';

  @override
  String get albumCamera => 'Appareil photo';

  @override
  String get albumFavourites => 'Favoris';

  @override
  String get albumDownloads => 'Téléchargements';

  @override
  String get photoNotOpened =>
      'Cette photo ne peut pas être ouverte. Essayez-en une autre.';

  @override
  String get noRoomForPhoto =>
      'Il n’y a pas de place pour cette photo. Libérez de l’espace et réessayez.';

  @override
  String get continueDraft => 'Continuer votre brouillon ?';

  @override
  String get draftOrNew =>
      'Vous avez un timbre inachevé. En commencer un nouveau le supprimera.';

  @override
  String get draftOrEdit =>
      'Vous avez un timbre inachevé. Modifier celui-ci le supprimera.';

  @override
  String get draftOrStartOver =>
      'Ce timbre a des modifications non enregistrées. Recommencer les supprimera.';

  @override
  String get startNew => 'Nouveau timbre';

  @override
  String get editThisOne => 'Modifier celui-ci';

  @override
  String get startOver => 'Recommencer';

  @override
  String get draftNotSaved =>
      'Le brouillon n’a pas pu être enregistré. Libérez de l’espace et réessayez.';

  @override
  String get effectVivid => 'Vif';

  @override
  String get effectCinema => 'Cinéma';

  @override
  String get effectCoolMist => 'Brume fraîche';

  @override
  String get effectRose => 'Rose';

  @override
  String get effectSepia => 'Sépia';

  @override
  String get effectDusk => 'Crépuscule';

  @override
  String get saveChangesTitle => 'Enregistrer vos modifications ?';

  @override
  String get saveChangesBody => 'Elles ne sont pas encore dans un brouillon.';

  @override
  String get discard => 'Abandonner';

  @override
  String get madeWithPostmark => 'Créé avec POSTMARK';

  @override
  String get preparingImage => 'Préparation de votre timbre…';

  @override
  String get galleryRefused =>
      'Pour enregistrer des timbres, autorisez POSTMARK à ajouter des photos dans les réglages du téléphone.';

  @override
  String get noRoomForStamp =>
      'Il n’y a pas de place pour ce timbre. Libérez de l’espace et réessayez.';

  @override
  String get imageNotMade => 'L’image n’a pas pu être créée. Réessayez.';

  @override
  String get bookView => 'Vue livre';

  @override
  String get previousPage => 'Page précédente';

  @override
  String get nextPage => 'Page suivante';

  @override
  String openingOf(String n, String total) {
    return '$n / $total';
  }

  @override
  String openingLabel(String n, String total) {
    return 'Pages $n sur $total';
  }

  @override
  String bookPage(String n) {
    return 'Page $n';
  }

  @override
  String get titlePage => 'Page de titre';

  @override
  String bookImprint(String stamps, String years) {
    return '$stamps · $years';
  }

  @override
  String yearRange(String from, String to) {
    return '$from–$to';
  }

  @override
  String get styleArtistic => 'Artistique';

  @override
  String get styleMemories => 'Souvenirs';

  @override
  String get styleCute => 'Mignon';

  @override
  String get styleSpecialMoments => 'Moments spéciaux';

  @override
  String get styleNature => 'Nature';

  @override
  String get styleDecorative => 'Décoratif';

  @override
  String get styleModern => 'Moderne';

  @override
  String get styleWarm => 'Chaleureux';

  @override
  String get styleEditorial => 'Éditorial';

  @override
  String get styleClean => 'Épuré';

  @override
  String get shapeRectangular => 'Rectangulaire';

  @override
  String get orientationVertical => 'Verticale';

  @override
  String get orientationHorizontal => 'Horizontale';

  @override
  String get layoutFramed => 'Encadré';

  @override
  String get layoutFullFrame => 'Plein cadre';

  @override
  String get layoutDoubleFrame => 'Double cadre';

  @override
  String get borderPerforated => 'Dentelée';

  @override
  String get featureBorder => 'Bordure dentelée';

  @override
  String get featurePostmark => 'Décor cachet postal';

  @override
  String get featureDate => 'Date personnalisée';

  @override
  String get featureText => 'Texte modifiable';

  @override
  String get featurePhoto => 'Photo remplaçable';

  @override
  String get featureSerif => 'Légende à empattements';

  @override
  String get featureTravelType => 'Typographie de voyage';

  @override
  String get featureAtelierType => 'Typographie d’atelier';

  @override
  String get sortPopular => 'Populaires';

  @override
  String get sortRecentlyAdded => 'Ajoutés récemment';

  @override
  String templateCollection(String category) {
    return 'Collection $category';
  }

  @override
  String get aboutSundayMemories =>
      'Matins de week-end, tables de café ensoleillées et cadre calme et intemporel.';

  @override
  String get aboutSomewhereBeautiful =>
      'Pour les lieux, les voyages et les moments que vous ne voulez jamais oublier.';

  @override
  String get aboutLittleBlooms =>
      'Tiges fraîches et lumière douce, délicatement pressées sur la page.';

  @override
  String get aboutModernMoments =>
      'Lignes nettes et grands espaces pour les scènes du quotidien que vous aimez.';

  @override
  String get aboutDearSummer =>
      'Longues journées, cheveux salés et les amis qui les ont rendues dorées.';

  @override
  String get aboutGoldenHour =>
      'Douce lumière du soir, fins filets éditoriaux et proportions de galerie.';

  @override
  String get aboutPressedLinen =>
      'Verts paisibles sur lin doux, pour les journées lentes et simples.';

  @override
  String get aboutEveningToast =>
      'Tables aux chandelles et verres levés, gardés pour les années à venir.';

  @override
  String get aboutWildflowerPost =>
      'Une promenade dans les hautes herbes, envoyée avec amour.';

  @override
  String get aboutSomewhereNew =>
      'Air pur des Alpes, routes ouvertes et marques postales nettes pour votre prochain voyage.';

  @override
  String get aboutVintageAir =>
      'Des tons passés au soleil, de l’âge d’or de la poste aérienne.';

  @override
  String get aboutCoastalPost =>
      'Marches lumineuses, eau bleue et une carte postale du rivage.';

  @override
  String get aboutBotanical =>
      'Une page de fleurs pressées pour jardins, marchés et bouquets.';

  @override
  String get aboutCleanFrame =>
      'Juste votre photo, un filet fin et beaucoup d’espace pour respirer.';

  @override
  String get aboutAtelier =>
      'Tons de galerie et papier chaud pour vos photos les plus fortes.';

  @override
  String get aboutKeepsake =>
      'Pour les soirées dont vous parlerez encore l’an prochain.';

  @override
  String get linkUnavailable => 'Pas encore disponible dans cette version.';

  @override
  String get linkNotOpened => 'Cette page n’a pas pu s’ouvrir. Réessayez.';

  @override
  String supportAddress(String address) {
    return 'Écrivez-nous à $address';
  }
}
