// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Postmark';

  @override
  String get brandName => 'POSTMARK';

  @override
  String get cancel => 'Cancelar';

  @override
  String get save => 'Guardar';

  @override
  String get close => 'Cerrar';

  @override
  String get back => 'Atrás';

  @override
  String get premium => 'Premium';

  @override
  String get navHome => 'Inicio';

  @override
  String get navExplore => 'Explorar';

  @override
  String get navCreate => 'Crear';

  @override
  String get navCollection => 'Colección';

  @override
  String get navSettings => 'Ajustes';

  @override
  String get createNewStamp => 'Crear un sello nuevo';

  @override
  String percentValue(int value) {
    return '$value %';
  }

  @override
  String get skip => 'Omitir';

  @override
  String get continueLabel => 'Continuar';

  @override
  String get getStarted => 'Empezar';

  @override
  String get tagline => 'Haz memorables tus momentos.';

  @override
  String get preparingMemories => 'Preparando tus recuerdos';

  @override
  String onboardingStep(int step, int total) {
    return 'Página $step de $total';
  }

  @override
  String get onboarding1Title => 'Tus fotos,\nconvertidas en sellos.';

  @override
  String get onboarding1Body =>
      'Convierte tus momentos favoritos en pequeños recuerdos. Crea sellos personalizados con estilos que sientas tuyos.';

  @override
  String get onboarding2Title => 'Pequeños momentos.\nBellamente reunidos.';

  @override
  String get onboarding2Body =>
      'Crea tus propios álbumes, organiza tus sellos favoritos y forma una colección de recuerdos que vale la pena guardar.';

  @override
  String get onboarding3Title => 'Tus recuerdos,\nsiempre tuyos.';

  @override
  String get onboarding3Body =>
      'Tus sellos se quedan en tu dispositivo. Haz una copia de tu colección en Google Drive y restáurala cuando quieras.';

  @override
  String get travelCollection => 'Colección de viajes';

  @override
  String get momentsAndPlaces => 'Momentos y lugares';

  @override
  String memoriesCount(String n) {
    return '$n recuerdos';
  }

  @override
  String get travels => 'Viajes';

  @override
  String get family => 'Familia';

  @override
  String get moments => 'Momentos';

  @override
  String get privateAlbum => 'Álbum privado';

  @override
  String get onDevice => 'En el dispositivo';

  @override
  String get backup => 'Copia';

  @override
  String get restore => 'Restaurar';

  @override
  String get storedOnDevice =>
      'Guardado en tu dispositivo. Con copia cuando tú decidas.';

  @override
  String get yourMemoryStudio => 'Tu estudio de recuerdos';

  @override
  String get homeTitle => 'Crea algo memorable.';

  @override
  String get homeSubtitle =>
      'Convierte tus fotos favoritas en sellos de colección.';

  @override
  String get nextMemoryAwaits => 'Tu próximo recuerdo te espera.';

  @override
  String get createStamp => 'Crear sello';

  @override
  String get exploreTemplates => 'Explorar plantillas';

  @override
  String get findYourStyle => 'Encuentra tu estilo';

  @override
  String get seeAll => 'Ver todo';

  @override
  String get viewAll => 'Mostrar todo';

  @override
  String get yourCollection => 'Tu colección';

  @override
  String get memoriesWillLiveHere => 'Tus recuerdos vivirán aquí.';

  @override
  String get createCollection => 'Crear colección';

  @override
  String get styleVintage => 'Vintage';

  @override
  String get styleTravel => 'Viajes';

  @override
  String get styleFloral => 'Floral';

  @override
  String get styleMinimal => 'Minimalista';

  @override
  String albumCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n álbumes',
      one: '$n álbum',
    );
    return '$_temp0';
  }

  @override
  String stampCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sellos',
      one: '$n sello',
    );
    return '$_temp0';
  }

  @override
  String unsortedStampCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sellos sin clasificar',
      one: '$n sello sin clasificar',
    );
    return '$_temp0';
  }

  @override
  String albumsAndStamps(String albums, String stamps) {
    return '$albums · $stamps';
  }

  @override
  String get stampLibrary => 'La biblioteca de sellos';

  @override
  String get exploreTitle => 'Encuentra tu estilo.';

  @override
  String get exploreSubtitle => 'Diseños bonitos para cada pequeño recuerdo.';

  @override
  String get searchTemplatesHint => 'Buscar estilos, temas...';

  @override
  String get searchTemplatesLabel => 'Buscar estilos y temas de sellos';

  @override
  String get clearSearch => 'Borrar búsqueda';

  @override
  String get filterAll => 'Todos';

  @override
  String get free => 'Gratis';

  @override
  String get filter => 'Filtrar';

  @override
  String get editorsPick => 'Nuestra elección';

  @override
  String get editorsPickTitle => 'Un pedacito de todas partes';

  @override
  String get editorsPickBody => 'Una bonita colección inspirada en los viajes.';

  @override
  String get exploreCollection => 'Explorar la colección';

  @override
  String get exploreDesigns => 'Explorar diseños';

  @override
  String get noStampsFound => 'No se encontraron sellos.';

  @override
  String get noStampsFoundBody => 'Prueba otra búsqueda o explora otro estilo.';

  @override
  String get freshlyAdded => 'Recién añadidos';

  @override
  String get freshlyAddedBody => 'Diseños nuevos para tu próximo recuerdo.';

  @override
  String get newLabel => 'Nuevo';

  @override
  String get filterAndSort => 'Filtrar y ordenar';

  @override
  String get format => 'Formato';

  @override
  String get style => 'Estilo';

  @override
  String get sortBy => 'Ordenar por';

  @override
  String get clearAll => 'Borrar todo';

  @override
  String get apply => 'Aplicar';

  @override
  String get template => 'Plantilla';

  @override
  String get addToFavourites => 'Añadir a favoritos';

  @override
  String get removeFromFavourites => 'Quitar de favoritos';

  @override
  String get savedToFavourites => 'Guardado en favoritos';

  @override
  String get removedFromFavourites => 'Quitado de favoritos';

  @override
  String get shareTemplatePreview => 'Compartir vista previa de la plantilla';

  @override
  String get designPreview => 'Vista previa del diseño';

  @override
  String get original => 'Original';

  @override
  String get alternate => 'Alternativo';

  @override
  String get photoWillReplace => 'Tu foto sustituirá a la imagen de muestra.';

  @override
  String get specifications => 'Especificaciones';

  @override
  String get specOrientation => 'Orientación';

  @override
  String get specShape => 'Forma';

  @override
  String get specPhotoLayout => 'Disposición';

  @override
  String get specDesignStyle => 'Estilo de diseño';

  @override
  String get specBorder => 'Borde';

  @override
  String get whatsIncluded => 'Qué incluye';

  @override
  String get youMightAlsoLike => 'También te puede gustar';

  @override
  String get unlockPremium => 'Desbloquear Premium';

  @override
  String get useThisTemplate => 'Usar esta plantilla';

  @override
  String get exploreFreeTemplates => 'Ver plantillas gratuitas';

  @override
  String get postmarkStudio => 'Postmark Studio';

  @override
  String get unlockAllDesigns => 'Desbloquea todos los diseños';

  @override
  String get unlockAllDesignsBody =>
      'Acceso ilimitado a todas las plantillas de colección, bordes exclusivos y ediciones de viaje.';

  @override
  String get unlockAndUse => 'Desbloquear y usar esta plantilla';

  @override
  String get planYearly => 'Anual';

  @override
  String get planMonthly => 'Mensual';

  @override
  String get planWeekly => 'Semanal';

  @override
  String pricePerYear(String price) {
    return '$price / año';
  }

  @override
  String pricePerMonth(String price) {
    return '$price / mes';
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
      other: '$n diseños',
      one: '$n diseño',
    );
    return '$_temp0';
  }

  @override
  String get newStamp => 'Sello nuevo';

  @override
  String get chooseYourPhoto => 'Elige tu foto.';

  @override
  String get chooseYourPhotoBody =>
      'Elige un momento que te gustaría convertir en sello.';

  @override
  String get yourSelectedTemplate => 'Tu plantilla elegida';

  @override
  String get change => 'Cambiar';

  @override
  String get chooseFromGallery => 'Elegir de la galería';

  @override
  String get selectFromPhotos => 'Elige entre tus fotos';

  @override
  String get takeAPhoto => 'Hacer una foto';

  @override
  String get captureNewMoment => 'Captura un nuevo momento';

  @override
  String get recentPhotos => 'Fotos recientes';

  @override
  String get recent => 'Recientes';

  @override
  String get albums => 'Álbumes';

  @override
  String get photos => 'Fotos';

  @override
  String get screenshots => 'Capturas';

  @override
  String get noPhotosYet => 'Aún no hay fotos.';

  @override
  String get noPhotosYetBody =>
      'Elige una foto de tu dispositivo o captura un nuevo momento.';

  @override
  String get selectedPhoto => 'Foto elegida';

  @override
  String get removeSelectedPhoto => 'Quitar la foto elegida';

  @override
  String get photoStaysOnDevice => 'Tu foto se queda en tu dispositivo.';

  @override
  String get photoAlbums => 'Álbumes de fotos';

  @override
  String get chooseMorePhotos => 'Elegir más fotos';

  @override
  String photoSize(String width, String height, String format) {
    return '$width × $height · $format';
  }

  @override
  String photoCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n fotos',
      one: '$n foto',
    );
    return '$_temp0';
  }

  @override
  String photoTile(int n) {
    return 'Foto $n';
  }

  @override
  String get closeCamera => 'Cerrar cámara';

  @override
  String get flash => 'Flash';

  @override
  String get auto => 'Auto';

  @override
  String get on => 'Sí';

  @override
  String get off => 'No';

  @override
  String get toggleGrid => 'Mostrar u ocultar la cuadrícula';

  @override
  String get moreCameraOptions => 'Más opciones de cámara';

  @override
  String get timer => 'Temporizador';

  @override
  String get grid => 'Cuadrícula';

  @override
  String get aspectRatio => 'Proporción';

  @override
  String get cameraSettings => 'Ajustes de cámara';

  @override
  String get cameraAccessNeeded => 'Se necesita acceso a la cámara';

  @override
  String get cameraAccessNeededBody =>
      'Permite el uso de la cámara para hacer una foto para tu sello.';

  @override
  String get tryAgain => 'Reintentar';

  @override
  String get useGallery => 'Usar galería';

  @override
  String get openPhotoSelection => 'Abrir selección de fotos';

  @override
  String get capturePhoto => 'Hacer foto';

  @override
  String get switchCamera => 'Cambiar entre cámara frontal y trasera';

  @override
  String get photoMode => 'Foto';

  @override
  String get portraitMode => 'Retrato';

  @override
  String get cameraFailed => 'No se pudo hacer la foto. Inténtalo de nuevo.';

  @override
  String labelValue(String label, String value) {
    return '$label: $value';
  }

  @override
  String get retake => 'Repetir';

  @override
  String get editPhoto => 'Editar foto';

  @override
  String get replace => 'Cambiar';

  @override
  String get replacePhoto => 'Cambiar foto';

  @override
  String get takeNewPhoto => 'Hacer otra foto';

  @override
  String get stampShape => 'Forma del sello';

  @override
  String get stampSize => 'Tamaño del sello';

  @override
  String get shapePortrait => 'Vertical';

  @override
  String get shapeLandscape => 'Horizontal';

  @override
  String get shapeSquare => 'Cuadrado';

  @override
  String get shapeCircle => 'Círculo';

  @override
  String get sizeSmall => 'Pequeño';

  @override
  String get sizeMedium => 'Mediano';

  @override
  String get sizeLarge => 'Grande';

  @override
  String sizeInMm(String width, String height) {
    return '$width×$height mm';
  }

  @override
  String get chooseAStyle => 'Elige un estilo';

  @override
  String get seeAllTitle => 'Ver todo';

  @override
  String get continueToEditor => 'Continuar al editor';

  @override
  String get reset => 'Restablecer';

  @override
  String get crop => 'Recortar';

  @override
  String get rotate => 'Girar';

  @override
  String get flip => 'Voltear';

  @override
  String get brightness => 'Brillo';

  @override
  String get contrast => 'Contraste';

  @override
  String get saturation => 'Saturación';

  @override
  String timerSeconds(int n) {
    return '${n}s';
  }

  @override
  String get stampSetup => 'Formato del sello';

  @override
  String get makeItYours => 'Hazlo tuyo';

  @override
  String get shapeYourStamp => 'Da forma a tu sello.';

  @override
  String get shapeYourStampBody =>
      'Elige un formato que dé carácter propio a tu recuerdo.';

  @override
  String get livePreview => 'Vista en vivo';

  @override
  String get chooseYourShape => 'Elige la forma';

  @override
  String get selectYourSize => 'Elige el tamaño';

  @override
  String get customSize => 'Tamaño personalizado';

  @override
  String get sizeSmallHint => 'Compacto';

  @override
  String get sizeMediumHint => 'Recomendado';

  @override
  String get sizeLargeHint => 'Más detalle';

  @override
  String get photoFraming => 'Encuadre de la foto';

  @override
  String get adjustPhoto => 'Ajustar foto';

  @override
  String get adjustPhotoHint => 'Arrastra o pellizca la foto para colocarla';

  @override
  String get done => 'Listo';

  @override
  String get fillFrame => 'Llenar marco';

  @override
  String get fillFrameHint => 'De borde a borde';

  @override
  String get fitPhoto => 'Foto entera';

  @override
  String get fitPhotoHint => 'Imagen completa';

  @override
  String get detailShape => 'Forma';

  @override
  String get detailSize => 'Tamaño';

  @override
  String get detailRatio => 'Proporción';

  @override
  String get detailExport => 'Exportar';

  @override
  String get printAndWeb => 'Impresión y web';

  @override
  String get templateDefaultsRestored => 'Valores de la plantilla restaurados';

  @override
  String get premiumCustomDimensions => 'Dimensiones personalizadas Premium';

  @override
  String get customStampSize => 'Tamaño de sello personalizado';

  @override
  String get lockRatio => 'Bloquear proporción';

  @override
  String get width => 'Ancho';

  @override
  String get height => 'Alto';

  @override
  String recommendedRange(String min, String max, String unit) {
    return 'Rango recomendado: $min – $max $unit.';
  }

  @override
  String widthOutOfRange(String min, String max, String unit) {
    return 'El ancho debe ser de $min – $max $unit.';
  }

  @override
  String heightOutOfRange(String min, String max, String unit) {
    return 'El alto debe ser de $min – $max $unit.';
  }

  @override
  String get applySize => 'Aplicar tamaño';

  @override
  String get customSizeApplied => 'Tamaño personalizado aplicado';

  @override
  String get editor => 'Editor';

  @override
  String get closeEditor => 'Cerrar editor';

  @override
  String get undo => 'Deshacer el último cambio';

  @override
  String get redo => 'Rehacer cambio';

  @override
  String get lightWorkspace => 'Espacio de trabajo claro';

  @override
  String get darkWorkspace => 'Espacio de trabajo oscuro';

  @override
  String get moreEditorOptions => 'Más opciones del editor';

  @override
  String get zoomIn => 'Acercar';

  @override
  String get zoomOut => 'Alejar';

  @override
  String get fit => 'Ajustar';

  @override
  String get layers => 'Capas';

  @override
  String get showGuides => 'Mostrar guías';

  @override
  String get hideGuides => 'Ocultar guías';

  @override
  String get resetDesign => 'Restablecer diseño';

  @override
  String get saveDraft => 'Guardar borrador';

  @override
  String get saveDraftMenu => 'Guardar borrador';

  @override
  String get draftSaved => 'Borrador guardado en el dispositivo';

  @override
  String get selectPhotoLayer => 'Elegir la capa de la foto';

  @override
  String get selectCaptionLayer => 'Editar el texto del título';

  @override
  String get editCaption => 'Editar título';

  @override
  String get toolPhoto => 'Foto';

  @override
  String get toolFrame => 'Marco';

  @override
  String get toolBorder => 'Borde';

  @override
  String get toolBackground => 'Fondo';

  @override
  String get toolText => 'Texto';

  @override
  String get toolElements => 'Elementos';

  @override
  String get toolEffects => 'Efectos';

  @override
  String get toolLayout => 'Diseño';

  @override
  String get photoAdjustments => 'Ajustes de la foto';

  @override
  String get restoreOriginal => 'Restaurar original';

  @override
  String get photoRestored => 'Foto restaurada';

  @override
  String get flipHorizontal => 'Voltear H';

  @override
  String get flipVertical => 'Voltear V';

  @override
  String get warmth => 'Calidez';

  @override
  String get stampFrame => 'Marco del sello';

  @override
  String get frameClassic => 'Clásico';

  @override
  String get frameMinimal => 'Minimalista';

  @override
  String get frameDouble => 'Doble';

  @override
  String get frameOrnate => 'Ornamentado';

  @override
  String get perforatedBorder => 'Borde perforado';

  @override
  String get edgeStyle => 'Estilo del borde';

  @override
  String get edgeClassic => 'Perforado clásico';

  @override
  String get edgeFine => 'Perforado fino';

  @override
  String get edgeScalloped => 'Festoneado';

  @override
  String get edgeStraight => 'Recto';

  @override
  String get stampPaperColour => 'Color del papel';

  @override
  String get artworkOnly => 'Solo el diseño';

  @override
  String get paperWhite => 'Papel blanco';

  @override
  String get paperIvory => 'Papel marfil cálido';

  @override
  String get paperBlush => 'Papel rosa pálido';

  @override
  String get paperPeach => 'Papel melocotón';

  @override
  String get paperSage => 'Papel salvia';

  @override
  String get paperButter => 'Papel amarillo mantequilla';

  @override
  String get typographyCaptions => 'Tipografía y títulos';

  @override
  String get cycleCaption => 'Cambiar título';

  @override
  String get fontSerif => 'Instrument Serif';

  @override
  String get fontSans => 'Manrope';

  @override
  String get fontItalic => 'Cursiva editorial';

  @override
  String get postalDetails => 'Detalles postales y pegatinas';

  @override
  String get tapToToggle => 'Toca para activar';

  @override
  String get postmarkSeal => 'Matasellos';

  @override
  String get destinationBadge => 'Insignia de destino';

  @override
  String get botanicalPack => 'Pack botánico';

  @override
  String get photoEffects => 'Efectos de foto';

  @override
  String get photoOnly => 'Solo la foto';

  @override
  String get effectNatural => 'Natural';

  @override
  String get effectWarm => 'Película cálida';

  @override
  String get effectVintage => 'Vintage suave';

  @override
  String get effectMatte => 'Mate';

  @override
  String get effectBw => 'B/N';

  @override
  String get compositionLayout => 'Composición';

  @override
  String get preservesPhoto => 'Conserva la foto';

  @override
  String get layoutClassic => 'Sello clásico';

  @override
  String get layoutFull => 'Foto completa';

  @override
  String get layoutEditorial => 'Editorial';

  @override
  String get stampLayers => 'Capas del sello';

  @override
  String get layerPostmark => 'Decoración de matasellos';

  @override
  String get layerTitle => 'Título y fecha';

  @override
  String get layerFrame => 'Marco interior';

  @override
  String get layerPhoto => 'Foto principal';

  @override
  String get layerPaper => 'Fondo de papel';

  @override
  String showLayer(String name) {
    return 'Mostrar $name';
  }

  @override
  String hideLayer(String name) {
    return 'Ocultar $name';
  }

  @override
  String styleCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n estilos',
      one: '$n estilo',
    );
    return '$_temp0';
  }

  @override
  String get saveStamp => 'Guardar sello';

  @override
  String get saving => 'Guardando...';

  @override
  String get stampName => 'Nombre del sello';

  @override
  String get stampNameHint => 'Ponle nombre a tu sello';

  @override
  String get clearStampName => 'Borrar el nombre del sello';

  @override
  String get date => 'Fecha';

  @override
  String get location => 'Lugar';

  @override
  String get addLocation => 'Añadir lugar';

  @override
  String get saveToCollection => 'Guardar en una colección';

  @override
  String get newCollection => 'Nueva colección';

  @override
  String get collectionName => 'Nombre de la colección';

  @override
  String get collectionNameHint => 'p. ej., Verano 2026';

  @override
  String get createCollectionButton => 'Crear colección';

  @override
  String get untitledStamp => 'Sello sin título';

  @override
  String createdNamed(String name) {
    return '«$name» creada';
  }

  @override
  String savedTo(String name) {
    return 'Guardado en $name';
  }

  @override
  String get stampSavedLocally => 'Sello guardado en el dispositivo';

  @override
  String get stampNotSaved =>
      'No se pudo guardar el sello. Inténtalo de nuevo.';

  @override
  String get collectionNotCreated =>
      'No se pudo crear la colección. Inténtalo de nuevo.';

  @override
  String get myCollections => 'Mis colecciones';

  @override
  String get createNewCollection => 'Crear una colección nueva';

  @override
  String get searchCollections => 'Buscar colecciones';

  @override
  String get gridView => 'Vista de cuadrícula';

  @override
  String get listView => 'Vista de lista';

  @override
  String get sortCollections => 'Ordenar colecciones';

  @override
  String get sortRecent => 'Recientes';

  @override
  String get sortRecentLong => 'Últimas actualizadas';

  @override
  String get sortNewest => 'Más nuevos';

  @override
  String get sortAlphabetical => 'Alfabético';

  @override
  String get sortAlphabeticalShort => 'A–Z';

  @override
  String get noAlbumsTitle => 'Dales un hogar a tus recuerdos.';

  @override
  String get noAlbumsBody =>
      'Reúne tus sellos favoritos en álbumes personales.';

  @override
  String noAlbumsMatch(String text) {
    return 'Ninguna colección coincide con «$text».';
  }

  @override
  String get unsorted => 'Sin clasificar';

  @override
  String get unsortedBody => 'A la espera de un álbum';

  @override
  String get organize => 'Organizar';

  @override
  String collectionOptions(String name) {
    return 'Opciones de la colección $name';
  }

  @override
  String get favourited => 'Favorito';

  @override
  String get rename => 'Cambiar nombre';

  @override
  String get changeCover => 'Cambiar portada';

  @override
  String get favourite => 'Marcar favorito';

  @override
  String get removeFavourite => 'Quitar favorito';

  @override
  String get deleteAlbum => 'Eliminar álbum';

  @override
  String addedToFavourites(String name) {
    return '«$name» añadido a favoritos';
  }

  @override
  String renamedTo(String name) {
    return 'Nuevo nombre: «$name»';
  }

  @override
  String updatedCover(String name) {
    return 'Portada de «$name» actualizada';
  }

  @override
  String get newCollectionTitle => 'Nueva colección';

  @override
  String get renameCollection => 'Cambiar nombre de la colección';

  @override
  String get saveName => 'Guardar nombre';

  @override
  String get albumName => 'Nombre del álbum';

  @override
  String get albumNameHint => 'p. ej., Postales de verano';

  @override
  String get coverPalette => 'Paleta de la portada';

  @override
  String get tintBlush => 'Tono rosa pálido';

  @override
  String get tintSage => 'Tono salvia';

  @override
  String get tintButter => 'Tono mantequilla';

  @override
  String get tintPaper => 'Tono papel';

  @override
  String get untitledAlbum => 'Álbum sin título';

  @override
  String get changeCoverTitle => 'Cambiar portada';

  @override
  String get giveAlbumName => 'Ponle nombre a tu álbum';

  @override
  String get coverStyle => 'Estilo de portada';

  @override
  String get useYourOwnPhoto => 'Usar tu propia foto';

  @override
  String get addDescription => 'Añadir descripción (opcional)';

  @override
  String get descriptionHint => 'Nota opcional sobre este álbum';

  @override
  String get coverFromGallery => 'Elegir una foto de la galería';

  @override
  String get coverCycle => 'Cambiar entre portadas incluidas';

  @override
  String get coverPhotoUpdated => 'Foto de portada actualizada';

  @override
  String get albumNotSaved =>
      'No se pudo guardar el cambio. Inténtalo de nuevo.';

  @override
  String get coverClassic => 'Clásico';

  @override
  String get coverTravel => 'Viajes';

  @override
  String get coverMinimal => 'Minimalista';

  @override
  String get coverFloral => 'Floral';

  @override
  String get coverArtistic => 'Artístico';

  @override
  String get coverVintage => 'Vintage';

  @override
  String get justNow => 'Ahora mismo';

  @override
  String minutesAgo(int n) {
    return 'hace $n min';
  }

  @override
  String hoursAgo(int n) {
    return 'hace $n h';
  }

  @override
  String daysAgo(int n) {
    return 'hace $n d';
  }

  @override
  String weeksAgo(int n) {
    return 'hace $n sem.';
  }

  @override
  String monthsAgo(int n) {
    return 'hace $n mes(es)';
  }

  @override
  String yearsAgo(int n) {
    return 'hace $n año(s)';
  }

  @override
  String albumDeleted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Álbum eliminado · $n sellos pasaron a Sin clasificar',
      one: 'Álbum eliminado · $n sello pasó a Sin clasificar',
      zero: 'Álbum eliminado',
    );
    return '$_temp0';
  }

  @override
  String get collectionMenu => 'Opciones de la colección';

  @override
  String get editCollection => 'Editar colección';

  @override
  String get renameCollectionTitle => 'Cambiar nombre de la colección';

  @override
  String get deleteCollection => 'Eliminar colección';

  @override
  String get collectionCoverUpdated => 'Portada de la colección actualizada';

  @override
  String get albumDeletedKept => 'Álbum eliminado · los sellos se conservan';

  @override
  String get stampsHeading => 'Sellos';

  @override
  String get sortStamps => 'Ordenar sellos';

  @override
  String get sortOldest => 'Más antiguos';

  @override
  String get sortName => 'Nombre';

  @override
  String get nothingCollected => 'Aún no hay nada aquí.';

  @override
  String get addStamp => 'Añadir sello';

  @override
  String stampOptions(String name) {
    return 'Opciones de $name';
  }

  @override
  String get edit => 'Editar';

  @override
  String get moveToAnother => 'Mover a otra colección';

  @override
  String get moveToCollectionMenu => 'Mover a una colección';

  @override
  String get moveToCollection => 'Mover a una colección';

  @override
  String get duplicate => 'Duplicar';

  @override
  String get removeFromCollection => 'Quitar de la colección';

  @override
  String get deleteStamp => 'Eliminar sello';

  @override
  String get delete => 'Eliminar';

  @override
  String get deleteAlbumTitle => '¿Eliminar el álbum?';

  @override
  String deleteAlbumBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Sus $n sellos no se eliminan: pasan a Sin clasificar.',
      one: 'Su $n sello no se elimina: pasa a Sin clasificar.',
      zero: 'Este álbum no tiene sellos.',
    );
    return '$_temp0';
  }

  @override
  String get deleteStampTitle => '¿Eliminar el sello?';

  @override
  String get deleteStampBody =>
      'El sello se eliminará para siempre de tu biblioteca.';

  @override
  String get removeStampBody =>
      'El sello se quitará para siempre de tu biblioteca.';

  @override
  String duplicated(String name) {
    return '«$name» duplicado';
  }

  @override
  String removedFromAlbum(String name) {
    return '«$name» quitado del álbum · el sello se conserva';
  }

  @override
  String deletedNamed(String name) {
    return '«$name» eliminado';
  }

  @override
  String get stampDeleted => 'Sello eliminado';

  @override
  String movedTo(String name) {
    return 'Movido a $name';
  }

  @override
  String get renameStamp => 'Cambiar nombre del sello';

  @override
  String get toggleFavourite => 'Añadir o quitar de favoritos';

  @override
  String get stampAddedToFavourites => 'Añadido a favoritos';

  @override
  String get moreOptionsMenu => 'Más opciones';

  @override
  String get openFullScreen => 'Abrir vista del sello a pantalla completa';

  @override
  String get closeFullScreen => 'Cerrar pantalla completa';

  @override
  String get zoomStamp => 'Ampliar sello';

  @override
  String get share => 'Compartir';

  @override
  String get shareStamp => 'Compartir sello';

  @override
  String get instagramStory => 'Historia de Instagram';

  @override
  String get instagramPost => 'Publicación de Instagram';

  @override
  String get moreApps => 'Más apps';

  @override
  String get removeLabel => 'Quitar la etiqueta POSTMARK';

  @override
  String get savedToGallery => 'Guardado en la galería';

  @override
  String get imageUnavailable => 'Archivo de imagen no disponible';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get appearance => 'Apariencia';

  @override
  String get accentColour => 'Color de acento';

  @override
  String get accentCoral => 'Coral cálido';

  @override
  String get accentLavender => 'Lavanda';

  @override
  String get accentSage => 'Salvia';

  @override
  String get accentButter => 'Mantequilla';

  @override
  String get accentRose => 'Rosa';

  @override
  String get accentTeal => 'Verde azulado';

  @override
  String themeApplied(String name) {
    return 'Tema $name aplicado';
  }

  @override
  String get editorAppearance => 'Apariencia del editor';

  @override
  String get editorAppearanceNote => 'Solo se aplica al editor de sellos';

  @override
  String get lightMode => 'Claro';

  @override
  String get darkMode => 'Oscuro';

  @override
  String get editorSetLight => 'Editor en modo claro';

  @override
  String get editorSetDark => 'Editor en modo oscuro';

  @override
  String get storageAndBackup => 'Almacenamiento y copias';

  @override
  String get backupAndRestore => 'Copia y restauración';

  @override
  String get googleDrive => 'Google Drive';

  @override
  String get localStorage => 'Almacenamiento local';

  @override
  String get calculating => 'Calculando...';

  @override
  String storageUsed(String size) {
    return '$size en uso';
  }

  @override
  String get storageRefreshed => 'Almacenamiento local actualizado';

  @override
  String get preferences => 'Preferencias';

  @override
  String get hapticFeedback => 'Vibración táctil';

  @override
  String get hapticsOn => 'Vibración táctil activada';

  @override
  String get hapticsOff => 'Vibración táctil desactivada';

  @override
  String get exportFormat => 'Formato de exportación';

  @override
  String exportFormatSet(String format) {
    return 'Exportación predeterminada: $format';
  }

  @override
  String get autoSaveDrafts => 'Guardar borradores solos';

  @override
  String get autoSaveOn => 'Guardado automático de borradores activado';

  @override
  String get autoSaveOff => 'Guardado automático de borradores desactivado';

  @override
  String get appLanguage => 'Idioma de la app';

  @override
  String languageSet(String name) {
    return 'Idioma: $name';
  }

  @override
  String get postmarkPremium => 'POSTMARK Premium';

  @override
  String get managePremium => 'Gestionar Premium';

  @override
  String get aboutAndSupport => 'Información y ayuda';

  @override
  String get privacyPolicy => 'Política de privacidad';

  @override
  String get termsOfService => 'Términos del servicio';

  @override
  String get contactSupport => 'Contactar con soporte';

  @override
  String get ratePostmark => 'Valorar POSTMARK';

  @override
  String get appVersionLabel => 'Versión de la app';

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
  String get notConnected => 'Sin conectar';

  @override
  String get driveConnected => 'Conectado';

  @override
  String get connectDrive => 'Conectar Drive';

  @override
  String get disconnect => 'Desconectar';

  @override
  String get driveNowConnected => 'Google Drive conectado';

  @override
  String get driveNowDisconnected => 'Google Drive desconectado';

  @override
  String get driveNotSetUp =>
      'La copia en Google Drive aún no está disponible en esta versión.';

  @override
  String get driveOffline =>
      'Sin conexión a internet. Inténtalo cuando tengas conexión.';

  @override
  String get driveFull => 'Tu Google Drive está lleno.';

  @override
  String get driveAccessLost =>
      'Google Drive necesita tu permiso. Conéctalo de nuevo.';

  @override
  String get driveUnknown =>
      'Algo falló con Google Drive. Inténtalo más tarde.';

  @override
  String get appDataBackup => 'Copia de los datos';

  @override
  String get lastBackup => 'Última copia';

  @override
  String get never => 'Nunca';

  @override
  String get backupSize => 'Tamaño';

  @override
  String get backupStatus => 'Estado';

  @override
  String get notBackedUp => 'Sin copia';

  @override
  String get backupSuccess => 'Correcta';

  @override
  String get backUpNow => 'Hacer copia ahora';

  @override
  String get backingUp => 'Haciendo copia...';

  @override
  String backingUpPercent(String percent) {
    return 'Haciendo copia... $percent';
  }

  @override
  String get backupFailed => 'Falló';

  @override
  String get backupSaved => 'Copia guardada en Google Drive';

  @override
  String backupSavedWithout(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Copia guardada sin $n sellos cuyas fotos faltan',
      one: 'Copia guardada sin $n sello cuya foto falta',
    );
    return '$_temp0';
  }

  @override
  String get connectDriveFirst =>
      'Conecta primero Google Drive para hacer una copia';

  @override
  String get automaticBackup => 'Copia automática';

  @override
  String get automaticBackupOn => 'Copia automática activada';

  @override
  String get automaticBackupOff => 'Copia automática desactivada';

  @override
  String get frequency => 'Frecuencia';

  @override
  String get daily => 'Diaria';

  @override
  String get weekly => 'Semanal';

  @override
  String frequencySet(String name) {
    return 'Frecuencia de la copia: $name';
  }

  @override
  String get previousBackups => 'Copias anteriores';

  @override
  String backupCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n copias',
      one: '$n copia',
    );
    return '$_temp0';
  }

  @override
  String get noBackupsYet => 'Aún no hay copias.';

  @override
  String get backupActions => 'Acciones de la copia';

  @override
  String get backupOptions => 'Opciones de la copia';

  @override
  String get backupDeleted => 'Copia eliminada';

  @override
  String get restoreBackup => 'Restaurar copia';

  @override
  String get restoreBackupBody =>
      '¿Restaurar esta copia? Tu colección actual será sustituida.';

  @override
  String get restoringBackup => 'Restaurando sellos y colecciones...';

  @override
  String get phoneFull => 'No hay suficiente espacio libre en este teléfono.';

  @override
  String get backupTooNew => 'Actualiza POSTMARK para restaurar esta copia';

  @override
  String get backupDamaged =>
      'Esta copia está dañada y no se puede restaurar. Tu colección no ha cambiado.';

  @override
  String get backupBusy => 'Espera a que termine la copia.';

  @override
  String get backupRestored => 'Colección restaurada';

  @override
  String get closePremium => 'Cerrar Premium';

  @override
  String get premiumHeadline => 'Haz extraordinario\ncada recuerdo.';

  @override
  String get premiumSubtitle =>
      'Desbloquea diseños exclusivos y más libertad creativa.';

  @override
  String get benefitTemplates => 'Plantillas exclusivas';

  @override
  String get benefitTemplatesNote => 'Toda la biblioteca Premium.';

  @override
  String get benefitDesigns => 'Diseños avanzados';

  @override
  String get benefitDesignsNote => 'Marcos y texturas especiales.';

  @override
  String get benefitFreedom => 'Libertad creativa';

  @override
  String get benefitFreedomNote => 'Tamaños y tipografías a medida.';

  @override
  String get benefitExport => 'Exportación en alta';

  @override
  String get benefitExportNote => 'Imágenes más grandes y nítidas.';

  @override
  String get bestValue => 'Mejor precio';

  @override
  String get yearlyAccess => 'Acceso anual recurrente';

  @override
  String get monthlyAccess => 'Acceso mensual recurrente';

  @override
  String get weeklyAccess => 'Acceso semanal recurrente';

  @override
  String get yearlyBilling =>
      'Cobro anual recurrente con Google Play. Cancela cuando quieras.';

  @override
  String get monthlyBilling =>
      'Cobro mensual recurrente con Google Play. Cancela cuando quieras.';

  @override
  String get weeklyBilling =>
      'Cobro semanal recurrente con Google Play. Cancela cuando quieras.';

  @override
  String openingBilling(String plan) {
    return 'Abriendo el pago de Google Play ($plan)';
  }

  @override
  String get checkingPurchases => 'Comprobando las compras de Google Play...';

  @override
  String get restorePurchases => 'Restaurar compras';

  @override
  String get currentPlan => 'Plan actual';

  @override
  String get premiumWelcome => 'Te damos la bienvenida a POSTMARK Premium';

  @override
  String get premiumRestored => 'Tu Premium está activo';

  @override
  String planChanged(String plan) {
    return 'Tu plan ahora es: $plan';
  }

  @override
  String get alreadyYourPlan => 'Este ya es tu plan';

  @override
  String get haveCode => '¿Tienes un código?';

  @override
  String get reviewCode => 'Código';

  @override
  String get wrongCode =>
      'Este código no es correcto. Revísalo e inténtalo de nuevo.';

  @override
  String get reviewAccessOn => 'Premium está activado (acceso de revisión)';

  @override
  String get turnOff => 'Desactivar';

  @override
  String get reviewAccessOff => 'El acceso de revisión está desactivado';

  @override
  String get noPurchasesFound => 'No se encontraron compras';

  @override
  String get purchasePending =>
      'Tu pago está pendiente. Premium se desbloquea cuando llegue.';

  @override
  String get purchaseFailed =>
      'La compra no se completó. Puedes intentarlo de nuevo.';

  @override
  String get storeUnavailable =>
      'Google Play no está disponible ahora. Inténtalo más tarde.';

  @override
  String get terms => 'Términos';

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
  String get newAlbumTag => 'NUEVO';

  @override
  String get albumTagFallback => 'ÁLBUM';

  @override
  String sliderValue(String label, String value) {
    return '$label $value';
  }

  @override
  String get albumRecent => 'Recientes';

  @override
  String get albumCamera => 'Cámara';

  @override
  String get albumFavourites => 'Favoritos';

  @override
  String get albumDownloads => 'Descargas';

  @override
  String get photoNotOpened => 'No se puede abrir esta foto. Prueba con otra.';

  @override
  String get noRoomForPhoto =>
      'No hay espacio para esta foto. Libera espacio e inténtalo de nuevo.';

  @override
  String get continueDraft => '¿Continuar con tu borrador?';

  @override
  String get draftOrNew =>
      'Tienes un sello sin terminar. Si empiezas otro, se eliminará.';

  @override
  String get draftOrEdit =>
      'Tienes un sello sin terminar. Si editas este, se eliminará.';

  @override
  String get draftOrStartOver =>
      'Este sello tiene cambios sin guardar. Si empiezas de nuevo, se eliminarán.';

  @override
  String get startNew => 'Empezar otro';

  @override
  String get editThisOne => 'Editar este';

  @override
  String get startOver => 'Empezar de nuevo';

  @override
  String get draftNotSaved =>
      'No se pudo guardar el borrador. Libera espacio e inténtalo de nuevo.';

  @override
  String get effectVivid => 'Vivo';

  @override
  String get effectCinema => 'Cine';

  @override
  String get effectCoolMist => 'Bruma fresca';

  @override
  String get effectRose => 'Rosa';

  @override
  String get effectSepia => 'Sepia';

  @override
  String get effectDusk => 'Anochecer';

  @override
  String get saveChangesTitle => '¿Guardar los cambios?';

  @override
  String get saveChangesBody => 'Aún no están guardados como borrador.';

  @override
  String get discard => 'Descartar';

  @override
  String get madeWithPostmark => 'Hecho con POSTMARK';

  @override
  String get preparingImage => 'Preparando tu sello…';

  @override
  String get galleryRefused =>
      'Para guardar sellos, permite que POSTMARK añada fotos en los ajustes del teléfono.';

  @override
  String get noRoomForStamp =>
      'No hay espacio para este sello. Libera espacio e inténtalo de nuevo.';

  @override
  String get imageNotMade => 'No se pudo crear la imagen. Inténtalo de nuevo.';

  @override
  String get bookView => 'Vista de libro';

  @override
  String get previousPage => 'Página anterior';

  @override
  String get nextPage => 'Página siguiente';

  @override
  String openingOf(String n, String total) {
    return '$n / $total';
  }

  @override
  String openingLabel(String n, String total) {
    return 'Páginas $n de $total';
  }

  @override
  String bookPage(String n) {
    return 'Página $n';
  }

  @override
  String get titlePage => 'Portada';

  @override
  String bookImprint(String stamps, String years) {
    return '$stamps · $years';
  }

  @override
  String yearRange(String from, String to) {
    return '$from–$to';
  }

  @override
  String get styleArtistic => 'Artístico';

  @override
  String get styleMemories => 'Recuerdos';

  @override
  String get styleCute => 'Tierno';

  @override
  String get styleSpecialMoments => 'Momentos especiales';

  @override
  String get styleNature => 'Naturaleza';

  @override
  String get styleDecorative => 'Decorativo';

  @override
  String get styleModern => 'Moderno';

  @override
  String get styleWarm => 'Cálido';

  @override
  String get styleEditorial => 'Editorial';

  @override
  String get styleClean => 'Limpio';

  @override
  String get shapeRectangular => 'Rectangular';

  @override
  String get orientationVertical => 'Vertical';

  @override
  String get orientationHorizontal => 'Horizontal';

  @override
  String get layoutFramed => 'Enmarcado';

  @override
  String get layoutFullFrame => 'A marco completo';

  @override
  String get layoutDoubleFrame => 'Marco doble';

  @override
  String get borderPerforated => 'Perforado';

  @override
  String get featureBorder => 'Borde perforado';

  @override
  String get featurePostmark => 'Decoración de matasellos';

  @override
  String get featureDate => 'Fecha personalizada';

  @override
  String get featureText => 'Texto editable';

  @override
  String get featurePhoto => 'Foto reemplazable';

  @override
  String get featureSerif => 'Título con serifa';

  @override
  String get featureTravelType => 'Tipografía de viaje';

  @override
  String get featureAtelierType => 'Tipografía de taller';

  @override
  String get sortPopular => 'Populares';

  @override
  String get sortRecentlyAdded => 'Añadidos recientemente';

  @override
  String templateCollection(String category) {
    return 'Colección $category';
  }

  @override
  String get aboutSundayMemories =>
      'Mañanas cálidas de fin de semana, mesas de café al sol y un marco sereno y atemporal.';

  @override
  String get aboutSomewhereBeautiful =>
      'Para los lugares, viajes y momentos que nunca quieres olvidar.';

  @override
  String get aboutLittleBlooms =>
      'Tallos frescos y luz suave, prensados con delicadeza en la página.';

  @override
  String get aboutModernMoments =>
      'Líneas limpias y espacio abierto para las escenas cotidianas que amas.';

  @override
  String get aboutDearSummer =>
      'Días largos, pelo salado y los amigos que los hicieron dorados.';

  @override
  String get aboutGoldenHour =>
      'Luz suave del atardecer, finas líneas editoriales y proporciones de galería.';

  @override
  String get aboutPressedLinen =>
      'Verdes serenos sobre lino suave, para días lentos y sencillos.';

  @override
  String get aboutEveningToast =>
      'Mesas con velas y copas en alto, guardadas para los años venideros.';

  @override
  String get aboutWildflowerPost =>
      'Un paseo entre la hierba alta, enviado a casa con cariño.';

  @override
  String get aboutSomewhereNew =>
      'Aire alpino, caminos abiertos y marcas postales nítidas para tu próximo viaje.';

  @override
  String get aboutVintageAir =>
      'Tonos desteñidos por el sol de la época dorada del correo aéreo.';

  @override
  String get aboutCoastalPost =>
      'Escalones luminosos, agua azul y una postal desde la orilla.';

  @override
  String get aboutBotanical =>
      'Una página de flores prensadas para jardines, mercados y ramos.';

  @override
  String get aboutCleanFrame =>
      'Solo tu foto, una línea fina y mucho espacio para respirar.';

  @override
  String get aboutAtelier =>
      'Tonos de galería y papel cálido para tus fotos más impactantes.';

  @override
  String get aboutKeepsake =>
      'Para las noches de las que seguirás hablando el año que viene.';

  @override
  String get linkUnavailable => 'Aún no está disponible en esta versión.';

  @override
  String get linkNotOpened =>
      'No se pudo abrir esta página. Inténtalo de nuevo.';

  @override
  String supportAddress(String address) {
    return 'Escríbenos a $address';
  }
}
