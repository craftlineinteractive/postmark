// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Postmark';

  @override
  String get brandName => 'POSTMARK';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get close => 'Close';

  @override
  String get back => 'Back';

  @override
  String get premium => 'Premium';

  @override
  String get navHome => 'Home';

  @override
  String get navExplore => 'Explore';

  @override
  String get navCreate => 'Create';

  @override
  String get navCollection => 'Collection';

  @override
  String get navSettings => 'Settings';

  @override
  String get createNewStamp => 'Create new stamp';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get skip => 'Skip';

  @override
  String get continueLabel => 'Continue';

  @override
  String get getStarted => 'Get Started';

  @override
  String get tagline => 'Make moments memorable.';

  @override
  String get preparingMemories => 'Preparing your memories';

  @override
  String onboardingStep(int step, int total) {
    return 'Slide $step of $total';
  }

  @override
  String get onboarding1Title => 'Your photos,\nreimagined as stamps.';

  @override
  String get onboarding1Body =>
      'Turn your favourite moments into beautiful little keepsakes. Create personalised stamps with styles that feel uniquely yours.';

  @override
  String get onboarding2Title => 'Little moments.\nBeautifully collected.';

  @override
  String get onboarding2Body =>
      'Create your own albums, organise your favourite stamps and build a collection filled with memories worth keeping.';

  @override
  String get onboarding3Title => 'Your memories,\nalways yours.';

  @override
  String get onboarding3Body =>
      'Your stamps stay on your device. Back up your collection to Google Drive and restore it whenever you need.';

  @override
  String get travelCollection => 'Travel Collection';

  @override
  String get momentsAndPlaces => 'Moments & Places';

  @override
  String memoriesCount(String n) {
    return '$n memories';
  }

  @override
  String get travels => 'Travels';

  @override
  String get family => 'Family';

  @override
  String get moments => 'Moments';

  @override
  String get privateAlbum => 'Private Album';

  @override
  String get onDevice => 'On Device';

  @override
  String get backup => 'Backup';

  @override
  String get restore => 'Restore';

  @override
  String get storedOnDevice =>
      'Stored on your device. Backed up when you choose.';

  @override
  String get yourMemoryStudio => 'Your memory studio';

  @override
  String get homeTitle => 'Make something memorable.';

  @override
  String get homeSubtitle => 'Turn favourite photos into collectible stamps.';

  @override
  String get nextMemoryAwaits => 'Your next memory awaits.';

  @override
  String get createStamp => 'Create Stamp';

  @override
  String get exploreTemplates => 'Explore templates';

  @override
  String get findYourStyle => 'Find your style';

  @override
  String get seeAll => 'See all';

  @override
  String get viewAll => 'View all';

  @override
  String get yourCollection => 'Your collection';

  @override
  String get memoriesWillLiveHere => 'Your memories will live here.';

  @override
  String get createCollection => 'Create collection';

  @override
  String get styleVintage => 'Vintage';

  @override
  String get styleTravel => 'Travel';

  @override
  String get styleFloral => 'Floral';

  @override
  String get styleMinimal => 'Minimal';

  @override
  String albumCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n albums',
      one: '1 album',
    );
    return '$_temp0';
  }

  @override
  String stampCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n stamps',
      one: '1 stamp',
    );
    return '$_temp0';
  }

  @override
  String unsortedStampCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n unsorted stamps',
      one: '1 unsorted stamp',
    );
    return '$_temp0';
  }

  @override
  String albumsAndStamps(String albums, String stamps) {
    return '$albums · $stamps';
  }

  @override
  String get stampLibrary => 'The stamp library';

  @override
  String get exploreTitle => 'Find your style.';

  @override
  String get exploreSubtitle => 'Beautiful designs for every little memory.';

  @override
  String get searchTemplatesHint => 'Search stamp styles, themes...';

  @override
  String get searchTemplatesLabel => 'Search stamp styles, themes';

  @override
  String get clearSearch => 'Clear search';

  @override
  String get filterAll => 'All';

  @override
  String get free => 'Free';

  @override
  String get filter => 'Filter';

  @override
  String get editorsPick => 'Editor\'s pick';

  @override
  String get editorsPickTitle => 'A little piece of everywhere';

  @override
  String get editorsPickBody => 'A beautiful travel-inspired collection.';

  @override
  String get exploreCollection => 'Explore collection';

  @override
  String get exploreDesigns => 'Explore designs';

  @override
  String get noStampsFound => 'No stamps found.';

  @override
  String get noStampsFoundBody =>
      'Try a different search or explore another style.';

  @override
  String get freshlyAdded => 'Freshly added';

  @override
  String get freshlyAddedBody => 'New designs for your next memory.';

  @override
  String get newLabel => 'New';

  @override
  String get filterAndSort => 'Filter & Sort';

  @override
  String get format => 'Format';

  @override
  String get style => 'Style';

  @override
  String get sortBy => 'Sort by';

  @override
  String get clearAll => 'Clear All';

  @override
  String get apply => 'Apply';

  @override
  String get template => 'Template';

  @override
  String get addToFavourites => 'Add to favourites';

  @override
  String get removeFromFavourites => 'Remove from favourites';

  @override
  String get savedToFavourites => 'Saved to favourites';

  @override
  String get removedFromFavourites => 'Removed from favourites';

  @override
  String get shareTemplatePreview => 'Share template preview';

  @override
  String get designPreview => 'Design preview';

  @override
  String get original => 'Original';

  @override
  String get alternate => 'Alternate';

  @override
  String get photoWillReplace => 'Your photo will replace the sample image.';

  @override
  String get specifications => 'Specifications';

  @override
  String get specOrientation => 'Orientation';

  @override
  String get specShape => 'Shape';

  @override
  String get specPhotoLayout => 'Photo layout';

  @override
  String get specDesignStyle => 'Design style';

  @override
  String get specBorder => 'Border';

  @override
  String get whatsIncluded => 'What\'s included';

  @override
  String get youMightAlsoLike => 'You might also like';

  @override
  String get unlockPremium => 'Unlock Premium';

  @override
  String get useThisTemplate => 'Use This Template';

  @override
  String get exploreFreeTemplates => 'Explore Free Templates';

  @override
  String get postmarkStudio => 'Postmark Studio';

  @override
  String get unlockAllDesigns => 'Unlock all stamp designs';

  @override
  String get unlockAllDesignsBody =>
      'Get unlimited access to every collectible template, signature border, and curated travel edition.';

  @override
  String get unlockAndUse => 'Unlock & Use This Template';

  @override
  String get planYearly => 'Yearly';

  @override
  String get planMonthly => 'Monthly';

  @override
  String get planWeekly => 'Weekly';

  @override
  String pricePerYear(String price) {
    return '$price / yr';
  }

  @override
  String pricePerMonth(String price) {
    return '$price / mo';
  }

  @override
  String pricePerWeek(String price) {
    return '$price / wk';
  }

  @override
  String designCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n designs',
      one: '1 design',
    );
    return '$_temp0';
  }

  @override
  String get newStamp => 'New Stamp';

  @override
  String get chooseYourPhoto => 'Choose your photo.';

  @override
  String get chooseYourPhotoBody =>
      'Pick a moment you\'d love to turn into a stamp.';

  @override
  String get yourSelectedTemplate => 'Your selected template';

  @override
  String get change => 'Change';

  @override
  String get chooseFromGallery => 'Choose from Gallery';

  @override
  String get selectFromPhotos => 'Select from your photos';

  @override
  String get takeAPhoto => 'Take a Photo';

  @override
  String get captureNewMoment => 'Capture a new moment';

  @override
  String get recentPhotos => 'Recent photos';

  @override
  String get recent => 'Recent';

  @override
  String get albums => 'Albums';

  @override
  String get photos => 'Photos';

  @override
  String get screenshots => 'Screenshots';

  @override
  String get noPhotosYet => 'No photos yet.';

  @override
  String get noPhotosYetBody =>
      'Choose a photo from your device or capture a new moment.';

  @override
  String get selectedPhoto => 'Selected photo';

  @override
  String get removeSelectedPhoto => 'Remove selected photo';

  @override
  String get photoStaysOnDevice => 'Your photo stays on your device.';

  @override
  String get photoAlbums => 'Photo albums';

  @override
  String get chooseMorePhotos => 'Choose more photos';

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
      one: '1 photo',
    );
    return '$_temp0';
  }

  @override
  String photoTile(int n) {
    return 'Photo $n';
  }

  @override
  String get closeCamera => 'Close camera';

  @override
  String get flash => 'Flash';

  @override
  String get auto => 'Auto';

  @override
  String get on => 'On';

  @override
  String get off => 'Off';

  @override
  String get toggleGrid => 'Toggle composition grid';

  @override
  String get moreCameraOptions => 'More camera options';

  @override
  String get timer => 'Timer';

  @override
  String get grid => 'Grid';

  @override
  String get aspectRatio => 'Aspect ratio';

  @override
  String get cameraSettings => 'Camera Settings';

  @override
  String get cameraAccessNeeded => 'Camera access needed';

  @override
  String get cameraAccessNeededBody =>
      'Allow camera permission to capture a photograph for your stamp.';

  @override
  String get tryAgain => 'Try Again';

  @override
  String get useGallery => 'Use Gallery';

  @override
  String get openPhotoSelection => 'Open Photo Selection';

  @override
  String get capturePhoto => 'Capture photo';

  @override
  String get switchCamera => 'Switch front or rear camera';

  @override
  String get photoMode => 'Photo';

  @override
  String get portraitMode => 'Portrait';

  @override
  String get cameraFailed => 'The photo could not be taken. Try again.';

  @override
  String labelValue(String label, String value) {
    return '$label: $value';
  }

  @override
  String get retake => 'Retake';

  @override
  String get editPhoto => 'Edit Photo';

  @override
  String get replace => 'Replace';

  @override
  String get replacePhoto => 'Replace Photo';

  @override
  String get takeNewPhoto => 'Take a New Photo';

  @override
  String get stampShape => 'Stamp Shape';

  @override
  String get stampSize => 'Stamp Size';

  @override
  String get shapePortrait => 'Portrait';

  @override
  String get shapeLandscape => 'Landscape';

  @override
  String get shapeSquare => 'Square';

  @override
  String get shapeCircle => 'Circle';

  @override
  String get sizeSmall => 'Small';

  @override
  String get sizeMedium => 'Medium';

  @override
  String get sizeLarge => 'Large';

  @override
  String sizeInMm(String width, String height) {
    return '$width×$height mm';
  }

  @override
  String get chooseAStyle => 'Choose a Style';

  @override
  String get seeAllTitle => 'See All';

  @override
  String get continueToEditor => 'Continue to Editor';

  @override
  String get reset => 'Reset';

  @override
  String get crop => 'Crop';

  @override
  String get rotate => 'Rotate';

  @override
  String get flip => 'Flip';

  @override
  String get brightness => 'Brightness';

  @override
  String get contrast => 'Contrast';

  @override
  String get saturation => 'Saturation';

  @override
  String timerSeconds(int n) {
    return '${n}s';
  }

  @override
  String get stampSetup => 'Stamp Setup';

  @override
  String get makeItYours => 'Make It Yours';

  @override
  String get shapeYourStamp => 'Shape your stamp.';

  @override
  String get shapeYourStampBody =>
      'Choose a format that gives your memory its own character.';

  @override
  String get livePreview => 'Live Preview';

  @override
  String get chooseYourShape => 'Choose your shape';

  @override
  String get selectYourSize => 'Select your size';

  @override
  String get customSize => 'Custom size';

  @override
  String get sizeSmallHint => 'Compact';

  @override
  String get sizeMediumHint => 'Recommended';

  @override
  String get sizeLargeHint => 'More detail';

  @override
  String get photoFraming => 'Photo framing';

  @override
  String get adjustPhoto => 'Adjust photo';

  @override
  String get adjustPhotoHint => 'Drag or pinch the photo to position it';

  @override
  String get done => 'Done';

  @override
  String get fillFrame => 'Fill Frame';

  @override
  String get fillFrameHint => 'Edge to edge';

  @override
  String get fitPhoto => 'Fit Photo';

  @override
  String get fitPhotoHint => 'Full image';

  @override
  String get detailShape => 'Shape';

  @override
  String get detailSize => 'Size';

  @override
  String get detailRatio => 'Ratio';

  @override
  String get detailExport => 'Export';

  @override
  String get printAndWeb => 'Print & Web';

  @override
  String get templateDefaultsRestored => 'Restored template defaults';

  @override
  String get premiumCustomDimensions => 'Premium Custom Dimensions';

  @override
  String get customStampSize => 'Custom stamp size';

  @override
  String get lockRatio => 'Lock ratio';

  @override
  String get width => 'Width';

  @override
  String get height => 'Height';

  @override
  String recommendedRange(String min, String max, String unit) {
    return 'Recommended range: $min – $max $unit.';
  }

  @override
  String widthOutOfRange(String min, String max, String unit) {
    return 'Width must be $min – $max $unit.';
  }

  @override
  String heightOutOfRange(String min, String max, String unit) {
    return 'Height must be $min – $max $unit.';
  }

  @override
  String get applySize => 'Apply Size';

  @override
  String get customSizeApplied => 'Custom size applied';

  @override
  String get editor => 'Editor';

  @override
  String get closeEditor => 'Close editor';

  @override
  String get undo => 'Undo last edit';

  @override
  String get redo => 'Redo edit';

  @override
  String get lightWorkspace => 'Light editor workspace';

  @override
  String get darkWorkspace => 'Dark editor workspace';

  @override
  String get moreEditorOptions => 'More editor options';

  @override
  String get zoomIn => 'Zoom in';

  @override
  String get zoomOut => 'Zoom out';

  @override
  String get fit => 'Fit';

  @override
  String get layers => 'Layers';

  @override
  String get showGuides => 'Show guides';

  @override
  String get hideGuides => 'Hide guides';

  @override
  String get resetDesign => 'Reset design';

  @override
  String get saveDraft => 'Save Draft';

  @override
  String get saveDraftMenu => 'Save draft';

  @override
  String get draftSaved => 'Draft saved locally';

  @override
  String get selectPhotoLayer => 'Select photograph layer';

  @override
  String get selectCaptionLayer => 'Edit caption text';

  @override
  String get editCaption => 'Edit caption';

  @override
  String get toolPhoto => 'Photo';

  @override
  String get toolFrame => 'Frame';

  @override
  String get toolBorder => 'Border';

  @override
  String get toolBackground => 'Background';

  @override
  String get toolText => 'Text';

  @override
  String get toolElements => 'Elements';

  @override
  String get toolEffects => 'Effects';

  @override
  String get toolLayout => 'Layout';

  @override
  String get photoAdjustments => 'Photo Adjustments';

  @override
  String get restoreOriginal => 'Restore original';

  @override
  String get photoRestored => 'Photo restored';

  @override
  String get flipHorizontal => 'Flip H';

  @override
  String get flipVertical => 'Flip V';

  @override
  String get warmth => 'Warmth';

  @override
  String get stampFrame => 'Stamp Frame';

  @override
  String get frameClassic => 'Classic';

  @override
  String get frameMinimal => 'Minimal';

  @override
  String get frameDouble => 'Double';

  @override
  String get frameOrnate => 'Ornate';

  @override
  String get perforatedBorder => 'Perforated Border';

  @override
  String get edgeStyle => 'Edge style';

  @override
  String get edgeClassic => 'Classic Perf';

  @override
  String get edgeFine => 'Fine Perf';

  @override
  String get edgeScalloped => 'Scalloped';

  @override
  String get edgeStraight => 'Straight';

  @override
  String get stampPaperColour => 'Stamp Paper Colour';

  @override
  String get artworkOnly => 'Artwork only';

  @override
  String get paperWhite => 'White paper';

  @override
  String get paperIvory => 'Warm ivory paper';

  @override
  String get paperBlush => 'Pale blush paper';

  @override
  String get paperPeach => 'Warm peach paper';

  @override
  String get paperSage => 'Muted sage paper';

  @override
  String get paperButter => 'Butter yellow paper';

  @override
  String get typographyCaptions => 'Typography & Captions';

  @override
  String get cycleCaption => 'Cycle caption';

  @override
  String get fontSerif => 'Instrument Serif';

  @override
  String get fontSans => 'Manrope';

  @override
  String get fontItalic => 'Editorial Italic';

  @override
  String get postalDetails => 'Postal Details & Stickers';

  @override
  String get tapToToggle => 'Tap to toggle';

  @override
  String get postmarkSeal => 'Postmark Seal';

  @override
  String get destinationBadge => 'Destination Badge';

  @override
  String get botanicalPack => 'Botanical Pack';

  @override
  String get photoEffects => 'Photo Effects';

  @override
  String get photoOnly => 'Photo only';

  @override
  String get effectNatural => 'Natural';

  @override
  String get effectWarm => 'Warm Film';

  @override
  String get effectVintage => 'Soft Vintage';

  @override
  String get effectMatte => 'Matte';

  @override
  String get effectBw => 'B&W';

  @override
  String get compositionLayout => 'Composition Layout';

  @override
  String get preservesPhoto => 'Preserves photo';

  @override
  String get layoutClassic => 'Classic Postage';

  @override
  String get layoutFull => 'Full Photo';

  @override
  String get layoutEditorial => 'Editorial';

  @override
  String get stampLayers => 'Stamp layers';

  @override
  String get layerPostmark => 'Postmark Decoration';

  @override
  String get layerTitle => 'Title & Date';

  @override
  String get layerFrame => 'Inner Frame';

  @override
  String get layerPhoto => 'Main Photo';

  @override
  String get layerPaper => 'Paper Background';

  @override
  String showLayer(String name) {
    return 'Show $name';
  }

  @override
  String hideLayer(String name) {
    return 'Hide $name';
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
  String get saveStamp => 'Save Stamp';

  @override
  String get saving => 'Saving...';

  @override
  String get stampName => 'Stamp name';

  @override
  String get stampNameHint => 'Give your stamp a name';

  @override
  String get clearStampName => 'Clear stamp name';

  @override
  String get date => 'Date';

  @override
  String get location => 'Location';

  @override
  String get addLocation => 'Add location';

  @override
  String get saveToCollection => 'Save to collection';

  @override
  String get newCollection => 'New collection';

  @override
  String get collectionName => 'Collection name';

  @override
  String get collectionNameHint => 'e.g., Summer 2026';

  @override
  String get createCollectionButton => 'Create Collection';

  @override
  String get untitledStamp => 'Untitled Stamp';

  @override
  String createdNamed(String name) {
    return 'Created \"$name\"';
  }

  @override
  String savedTo(String name) {
    return 'Saved to $name';
  }

  @override
  String get stampSavedLocally => 'Stamp saved locally';

  @override
  String get stampNotSaved => 'The stamp could not be saved. Try again.';

  @override
  String get collectionNotCreated =>
      'The collection could not be created. Try again.';

  @override
  String get myCollections => 'My Collections';

  @override
  String get createNewCollection => 'Create new collection';

  @override
  String get searchCollections => 'Search collections';

  @override
  String get gridView => 'Grid view';

  @override
  String get listView => 'List view';

  @override
  String get sortCollections => 'Sort collections';

  @override
  String get sortRecent => 'Recent';

  @override
  String get sortRecentLong => 'Recently Updated';

  @override
  String get sortNewest => 'Newest';

  @override
  String get sortAlphabetical => 'Alphabetical';

  @override
  String get sortAlphabeticalShort => 'A–Z';

  @override
  String get noAlbumsTitle => 'Give your memories a home.';

  @override
  String get noAlbumsBody =>
      'Group your favourite stamps into personal albums.';

  @override
  String noAlbumsMatch(String text) {
    return 'No collections match \"$text\".';
  }

  @override
  String get unsorted => 'Unsorted';

  @override
  String get unsortedBody => 'Waiting for an album';

  @override
  String get organize => 'Organize';

  @override
  String collectionOptions(String name) {
    return 'Collection options for $name';
  }

  @override
  String get favourited => 'Favourited';

  @override
  String get rename => 'Rename';

  @override
  String get changeCover => 'Change cover';

  @override
  String get favourite => 'Favourite';

  @override
  String get removeFavourite => 'Remove favourite';

  @override
  String get deleteAlbum => 'Delete album';

  @override
  String addedToFavourites(String name) {
    return 'Added \"$name\" to favourites';
  }

  @override
  String renamedTo(String name) {
    return 'Renamed to \"$name\"';
  }

  @override
  String updatedCover(String name) {
    return 'Updated cover for \"$name\"';
  }

  @override
  String get newCollectionTitle => 'New Collection';

  @override
  String get renameCollection => 'Rename Collection';

  @override
  String get saveName => 'Save Name';

  @override
  String get albumName => 'Album name';

  @override
  String get albumNameHint => 'e.g. Summer Postcards';

  @override
  String get coverPalette => 'Cover palette';

  @override
  String get tintBlush => 'Blush tint';

  @override
  String get tintSage => 'Sage tint';

  @override
  String get tintButter => 'Butter tint';

  @override
  String get tintPaper => 'Paper tint';

  @override
  String get untitledAlbum => 'Untitled Album';

  @override
  String get changeCoverTitle => 'Change Cover';

  @override
  String get giveAlbumName => 'Give your album a name';

  @override
  String get coverStyle => 'Cover style';

  @override
  String get useYourOwnPhoto => 'Use your own photo';

  @override
  String get addDescription => 'Add description (optional)';

  @override
  String get descriptionHint => 'Optional note about this album';

  @override
  String get coverFromGallery => 'Choose a photograph from Gallery';

  @override
  String get coverCycle => 'Cycle built-in album cover design';

  @override
  String get coverPhotoUpdated => 'Cover photo updated';

  @override
  String get albumNotSaved => 'The change could not be saved. Try again.';

  @override
  String get coverClassic => 'Classic';

  @override
  String get coverTravel => 'Travel';

  @override
  String get coverMinimal => 'Minimal';

  @override
  String get coverFloral => 'Floral';

  @override
  String get coverArtistic => 'Artistic';

  @override
  String get coverVintage => 'Vintage';

  @override
  String get justNow => 'Just now';

  @override
  String minutesAgo(int n) {
    return '${n}m ago';
  }

  @override
  String hoursAgo(int n) {
    return '${n}h ago';
  }

  @override
  String daysAgo(int n) {
    return '${n}d ago';
  }

  @override
  String weeksAgo(int n) {
    return '${n}w ago';
  }

  @override
  String monthsAgo(int n) {
    return '${n}mo ago';
  }

  @override
  String yearsAgo(int n) {
    return '${n}y ago';
  }

  @override
  String albumDeleted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Album deleted · $n stamps moved to Unsorted',
      one: 'Album deleted · 1 stamp moved to Unsorted',
      zero: 'Album deleted',
    );
    return '$_temp0';
  }

  @override
  String get collectionMenu => 'Collection options';

  @override
  String get editCollection => 'Edit collection';

  @override
  String get renameCollectionTitle => 'Rename collection';

  @override
  String get deleteCollection => 'Delete collection';

  @override
  String get collectionCoverUpdated => 'Collection cover updated';

  @override
  String get albumDeletedKept => 'Album deleted · stamps kept in library';

  @override
  String get stampsHeading => 'Stamps';

  @override
  String get sortStamps => 'Sort stamps';

  @override
  String get sortOldest => 'Oldest';

  @override
  String get sortName => 'Name';

  @override
  String get nothingCollected => 'Nothing collected yet.';

  @override
  String get addStamp => 'Add Stamp';

  @override
  String stampOptions(String name) {
    return 'Options for $name';
  }

  @override
  String get edit => 'Edit';

  @override
  String get moveToAnother => 'Move to another collection';

  @override
  String get moveToCollectionMenu => 'Move to Collection';

  @override
  String get moveToCollection => 'Move to collection';

  @override
  String get duplicate => 'Duplicate';

  @override
  String get removeFromCollection => 'Remove from collection';

  @override
  String get deleteStamp => 'Delete stamp';

  @override
  String get delete => 'Delete';

  @override
  String get deleteAlbumTitle => 'Delete album?';

  @override
  String deleteAlbumBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Its $n stamps are not deleted. They move to Unsorted.',
      one: 'Its 1 stamp is not deleted. It moves to Unsorted.',
      zero: 'This album has no stamps.',
    );
    return '$_temp0';
  }

  @override
  String get deleteStampTitle => 'Delete stamp?';

  @override
  String get deleteStampBody =>
      'This permanently deletes the stamp from your library.';

  @override
  String get removeStampBody =>
      'This permanently removes the stamp from your library.';

  @override
  String duplicated(String name) {
    return 'Duplicated \"$name\"';
  }

  @override
  String removedFromAlbum(String name) {
    return 'Removed \"$name\" from album · stamp kept';
  }

  @override
  String deletedNamed(String name) {
    return 'Deleted \"$name\"';
  }

  @override
  String get stampDeleted => 'Stamp deleted';

  @override
  String movedTo(String name) {
    return 'Moved to $name';
  }

  @override
  String get renameStamp => 'Rename stamp';

  @override
  String get toggleFavourite => 'Toggle favourite';

  @override
  String get stampAddedToFavourites => 'Added to favourites';

  @override
  String get moreOptionsMenu => 'More options';

  @override
  String get openFullScreen => 'Open full-screen stamp preview';

  @override
  String get closeFullScreen => 'Close full-screen preview';

  @override
  String get zoomStamp => 'Zoom stamp';

  @override
  String get share => 'Share';

  @override
  String get shareStamp => 'Share stamp';

  @override
  String get instagramStory => 'Instagram Story';

  @override
  String get instagramPost => 'Instagram Post';

  @override
  String get moreApps => 'More apps';

  @override
  String get removeLabel => 'Remove POSTMARK label';

  @override
  String get savedToGallery => 'Saved to device gallery';

  @override
  String get imageUnavailable => 'Image file unavailable';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get appearance => 'Appearance';

  @override
  String get accentColour => 'Accent Colour';

  @override
  String get accentCoral => 'Warm Coral';

  @override
  String get accentLavender => 'Lavender';

  @override
  String get accentSage => 'Sage';

  @override
  String get accentButter => 'Butter';

  @override
  String get accentRose => 'Rose';

  @override
  String get accentTeal => 'Teal';

  @override
  String themeApplied(String name) {
    return '$name theme applied';
  }

  @override
  String get editorAppearance => 'Editor Appearance';

  @override
  String get editorAppearanceNote => 'Applies to Stamp Editor only';

  @override
  String get lightMode => 'Light';

  @override
  String get darkMode => 'Dark';

  @override
  String get editorSetLight => 'Editor set to light mode';

  @override
  String get editorSetDark => 'Editor set to dark mode';

  @override
  String get storageAndBackup => 'Storage & Backup';

  @override
  String get backupAndRestore => 'Backup & Restore';

  @override
  String get googleDrive => 'Google Drive';

  @override
  String get localStorage => 'Local Storage';

  @override
  String get calculating => 'Calculating...';

  @override
  String storageUsed(String size) {
    return '$size used';
  }

  @override
  String get storageRefreshed => 'Local storage usage refreshed';

  @override
  String get preferences => 'Preferences';

  @override
  String get hapticFeedback => 'Haptic Feedback';

  @override
  String get hapticsOn => 'Haptic feedback enabled';

  @override
  String get hapticsOff => 'Haptic feedback disabled';

  @override
  String get exportFormat => 'Default Export Format';

  @override
  String exportFormatSet(String format) {
    return 'Default export: $format';
  }

  @override
  String get autoSaveDrafts => 'Auto-Save Drafts';

  @override
  String get autoSaveOn => 'Auto-save drafts enabled';

  @override
  String get autoSaveOff => 'Auto-save drafts disabled';

  @override
  String get appLanguage => 'App Language';

  @override
  String languageSet(String name) {
    return 'Language: $name';
  }

  @override
  String get postmarkPremium => 'POSTMARK Premium';

  @override
  String get managePremium => 'Manage Premium';

  @override
  String get aboutAndSupport => 'About & Support';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get contactSupport => 'Contact Support';

  @override
  String get ratePostmark => 'Rate POSTMARK';

  @override
  String get appVersionLabel => 'App Version';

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
  String get notConnected => 'Not connected';

  @override
  String get driveConnected => 'Connected';

  @override
  String get connectDrive => 'Connect Drive';

  @override
  String get disconnect => 'Disconnect';

  @override
  String get driveNowConnected => 'Google Drive connected';

  @override
  String get driveNowDisconnected => 'Google Drive disconnected';

  @override
  String get driveNotSetUp =>
      'Google Drive backup isn\'t available in this version yet.';

  @override
  String get driveOffline =>
      'No internet connection. Try again when you are online.';

  @override
  String get driveFull => 'Your Google Drive is full.';

  @override
  String get driveAccessLost =>
      'Google Drive needs your permission. Connect it again.';

  @override
  String get driveUnknown =>
      'Something went wrong with Google Drive. Try again later.';

  @override
  String get appDataBackup => 'App Data Backup';

  @override
  String get lastBackup => 'Last backup';

  @override
  String get never => 'Never';

  @override
  String get backupSize => 'Size';

  @override
  String get backupStatus => 'Status';

  @override
  String get notBackedUp => 'Not backed up';

  @override
  String get backupSuccess => 'Success';

  @override
  String get backUpNow => 'Back Up Now';

  @override
  String get backingUp => 'Backing up...';

  @override
  String backingUpPercent(String percent) {
    return 'Backing up... $percent';
  }

  @override
  String get backupFailed => 'Failed';

  @override
  String get backupSaved => 'Backup saved to Google Drive';

  @override
  String backupSavedWithout(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Backup saved without $n stamps whose photos are missing',
      one: 'Backup saved without 1 stamp whose photo is missing',
    );
    return '$_temp0';
  }

  @override
  String get connectDriveFirst => 'Connect Google Drive first to back up';

  @override
  String get automaticBackup => 'Automatic Backup';

  @override
  String get automaticBackupOn => 'Automatic backup enabled';

  @override
  String get automaticBackupOff => 'Automatic backup disabled';

  @override
  String get frequency => 'Frequency';

  @override
  String get daily => 'Daily';

  @override
  String get weekly => 'Weekly';

  @override
  String frequencySet(String name) {
    return 'Backup frequency: $name';
  }

  @override
  String get previousBackups => 'Previous Backups';

  @override
  String backupCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n backups',
      one: '1 backup',
    );
    return '$_temp0';
  }

  @override
  String get noBackupsYet => 'No backups yet.';

  @override
  String get backupActions => 'Backup actions';

  @override
  String get backupOptions => 'Backup Options';

  @override
  String get backupDeleted => 'Backup deleted';

  @override
  String get restoreBackup => 'Restore Backup';

  @override
  String get restoreBackupBody =>
      'Restore this backup? Your current local collection will be replaced.';

  @override
  String get restoringBackup => 'Restoring stamps & collections...';

  @override
  String get phoneFull => 'There isn\'t enough free space on this phone.';

  @override
  String get backupTooNew => 'Update POSTMARK to restore this backup';

  @override
  String get backupDamaged =>
      'This backup is damaged and can\'t be restored. Your collection is unchanged.';

  @override
  String get backupBusy => 'Please wait until the backup is done.';

  @override
  String get backupRestored => 'Collection restored successfully';

  @override
  String get closePremium => 'Close Premium';

  @override
  String get premiumHeadline => 'Make every\nmemory extraordinary.';

  @override
  String get premiumSubtitle =>
      'Unlock exclusive designs and more creative freedom.';

  @override
  String get benefitTemplates => 'Exclusive Templates';

  @override
  String get benefitTemplatesNote => 'Full premium stamp library.';

  @override
  String get benefitDesigns => 'Advanced Designs';

  @override
  String get benefitDesignsNote => 'Special frames & textures.';

  @override
  String get benefitFreedom => 'Creative Freedom';

  @override
  String get benefitFreedomNote => 'Custom sizes & typography.';

  @override
  String get benefitExport => 'Hi-Res Export';

  @override
  String get benefitExportNote => 'Larger, sharper stamp images.';

  @override
  String get bestValue => 'Best Value';

  @override
  String get yearlyAccess => 'Annual recurring access';

  @override
  String get monthlyAccess => 'Monthly recurring access';

  @override
  String get weeklyAccess => 'Weekly recurring access';

  @override
  String get yearlyBilling =>
      'Recurring annual billing via Google Play. Cancel anytime.';

  @override
  String get monthlyBilling =>
      'Recurring monthly billing via Google Play. Cancel anytime.';

  @override
  String get weeklyBilling =>
      'Recurring weekly billing via Google Play. Cancel anytime.';

  @override
  String openingBilling(String plan) {
    return 'Opening Google Play Billing ($plan)';
  }

  @override
  String get checkingPurchases => 'Checking Google Play purchases...';

  @override
  String get restorePurchases => 'Restore Purchases';

  @override
  String get currentPlan => 'Current plan';

  @override
  String get premiumWelcome => 'Welcome to POSTMARK Premium';

  @override
  String get premiumRestored => 'Your Premium is active';

  @override
  String planChanged(String plan) {
    return 'Your plan is now $plan';
  }

  @override
  String get alreadyYourPlan => 'This is already your plan';

  @override
  String get haveCode => 'Have a code?';

  @override
  String get reviewCode => 'Code';

  @override
  String get wrongCode => 'This code is not right. Check it and try again.';

  @override
  String get reviewAccessOn => 'Premium is on (review access)';

  @override
  String get turnOff => 'Turn off';

  @override
  String get reviewAccessOff => 'Review access is off';

  @override
  String get noPurchasesFound => 'No purchases found';

  @override
  String get purchasePending =>
      'Your payment is pending. Premium unlocks when it arrives.';

  @override
  String get purchaseFailed =>
      'The purchase did not go through. You can try again.';

  @override
  String get storeUnavailable =>
      'Google Play is not available right now. Please try again later.';

  @override
  String get terms => 'Terms';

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
    return '$name (Copy)';
  }

  @override
  String get newAlbumTag => 'NEW';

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
  String get albumFavourites => 'Favourites';

  @override
  String get albumDownloads => 'Downloads';

  @override
  String get photoNotOpened => 'This photo can\'t be opened. Try another one.';

  @override
  String get noRoomForPhoto =>
      'There is no room for this photo. Free some space and try again.';

  @override
  String get continueDraft => 'Continue your draft?';

  @override
  String get draftOrNew =>
      'You have an unfinished stamp. Starting a new one deletes it.';

  @override
  String get draftOrEdit =>
      'You have an unfinished stamp. Editing this one deletes it.';

  @override
  String get draftOrStartOver =>
      'You have unsaved changes to this stamp. Starting over deletes them.';

  @override
  String get startNew => 'Start new';

  @override
  String get editThisOne => 'Edit this one';

  @override
  String get startOver => 'Start over';

  @override
  String get draftNotSaved =>
      'The draft could not be saved. Free some space and try again.';

  @override
  String get effectVivid => 'Vivid';

  @override
  String get effectCinema => 'Cinema';

  @override
  String get effectCoolMist => 'Cool Mist';

  @override
  String get effectRose => 'Rose';

  @override
  String get effectSepia => 'Sepia';

  @override
  String get effectDusk => 'Dusk';

  @override
  String get saveChangesTitle => 'Save your changes?';

  @override
  String get saveChangesBody => 'They are not kept as a draft yet.';

  @override
  String get discard => 'Discard';

  @override
  String get madeWithPostmark => 'Made with POSTMARK';

  @override
  String get preparingImage => 'Preparing your stamp…';

  @override
  String get galleryRefused =>
      'To save stamps, allow POSTMARK to add photos in your phone\'s settings.';

  @override
  String get noRoomForStamp =>
      'There is no room for this stamp. Free some space and try again.';

  @override
  String get imageNotMade => 'This picture couldn\'t be made. Try again.';

  @override
  String get bookView => 'Book view';

  @override
  String get previousPage => 'Previous page';

  @override
  String get nextPage => 'Next page';

  @override
  String openingOf(String n, String total) {
    return '$n / $total';
  }

  @override
  String openingLabel(String n, String total) {
    return 'Pages $n of $total';
  }

  @override
  String bookPage(String n) {
    return 'Page $n';
  }

  @override
  String get titlePage => 'Title page';

  @override
  String bookImprint(String stamps, String years) {
    return '$stamps · $years';
  }

  @override
  String yearRange(String from, String to) {
    return '$from–$to';
  }

  @override
  String get styleArtistic => 'Artistic';

  @override
  String get styleMemories => 'Memories';

  @override
  String get styleCute => 'Cute';

  @override
  String get styleSpecialMoments => 'Special Moments';

  @override
  String get styleNature => 'Nature';

  @override
  String get styleDecorative => 'Decorative';

  @override
  String get styleModern => 'Modern';

  @override
  String get styleWarm => 'Warm';

  @override
  String get styleEditorial => 'Editorial';

  @override
  String get styleClean => 'Clean';

  @override
  String get shapeRectangular => 'Rectangular';

  @override
  String get orientationVertical => 'Vertical';

  @override
  String get orientationHorizontal => 'Horizontal';

  @override
  String get layoutFramed => 'Framed';

  @override
  String get layoutFullFrame => 'Full-frame';

  @override
  String get layoutDoubleFrame => 'Double-frame';

  @override
  String get borderPerforated => 'Perforated';

  @override
  String get featureBorder => 'Perforated border';

  @override
  String get featurePostmark => 'Postmark decoration';

  @override
  String get featureDate => 'Custom date';

  @override
  String get featureText => 'Editable text';

  @override
  String get featurePhoto => 'Photo replacement';

  @override
  String get featureSerif => 'Serif caption';

  @override
  String get featureTravelType => 'Travel typography';

  @override
  String get featureAtelierType => 'Atelier typography';

  @override
  String get sortPopular => 'Popular';

  @override
  String get sortRecentlyAdded => 'Recently Added';

  @override
  String templateCollection(String category) {
    return '$category Collection';
  }

  @override
  String get aboutSundayMemories =>
      'Warm weekend mornings, sunlit café tables, and quiet timeless framing.';

  @override
  String get aboutSomewhereBeautiful =>
      'Made for the places, journeys and moments you never want to forget.';

  @override
  String get aboutLittleBlooms =>
      'Fresh stems and soft light, pressed gently onto the page.';

  @override
  String get aboutModernMoments =>
      'Clean lines and open space for the everyday scenes you love.';

  @override
  String get aboutDearSummer =>
      'Long days, salty hair and the friends who made them golden.';

  @override
  String get aboutGoldenHour =>
      'Soft evening light framed by fine editorial rules and gallery proportions.';

  @override
  String get aboutPressedLinen =>
      'Quiet greens on soft linen, for slow and simple days.';

  @override
  String get aboutEveningToast =>
      'Candlelit tables and raised glasses, kept for years to come.';

  @override
  String get aboutWildflowerPost =>
      'A walk through tall grass, sent home with love.';

  @override
  String get aboutSomewhereNew =>
      'Clean alpine air, open roads, and crisp postage markings for your next trip.';

  @override
  String get aboutVintageAir =>
      'Sun-faded tones from the golden days of air mail.';

  @override
  String get aboutCoastalPost =>
      'Bright steps, blue water and a postcard from the shore.';

  @override
  String get aboutBotanical =>
      'A pressed-flower page for gardens, markets and bouquets.';

  @override
  String get aboutCleanFrame =>
      'Just your photo, a fine line and plenty of room to breathe.';

  @override
  String get aboutAtelier =>
      'Gallery tones and warm paper for your most striking photos.';

  @override
  String get aboutKeepsake =>
      'For the evenings you will still be talking about next year.';

  @override
  String get linkUnavailable => 'This isn\'t available in this version yet.';

  @override
  String get linkNotOpened => 'This page could not be opened. Try again.';

  @override
  String supportAddress(String address) {
    return 'Write to us at $address';
  }
}
