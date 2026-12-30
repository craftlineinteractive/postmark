// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Postmark';

  @override
  String get brandName => 'POSTMARK';

  @override
  String get cancel => 'Cancelar';

  @override
  String get save => 'Salvar';

  @override
  String get close => 'Fechar';

  @override
  String get back => 'Voltar';

  @override
  String get premium => 'Premium';

  @override
  String get navHome => 'Início';

  @override
  String get navExplore => 'Explorar';

  @override
  String get navCreate => 'Criar';

  @override
  String get navCollection => 'Coleção';

  @override
  String get navSettings => 'Ajustes';

  @override
  String get createNewStamp => 'Criar novo selo';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get skip => 'Pular';

  @override
  String get continueLabel => 'Continuar';

  @override
  String get getStarted => 'Começar';

  @override
  String get tagline => 'Torne os momentos memoráveis.';

  @override
  String get preparingMemories => 'Preparando suas memórias';

  @override
  String onboardingStep(int step, int total) {
    return 'Página $step de $total';
  }

  @override
  String get onboarding1Title => 'Suas fotos,\nreinventadas em selos.';

  @override
  String get onboarding1Body =>
      'Transforme seus momentos favoritos em pequenas lembranças. Crie selos personalizados com estilos que são a sua cara.';

  @override
  String get onboarding2Title => 'Pequenos momentos.\nLindamente reunidos.';

  @override
  String get onboarding2Body =>
      'Crie seus próprios álbuns, organize seus selos favoritos e monte uma coleção de memórias para guardar.';

  @override
  String get onboarding3Title => 'Suas memórias,\nsempre suas.';

  @override
  String get onboarding3Body =>
      'Seus selos ficam no seu aparelho. Faça backup da coleção no Google Drive e restaure quando precisar.';

  @override
  String get travelCollection => 'Coleção de viagem';

  @override
  String get momentsAndPlaces => 'Momentos e lugares';

  @override
  String memoriesCount(String n) {
    return '$n memórias';
  }

  @override
  String get travels => 'Viagens';

  @override
  String get family => 'Família';

  @override
  String get moments => 'Momentos';

  @override
  String get privateAlbum => 'Álbum privado';

  @override
  String get onDevice => 'No aparelho';

  @override
  String get backup => 'Backup';

  @override
  String get restore => 'Restaurar';

  @override
  String get storedOnDevice =>
      'Guardado no seu aparelho. Backup quando você quiser.';

  @override
  String get yourMemoryStudio => 'Seu ateliê de memórias';

  @override
  String get homeTitle => 'Crie algo memorável.';

  @override
  String get homeSubtitle =>
      'Transforme fotos favoritas em selos colecionáveis.';

  @override
  String get nextMemoryAwaits => 'Sua próxima memória espera por você.';

  @override
  String get createStamp => 'Criar selo';

  @override
  String get exploreTemplates => 'Explorar modelos';

  @override
  String get findYourStyle => 'Encontre seu estilo';

  @override
  String get seeAll => 'Ver tudo';

  @override
  String get viewAll => 'Mostrar tudo';

  @override
  String get yourCollection => 'Sua coleção';

  @override
  String get memoriesWillLiveHere => 'Suas memórias vão morar aqui.';

  @override
  String get createCollection => 'Criar coleção';

  @override
  String get styleVintage => 'Vintage';

  @override
  String get styleTravel => 'Viagem';

  @override
  String get styleFloral => 'Floral';

  @override
  String get styleMinimal => 'Minimalista';

  @override
  String albumCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n álbuns',
      one: '$n álbum',
    );
    return '$_temp0';
  }

  @override
  String stampCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n selos',
      one: '$n selo',
    );
    return '$_temp0';
  }

  @override
  String unsortedStampCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n selos sem álbum',
      one: '$n selo sem álbum',
    );
    return '$_temp0';
  }

  @override
  String albumsAndStamps(String albums, String stamps) {
    return '$albums · $stamps';
  }

  @override
  String get stampLibrary => 'A biblioteca de selos';

  @override
  String get exploreTitle => 'Encontre seu estilo.';

  @override
  String get exploreSubtitle => 'Lindos designs para cada pequena memória.';

  @override
  String get searchTemplatesHint => 'Buscar estilos, temas...';

  @override
  String get searchTemplatesLabel => 'Buscar estilos e temas de selos';

  @override
  String get clearSearch => 'Limpar busca';

  @override
  String get filterAll => 'Todos';

  @override
  String get free => 'Grátis';

  @override
  String get filter => 'Filtrar';

  @override
  String get editorsPick => 'Nossa escolha';

  @override
  String get editorsPickTitle => 'Um pedacinho de cada lugar';

  @override
  String get editorsPickBody => 'Uma linda coleção inspirada em viagens.';

  @override
  String get exploreCollection => 'Explorar coleção';

  @override
  String get exploreDesigns => 'Explorar designs';

  @override
  String get noStampsFound => 'Nenhum selo encontrado.';

  @override
  String get noStampsFoundBody => 'Tente outra busca ou explore outro estilo.';

  @override
  String get freshlyAdded => 'Recém-chegados';

  @override
  String get freshlyAddedBody => 'Novos designs para sua próxima memória.';

  @override
  String get newLabel => 'Novo';

  @override
  String get filterAndSort => 'Filtrar e ordenar';

  @override
  String get format => 'Formato';

  @override
  String get style => 'Estilo';

  @override
  String get sortBy => 'Ordenar por';

  @override
  String get clearAll => 'Limpar tudo';

  @override
  String get apply => 'Aplicar';

  @override
  String get template => 'Modelo';

  @override
  String get addToFavourites => 'Adicionar aos favoritos';

  @override
  String get removeFromFavourites => 'Remover dos favoritos';

  @override
  String get savedToFavourites => 'Salvo nos favoritos';

  @override
  String get removedFromFavourites => 'Removido dos favoritos';

  @override
  String get shareTemplatePreview => 'Compartilhar prévia do modelo';

  @override
  String get designPreview => 'Prévia do design';

  @override
  String get original => 'Original';

  @override
  String get alternate => 'Alternativo';

  @override
  String get photoWillReplace => 'Sua foto vai substituir a imagem de exemplo.';

  @override
  String get specifications => 'Especificações';

  @override
  String get specOrientation => 'Orientação';

  @override
  String get specShape => 'Forma';

  @override
  String get specPhotoLayout => 'Layout da foto';

  @override
  String get specDesignStyle => 'Estilo do design';

  @override
  String get specBorder => 'Borda';

  @override
  String get whatsIncluded => 'O que está incluído';

  @override
  String get youMightAlsoLike => 'Você também pode gostar';

  @override
  String get unlockPremium => 'Desbloquear Premium';

  @override
  String get useThisTemplate => 'Usar este modelo';

  @override
  String get exploreFreeTemplates => 'Ver modelos grátis';

  @override
  String get postmarkStudio => 'Postmark Studio';

  @override
  String get unlockAllDesigns => 'Desbloqueie todos os designs';

  @override
  String get unlockAllDesignsBody =>
      'Acesso ilimitado a todos os modelos colecionáveis, bordas exclusivas e edições de viagem.';

  @override
  String get unlockAndUse => 'Desbloquear e usar este modelo';

  @override
  String get planYearly => 'Anual';

  @override
  String get planMonthly => 'Mensal';

  @override
  String get planWeekly => 'Semanal';

  @override
  String pricePerYear(String price) {
    return '$price / ano';
  }

  @override
  String pricePerMonth(String price) {
    return '$price / mês';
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
  String get newStamp => 'Novo selo';

  @override
  String get chooseYourPhoto => 'Escolha sua foto.';

  @override
  String get chooseYourPhotoBody =>
      'Escolha um momento que você adoraria transformar em selo.';

  @override
  String get yourSelectedTemplate => 'Seu modelo escolhido';

  @override
  String get change => 'Mudar';

  @override
  String get chooseFromGallery => 'Escolher da galeria';

  @override
  String get selectFromPhotos => 'Escolha entre suas fotos';

  @override
  String get takeAPhoto => 'Tirar uma foto';

  @override
  String get captureNewMoment => 'Capture um novo momento';

  @override
  String get recentPhotos => 'Fotos recentes';

  @override
  String get recent => 'Recentes';

  @override
  String get albums => 'Álbuns';

  @override
  String get photos => 'Fotos';

  @override
  String get screenshots => 'Capturas de tela';

  @override
  String get noPhotosYet => 'Nenhuma foto ainda.';

  @override
  String get noPhotosYetBody =>
      'Escolha uma foto do aparelho ou capture um novo momento.';

  @override
  String get selectedPhoto => 'Foto escolhida';

  @override
  String get removeSelectedPhoto => 'Remover a foto escolhida';

  @override
  String get photoStaysOnDevice => 'Sua foto fica no seu aparelho.';

  @override
  String get photoAlbums => 'Álbuns de fotos';

  @override
  String get chooseMorePhotos => 'Escolher mais fotos';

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
  String get closeCamera => 'Fechar câmera';

  @override
  String get flash => 'Flash';

  @override
  String get auto => 'Auto';

  @override
  String get on => 'Sim';

  @override
  String get off => 'Não';

  @override
  String get toggleGrid => 'Mostrar ou ocultar a grade';

  @override
  String get moreCameraOptions => 'Mais opções da câmera';

  @override
  String get timer => 'Timer';

  @override
  String get grid => 'Grade';

  @override
  String get aspectRatio => 'Proporção';

  @override
  String get cameraSettings => 'Ajustes da câmera';

  @override
  String get cameraAccessNeeded => 'Acesso à câmera necessário';

  @override
  String get cameraAccessNeededBody =>
      'Permita o uso da câmera para tirar uma foto para o seu selo.';

  @override
  String get tryAgain => 'Tentar de novo';

  @override
  String get useGallery => 'Usar galeria';

  @override
  String get openPhotoSelection => 'Abrir seleção de fotos';

  @override
  String get capturePhoto => 'Tirar foto';

  @override
  String get switchCamera => 'Alternar câmera frontal ou traseira';

  @override
  String get photoMode => 'Foto';

  @override
  String get portraitMode => 'Retrato';

  @override
  String get cameraFailed => 'Não foi possível tirar a foto. Tente de novo.';

  @override
  String labelValue(String label, String value) {
    return '$label: $value';
  }

  @override
  String get retake => 'Refazer';

  @override
  String get editPhoto => 'Editar foto';

  @override
  String get replace => 'Trocar';

  @override
  String get replacePhoto => 'Trocar foto';

  @override
  String get takeNewPhoto => 'Tirar nova foto';

  @override
  String get stampShape => 'Forma do selo';

  @override
  String get stampSize => 'Tamanho do selo';

  @override
  String get shapePortrait => 'Vertical';

  @override
  String get shapeLandscape => 'Horizontal';

  @override
  String get shapeSquare => 'Quadrado';

  @override
  String get shapeCircle => 'Círculo';

  @override
  String get sizeSmall => 'Pequeno';

  @override
  String get sizeMedium => 'Médio';

  @override
  String get sizeLarge => 'Grande';

  @override
  String sizeInMm(String width, String height) {
    return '$width×$height mm';
  }

  @override
  String get chooseAStyle => 'Escolha um estilo';

  @override
  String get seeAllTitle => 'Ver tudo';

  @override
  String get continueToEditor => 'Ir para o editor';

  @override
  String get reset => 'Redefinir';

  @override
  String get crop => 'Cortar';

  @override
  String get rotate => 'Girar';

  @override
  String get flip => 'Virar';

  @override
  String get brightness => 'Brilho';

  @override
  String get contrast => 'Contraste';

  @override
  String get saturation => 'Saturação';

  @override
  String timerSeconds(int n) {
    return '${n}s';
  }

  @override
  String get stampSetup => 'Formato do selo';

  @override
  String get makeItYours => 'Deixe com a sua cara';

  @override
  String get shapeYourStamp => 'Dê forma ao seu selo.';

  @override
  String get shapeYourStampBody =>
      'Escolha um formato que dê personalidade à sua memória.';

  @override
  String get livePreview => 'Prévia ao vivo';

  @override
  String get chooseYourShape => 'Escolha a forma';

  @override
  String get selectYourSize => 'Escolha o tamanho';

  @override
  String get customSize => 'Tamanho personalizado';

  @override
  String get sizeSmallHint => 'Compacto';

  @override
  String get sizeMediumHint => 'Recomendado';

  @override
  String get sizeLargeHint => 'Mais detalhes';

  @override
  String get photoFraming => 'Enquadramento da foto';

  @override
  String get adjustPhoto => 'Ajustar foto';

  @override
  String get adjustPhotoHint =>
      'Arraste ou use dois dedos para posicionar a foto';

  @override
  String get done => 'Pronto';

  @override
  String get fillFrame => 'Preencher';

  @override
  String get fillFrameHint => 'De borda a borda';

  @override
  String get fitPhoto => 'Foto inteira';

  @override
  String get fitPhotoHint => 'Imagem completa';

  @override
  String get detailShape => 'Forma';

  @override
  String get detailSize => 'Tamanho';

  @override
  String get detailRatio => 'Proporção';

  @override
  String get detailExport => 'Exportar';

  @override
  String get printAndWeb => 'Impressão e web';

  @override
  String get templateDefaultsRestored => 'Padrões do modelo restaurados';

  @override
  String get premiumCustomDimensions => 'Dimensões personalizadas Premium';

  @override
  String get customStampSize => 'Tamanho de selo personalizado';

  @override
  String get lockRatio => 'Travar proporção';

  @override
  String get width => 'Largura';

  @override
  String get height => 'Altura';

  @override
  String recommendedRange(String min, String max, String unit) {
    return 'Faixa recomendada: $min – $max $unit.';
  }

  @override
  String widthOutOfRange(String min, String max, String unit) {
    return 'A largura deve ser de $min – $max $unit.';
  }

  @override
  String heightOutOfRange(String min, String max, String unit) {
    return 'A altura deve ser de $min – $max $unit.';
  }

  @override
  String get applySize => 'Aplicar tamanho';

  @override
  String get customSizeApplied => 'Tamanho personalizado aplicado';

  @override
  String get editor => 'Editor';

  @override
  String get closeEditor => 'Fechar editor';

  @override
  String get undo => 'Desfazer última edição';

  @override
  String get redo => 'Refazer edição';

  @override
  String get lightWorkspace => 'Área de trabalho clara';

  @override
  String get darkWorkspace => 'Área de trabalho escura';

  @override
  String get moreEditorOptions => 'Mais opções do editor';

  @override
  String get zoomIn => 'Ampliar';

  @override
  String get zoomOut => 'Reduzir';

  @override
  String get fit => 'Ajustar';

  @override
  String get layers => 'Camadas';

  @override
  String get showGuides => 'Mostrar guias';

  @override
  String get hideGuides => 'Ocultar guias';

  @override
  String get resetDesign => 'Redefinir design';

  @override
  String get saveDraft => 'Salvar rascunho';

  @override
  String get saveDraftMenu => 'Salvar rascunho';

  @override
  String get draftSaved => 'Rascunho salvo no aparelho';

  @override
  String get selectPhotoLayer => 'Escolher a camada da foto';

  @override
  String get selectCaptionLayer => 'Editar o texto da legenda';

  @override
  String get editCaption => 'Editar legenda';

  @override
  String get toolPhoto => 'Foto';

  @override
  String get toolFrame => 'Moldura';

  @override
  String get toolBorder => 'Borda';

  @override
  String get toolBackground => 'Fundo';

  @override
  String get toolText => 'Texto';

  @override
  String get toolElements => 'Elementos';

  @override
  String get toolEffects => 'Efeitos';

  @override
  String get toolLayout => 'Layout';

  @override
  String get photoAdjustments => 'Ajustes da foto';

  @override
  String get restoreOriginal => 'Restaurar original';

  @override
  String get photoRestored => 'Foto restaurada';

  @override
  String get flipHorizontal => 'Virar H';

  @override
  String get flipVertical => 'Virar V';

  @override
  String get warmth => 'Calor';

  @override
  String get stampFrame => 'Moldura do selo';

  @override
  String get frameClassic => 'Clássico';

  @override
  String get frameMinimal => 'Minimalista';

  @override
  String get frameDouble => 'Dupla';

  @override
  String get frameOrnate => 'Ornamentada';

  @override
  String get perforatedBorder => 'Borda picotada';

  @override
  String get edgeStyle => 'Estilo da borda';

  @override
  String get edgeClassic => 'Picote clássico';

  @override
  String get edgeFine => 'Picote fino';

  @override
  String get edgeScalloped => 'Ondulada';

  @override
  String get edgeStraight => 'Reta';

  @override
  String get stampPaperColour => 'Cor do papel do selo';

  @override
  String get artworkOnly => 'Só a arte';

  @override
  String get paperWhite => 'Papel branco';

  @override
  String get paperIvory => 'Papel marfim quente';

  @override
  String get paperBlush => 'Papel rosa-claro';

  @override
  String get paperPeach => 'Papel pêssego';

  @override
  String get paperSage => 'Papel sálvia';

  @override
  String get paperButter => 'Papel amarelo-manteiga';

  @override
  String get typographyCaptions => 'Tipografia e legendas';

  @override
  String get cycleCaption => 'Trocar legenda';

  @override
  String get fontSerif => 'Instrument Serif';

  @override
  String get fontSans => 'Manrope';

  @override
  String get fontItalic => 'Itálico editorial';

  @override
  String get postalDetails => 'Detalhes postais e adesivos';

  @override
  String get tapToToggle => 'Toque para ativar';

  @override
  String get postmarkSeal => 'Carimbo postal';

  @override
  String get destinationBadge => 'Emblema de destino';

  @override
  String get botanicalPack => 'Pacote botânico';

  @override
  String get photoEffects => 'Efeitos de foto';

  @override
  String get photoOnly => 'Só a foto';

  @override
  String get effectNatural => 'Natural';

  @override
  String get effectWarm => 'Filme quente';

  @override
  String get effectVintage => 'Vintage suave';

  @override
  String get effectMatte => 'Fosco';

  @override
  String get effectBw => 'P&B';

  @override
  String get compositionLayout => 'Composição';

  @override
  String get preservesPhoto => 'Preserva a foto';

  @override
  String get layoutClassic => 'Selo clássico';

  @override
  String get layoutFull => 'Foto completa';

  @override
  String get layoutEditorial => 'Editorial';

  @override
  String get stampLayers => 'Camadas do selo';

  @override
  String get layerPostmark => 'Decoração de carimbo';

  @override
  String get layerTitle => 'Título e data';

  @override
  String get layerFrame => 'Moldura interna';

  @override
  String get layerPhoto => 'Foto principal';

  @override
  String get layerPaper => 'Fundo de papel';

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
  String get saveStamp => 'Salvar selo';

  @override
  String get saving => 'Salvando...';

  @override
  String get stampName => 'Nome do selo';

  @override
  String get stampNameHint => 'Dê um nome ao seu selo';

  @override
  String get clearStampName => 'Limpar o nome do selo';

  @override
  String get date => 'Data';

  @override
  String get location => 'Local';

  @override
  String get addLocation => 'Adicionar local';

  @override
  String get saveToCollection => 'Salvar em uma coleção';

  @override
  String get newCollection => 'Nova coleção';

  @override
  String get collectionName => 'Nome da coleção';

  @override
  String get collectionNameHint => 'ex.: Verão 2026';

  @override
  String get createCollectionButton => 'Criar coleção';

  @override
  String get untitledStamp => 'Selo sem título';

  @override
  String createdNamed(String name) {
    return '“$name” criada';
  }

  @override
  String savedTo(String name) {
    return 'Salvo em $name';
  }

  @override
  String get stampSavedLocally => 'Selo salvo no aparelho';

  @override
  String get stampNotSaved => 'Não foi possível salvar o selo. Tente de novo.';

  @override
  String get collectionNotCreated =>
      'Não foi possível criar a coleção. Tente de novo.';

  @override
  String get myCollections => 'Minhas coleções';

  @override
  String get createNewCollection => 'Criar nova coleção';

  @override
  String get searchCollections => 'Buscar coleções';

  @override
  String get gridView => 'Ver em grade';

  @override
  String get listView => 'Ver em lista';

  @override
  String get sortCollections => 'Ordenar coleções';

  @override
  String get sortRecent => 'Recentes';

  @override
  String get sortRecentLong => 'Atualizados recentemente';

  @override
  String get sortNewest => 'Mais novos';

  @override
  String get sortAlphabetical => 'Alfabética';

  @override
  String get sortAlphabeticalShort => 'A–Z';

  @override
  String get noAlbumsTitle => 'Dê um lar às suas memórias.';

  @override
  String get noAlbumsBody => 'Reúna seus selos favoritos em álbuns pessoais.';

  @override
  String noAlbumsMatch(String text) {
    return 'Nenhuma coleção corresponde a “$text”.';
  }

  @override
  String get unsorted => 'Sem álbum';

  @override
  String get unsortedBody => 'Esperando um álbum';

  @override
  String get organize => 'Organizar';

  @override
  String collectionOptions(String name) {
    return 'Opções da coleção $name';
  }

  @override
  String get favourited => 'Favorito';

  @override
  String get rename => 'Renomear';

  @override
  String get changeCover => 'Mudar capa';

  @override
  String get favourite => 'Favoritar';

  @override
  String get removeFavourite => 'Remover favorito';

  @override
  String get deleteAlbum => 'Excluir álbum';

  @override
  String addedToFavourites(String name) {
    return '“$name” adicionado aos favoritos';
  }

  @override
  String renamedTo(String name) {
    return 'Renomeado para “$name”';
  }

  @override
  String updatedCover(String name) {
    return 'Capa de “$name” atualizada';
  }

  @override
  String get newCollectionTitle => 'Nova coleção';

  @override
  String get renameCollection => 'Renomear coleção';

  @override
  String get saveName => 'Salvar nome';

  @override
  String get albumName => 'Nome do álbum';

  @override
  String get albumNameHint => 'ex.: Postais de verão';

  @override
  String get coverPalette => 'Cores da capa';

  @override
  String get tintBlush => 'Tom rosa-claro';

  @override
  String get tintSage => 'Tom sálvia';

  @override
  String get tintButter => 'Tom manteiga';

  @override
  String get tintPaper => 'Tom papel';

  @override
  String get untitledAlbum => 'Álbum sem título';

  @override
  String get changeCoverTitle => 'Mudar capa';

  @override
  String get giveAlbumName => 'Dê um nome ao seu álbum';

  @override
  String get coverStyle => 'Estilo da capa';

  @override
  String get useYourOwnPhoto => 'Usar sua própria foto';

  @override
  String get addDescription => 'Adicionar descrição (opcional)';

  @override
  String get descriptionHint => 'Nota opcional sobre este álbum';

  @override
  String get coverFromGallery => 'Escolher uma foto da galeria';

  @override
  String get coverCycle => 'Trocar entre capas prontas';

  @override
  String get coverPhotoUpdated => 'Foto da capa atualizada';

  @override
  String get albumNotSaved =>
      'Não foi possível salvar a mudança. Tente de novo.';

  @override
  String get coverClassic => 'Clássico';

  @override
  String get coverTravel => 'Viagem';

  @override
  String get coverMinimal => 'Minimalista';

  @override
  String get coverFloral => 'Floral';

  @override
  String get coverArtistic => 'Artístico';

  @override
  String get coverVintage => 'Vintage';

  @override
  String get justNow => 'Agora mesmo';

  @override
  String minutesAgo(int n) {
    return 'há $n min';
  }

  @override
  String hoursAgo(int n) {
    return 'há $n h';
  }

  @override
  String daysAgo(int n) {
    return 'há $n d';
  }

  @override
  String weeksAgo(int n) {
    return 'há $n sem.';
  }

  @override
  String monthsAgo(int n) {
    return 'há $n mês(es)';
  }

  @override
  String yearsAgo(int n) {
    return 'há $n ano(s)';
  }

  @override
  String albumDeleted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Álbum excluído · $n selos movidos para Sem álbum',
      one: 'Álbum excluído · $n selo movido para Sem álbum',
      zero: 'Álbum excluído',
    );
    return '$_temp0';
  }

  @override
  String get collectionMenu => 'Opções da coleção';

  @override
  String get editCollection => 'Editar coleção';

  @override
  String get renameCollectionTitle => 'Renomear coleção';

  @override
  String get deleteCollection => 'Excluir coleção';

  @override
  String get collectionCoverUpdated => 'Capa da coleção atualizada';

  @override
  String get albumDeletedKept => 'Álbum excluído · selos mantidos';

  @override
  String get stampsHeading => 'Selos';

  @override
  String get sortStamps => 'Ordenar selos';

  @override
  String get sortOldest => 'Mais antigos';

  @override
  String get sortName => 'Nome';

  @override
  String get nothingCollected => 'Nada colecionado ainda.';

  @override
  String get addStamp => 'Adicionar selo';

  @override
  String stampOptions(String name) {
    return 'Opções de $name';
  }

  @override
  String get edit => 'Editar';

  @override
  String get moveToAnother => 'Mover para outra coleção';

  @override
  String get moveToCollectionMenu => 'Mover para uma coleção';

  @override
  String get moveToCollection => 'Mover para uma coleção';

  @override
  String get duplicate => 'Duplicar';

  @override
  String get removeFromCollection => 'Remover da coleção';

  @override
  String get deleteStamp => 'Excluir selo';

  @override
  String get delete => 'Excluir';

  @override
  String get deleteAlbumTitle => 'Excluir o álbum?';

  @override
  String deleteAlbumBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Os $n selos dele não serão excluídos. Eles vão para Sem álbum.',
      one: 'O $n selo dele não será excluído. Ele vai para Sem álbum.',
      zero: 'Este álbum não tem selos.',
    );
    return '$_temp0';
  }

  @override
  String get deleteStampTitle => 'Excluir o selo?';

  @override
  String get deleteStampBody =>
      'O selo será excluído para sempre da sua biblioteca.';

  @override
  String get removeStampBody =>
      'O selo será removido para sempre da sua biblioteca.';

  @override
  String duplicated(String name) {
    return '“$name” duplicado';
  }

  @override
  String removedFromAlbum(String name) {
    return '“$name” removido do álbum · selo mantido';
  }

  @override
  String deletedNamed(String name) {
    return '“$name” excluído';
  }

  @override
  String get stampDeleted => 'Selo excluído';

  @override
  String movedTo(String name) {
    return 'Movido para $name';
  }

  @override
  String get renameStamp => 'Renomear selo';

  @override
  String get toggleFavourite => 'Adicionar ou remover dos favoritos';

  @override
  String get stampAddedToFavourites => 'Adicionado aos favoritos';

  @override
  String get moreOptionsMenu => 'Mais opções';

  @override
  String get openFullScreen => 'Abrir prévia do selo em tela cheia';

  @override
  String get closeFullScreen => 'Fechar tela cheia';

  @override
  String get zoomStamp => 'Ampliar selo';

  @override
  String get share => 'Compartilhar';

  @override
  String get shareStamp => 'Compartilhar selo';

  @override
  String get instagramStory => 'Story do Instagram';

  @override
  String get instagramPost => 'Post do Instagram';

  @override
  String get moreApps => 'Mais apps';

  @override
  String get removeLabel => 'Remover a marca POSTMARK';

  @override
  String get savedToGallery => 'Salvo na galeria';

  @override
  String get imageUnavailable => 'Arquivo de imagem indisponível';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get appearance => 'Aparência';

  @override
  String get accentColour => 'Cor de destaque';

  @override
  String get accentCoral => 'Coral quente';

  @override
  String get accentLavender => 'Lavanda';

  @override
  String get accentSage => 'Sálvia';

  @override
  String get accentButter => 'Manteiga';

  @override
  String get accentRose => 'Rosa';

  @override
  String get accentTeal => 'Azul-petróleo';

  @override
  String themeApplied(String name) {
    return 'Tema $name aplicado';
  }

  @override
  String get editorAppearance => 'Aparência do editor';

  @override
  String get editorAppearanceNote => 'Vale só para o editor de selos';

  @override
  String get lightMode => 'Claro';

  @override
  String get darkMode => 'Escuro';

  @override
  String get editorSetLight => 'Editor no modo claro';

  @override
  String get editorSetDark => 'Editor no modo escuro';

  @override
  String get storageAndBackup => 'Armazenamento e backup';

  @override
  String get backupAndRestore => 'Backup e restauração';

  @override
  String get googleDrive => 'Google Drive';

  @override
  String get localStorage => 'Armazenamento local';

  @override
  String get calculating => 'Calculando...';

  @override
  String storageUsed(String size) {
    return '$size em uso';
  }

  @override
  String get storageRefreshed => 'Armazenamento local atualizado';

  @override
  String get preferences => 'Preferências';

  @override
  String get hapticFeedback => 'Resposta tátil';

  @override
  String get hapticsOn => 'Resposta tátil ativada';

  @override
  String get hapticsOff => 'Resposta tátil desativada';

  @override
  String get exportFormat => 'Formato de exportação';

  @override
  String exportFormatSet(String format) {
    return 'Exportação padrão: $format';
  }

  @override
  String get autoSaveDrafts => 'Salvar rascunhos sozinho';

  @override
  String get autoSaveOn => 'Salvamento automático de rascunhos ativado';

  @override
  String get autoSaveOff => 'Salvamento automático de rascunhos desativado';

  @override
  String get appLanguage => 'Idioma do app';

  @override
  String languageSet(String name) {
    return 'Idioma: $name';
  }

  @override
  String get postmarkPremium => 'POSTMARK Premium';

  @override
  String get managePremium => 'Gerenciar Premium';

  @override
  String get aboutAndSupport => 'Sobre e suporte';

  @override
  String get privacyPolicy => 'Política de Privacidade';

  @override
  String get termsOfService => 'Termos de Serviço';

  @override
  String get contactSupport => 'Falar com o suporte';

  @override
  String get ratePostmark => 'Avaliar o POSTMARK';

  @override
  String get appVersionLabel => 'Versão do app';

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
  String get notConnected => 'Não conectado';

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
      'O backup no Google Drive ainda não está disponível nesta versão.';

  @override
  String get driveOffline =>
      'Sem conexão com a internet. Tente de novo quando estiver online.';

  @override
  String get driveFull => 'Seu Google Drive está cheio.';

  @override
  String get driveAccessLost =>
      'O Google Drive precisa da sua permissão. Conecte de novo.';

  @override
  String get driveUnknown =>
      'Algo deu errado com o Google Drive. Tente mais tarde.';

  @override
  String get appDataBackup => 'Backup dos dados';

  @override
  String get lastBackup => 'Último backup';

  @override
  String get never => 'Nunca';

  @override
  String get backupSize => 'Tamanho';

  @override
  String get backupStatus => 'Status';

  @override
  String get notBackedUp => 'Sem backup';

  @override
  String get backupSuccess => 'Concluído';

  @override
  String get backUpNow => 'Fazer backup agora';

  @override
  String get backingUp => 'Fazendo backup...';

  @override
  String backingUpPercent(String percent) {
    return 'Fazendo backup... $percent';
  }

  @override
  String get backupFailed => 'Falhou';

  @override
  String get backupSaved => 'Backup salvo no Google Drive';

  @override
  String backupSavedWithout(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Backup salvo sem $n selos cujas fotos estão faltando',
      one: 'Backup salvo sem $n selo cuja foto está faltando',
    );
    return '$_temp0';
  }

  @override
  String get connectDriveFirst =>
      'Conecte primeiro o Google Drive para fazer backup';

  @override
  String get automaticBackup => 'Backup automático';

  @override
  String get automaticBackupOn => 'Backup automático ativado';

  @override
  String get automaticBackupOff => 'Backup automático desativado';

  @override
  String get frequency => 'Frequência';

  @override
  String get daily => 'Diário';

  @override
  String get weekly => 'Semanal';

  @override
  String frequencySet(String name) {
    return 'Frequência do backup: $name';
  }

  @override
  String get previousBackups => 'Backups anteriores';

  @override
  String backupCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n backups',
      one: '$n backup',
    );
    return '$_temp0';
  }

  @override
  String get noBackupsYet => 'Nenhum backup ainda.';

  @override
  String get backupActions => 'Ações do backup';

  @override
  String get backupOptions => 'Opções do backup';

  @override
  String get backupDeleted => 'Backup excluído';

  @override
  String get restoreBackup => 'Restaurar backup';

  @override
  String get restoreBackupBody =>
      'Restaurar este backup? Sua coleção atual será substituída.';

  @override
  String get restoringBackup => 'Restaurando selos e coleções...';

  @override
  String get phoneFull => 'Não há espaço livre suficiente neste telefone.';

  @override
  String get backupTooNew => 'Atualize o POSTMARK para restaurar este backup';

  @override
  String get backupDamaged =>
      'Este backup está danificado e não pode ser restaurado. Sua coleção não mudou.';

  @override
  String get backupBusy => 'Espere o backup terminar.';

  @override
  String get backupRestored => 'Coleção restaurada';

  @override
  String get closePremium => 'Fechar Premium';

  @override
  String get premiumHeadline => 'Torne cada memória\nextraordinária.';

  @override
  String get premiumSubtitle =>
      'Desbloqueie designs exclusivos e mais liberdade criativa.';

  @override
  String get benefitTemplates => 'Modelos exclusivos';

  @override
  String get benefitTemplatesNote => 'Toda a biblioteca Premium.';

  @override
  String get benefitDesigns => 'Designs avançados';

  @override
  String get benefitDesignsNote => 'Molduras e texturas especiais.';

  @override
  String get benefitFreedom => 'Liberdade criativa';

  @override
  String get benefitFreedomNote => 'Tamanhos e layouts sob medida.';

  @override
  String get benefitExport => 'Exportação em alta';

  @override
  String get benefitExportNote => 'Imagens maiores e mais nítidas.';

  @override
  String get bestValue => 'Melhor oferta';

  @override
  String get yearlyAccess => 'Acesso anual recorrente';

  @override
  String get monthlyAccess => 'Acesso mensal recorrente';

  @override
  String get weeklyAccess => 'Acesso semanal recorrente';

  @override
  String get yearlyBilling =>
      'Cobrança anual recorrente pelo Google Play. Cancele quando quiser.';

  @override
  String get monthlyBilling =>
      'Cobrança mensal recorrente pelo Google Play. Cancele quando quiser.';

  @override
  String get weeklyBilling =>
      'Cobrança semanal recorrente pelo Google Play. Cancele quando quiser.';

  @override
  String openingBilling(String plan) {
    return 'Abrindo o pagamento do Google Play ($plan)';
  }

  @override
  String get checkingPurchases => 'Verificando compras do Google Play...';

  @override
  String get restorePurchases => 'Restaurar compras';

  @override
  String get currentPlan => 'Plano atual';

  @override
  String get premiumWelcome => 'Boas-vindas ao POSTMARK Premium';

  @override
  String get premiumRestored => 'Seu Premium está ativo';

  @override
  String planChanged(String plan) {
    return 'Seu plano agora é: $plan';
  }

  @override
  String get alreadyYourPlan => 'Este já é o seu plano';

  @override
  String get haveCode => 'Tem um código?';

  @override
  String get reviewCode => 'Código';

  @override
  String get wrongCode =>
      'Este código não está certo. Confira e tente de novo.';

  @override
  String get reviewAccessOn => 'O Premium está ativado (acesso de análise)';

  @override
  String get turnOff => 'Desativar';

  @override
  String get reviewAccessOff => 'O acesso de análise está desativado';

  @override
  String get noPurchasesFound => 'Nenhuma compra encontrada';

  @override
  String get purchasePending =>
      'Seu pagamento está pendente. O Premium é liberado quando ele chegar.';

  @override
  String get purchaseFailed =>
      'A compra não foi concluída. Você pode tentar de novo.';

  @override
  String get storeUnavailable =>
      'O Google Play não está disponível agora. Tente mais tarde.';

  @override
  String get terms => 'Termos';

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
    return '$name (cópia)';
  }

  @override
  String get newAlbumTag => 'NOVO';

  @override
  String get albumTagFallback => 'ÁLBUM';

  @override
  String sliderValue(String label, String value) {
    return '$label $value';
  }

  @override
  String get albumRecent => 'Recentes';

  @override
  String get albumCamera => 'Câmera';

  @override
  String get albumFavourites => 'Favoritos';

  @override
  String get albumDownloads => 'Downloads';

  @override
  String get photoNotOpened => 'Não foi possível abrir esta foto. Tente outra.';

  @override
  String get noRoomForPhoto =>
      'Não há espaço para esta foto. Libere espaço e tente de novo.';

  @override
  String get continueDraft => 'Continuar seu rascunho?';

  @override
  String get draftOrNew =>
      'Você tem um selo inacabado. Começar um novo vai excluí-lo.';

  @override
  String get draftOrEdit =>
      'Você tem um selo inacabado. Editar este vai excluí-lo.';

  @override
  String get draftOrStartOver =>
      'Este selo tem mudanças não salvas. Recomeçar vai excluí-las.';

  @override
  String get startNew => 'Começar novo';

  @override
  String get editThisOne => 'Editar este';

  @override
  String get startOver => 'Recomeçar';

  @override
  String get draftNotSaved =>
      'Não foi possível salvar o rascunho. Libere espaço e tente de novo.';

  @override
  String get effectVivid => 'Vívido';

  @override
  String get effectCinema => 'Cinema';

  @override
  String get effectCoolMist => 'Névoa fria';

  @override
  String get effectRose => 'Rosa';

  @override
  String get effectSepia => 'Sépia';

  @override
  String get effectDusk => 'Anoitecer';

  @override
  String get saveChangesTitle => 'Salvar suas mudanças?';

  @override
  String get saveChangesBody => 'Elas ainda não estão em um rascunho.';

  @override
  String get discard => 'Descartar';

  @override
  String get madeWithPostmark => 'Feito com POSTMARK';

  @override
  String get preparingImage => 'Preparando seu selo…';

  @override
  String get galleryRefused =>
      'Para salvar selos, permita que o POSTMARK adicione fotos nos ajustes do telefone.';

  @override
  String get noRoomForStamp =>
      'Não há espaço para este selo. Libere espaço e tente de novo.';

  @override
  String get imageNotMade => 'Não foi possível criar a imagem. Tente de novo.';

  @override
  String get bookView => 'Ver como livro';

  @override
  String get previousPage => 'Página anterior';

  @override
  String get nextPage => 'Próxima página';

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
  String get titlePage => 'Folha de rosto';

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
  String get styleMemories => 'Memórias';

  @override
  String get styleCute => 'Fofo';

  @override
  String get styleSpecialMoments => 'Momentos especiais';

  @override
  String get styleNature => 'Natureza';

  @override
  String get styleDecorative => 'Decorativo';

  @override
  String get styleModern => 'Moderno';

  @override
  String get styleWarm => 'Quente';

  @override
  String get styleEditorial => 'Editorial';

  @override
  String get styleClean => 'Limpo';

  @override
  String get shapeRectangular => 'Retangular';

  @override
  String get orientationVertical => 'Vertical';

  @override
  String get orientationHorizontal => 'Horizontal';

  @override
  String get layoutFramed => 'Emoldurado';

  @override
  String get layoutFullFrame => 'Quadro inteiro';

  @override
  String get layoutDoubleFrame => 'Moldura dupla';

  @override
  String get borderPerforated => 'Picotada';

  @override
  String get featureBorder => 'Borda picotada';

  @override
  String get featurePostmark => 'Decoração de carimbo';

  @override
  String get featureDate => 'Data personalizada';

  @override
  String get featureText => 'Texto editável';

  @override
  String get featurePhoto => 'Foto substituível';

  @override
  String get featureSerif => 'Legenda com serifa';

  @override
  String get featureTravelType => 'Tipografia de viagem';

  @override
  String get featureAtelierType => 'Tipografia de ateliê';

  @override
  String get sortPopular => 'Populares';

  @override
  String get sortRecentlyAdded => 'Adicionados recentemente';

  @override
  String templateCollection(String category) {
    return 'Coleção $category';
  }

  @override
  String get aboutSundayMemories =>
      'Manhãs quentes de fim de semana, mesas de café ao sol e uma moldura serena e atemporal.';

  @override
  String get aboutSomewhereBeautiful =>
      'Para os lugares, viagens e momentos que você nunca quer esquecer.';

  @override
  String get aboutLittleBlooms =>
      'Hastes frescas e luz suave, prensadas com delicadeza na página.';

  @override
  String get aboutModernMoments =>
      'Linhas limpas e espaço aberto para as cenas do dia a dia que você ama.';

  @override
  String get aboutDearSummer =>
      'Dias longos, cabelo salgado e os amigos que os tornaram dourados.';

  @override
  String get aboutGoldenHour =>
      'Luz suave do entardecer, linhas editoriais finas e proporções de galeria.';

  @override
  String get aboutPressedLinen =>
      'Verdes serenos sobre linho macio, para dias lentos e simples.';

  @override
  String get aboutEveningToast =>
      'Mesas à luz de velas e taças erguidas, guardadas para os anos que virão.';

  @override
  String get aboutWildflowerPost =>
      'Um passeio pela grama alta, enviado para casa com carinho.';

  @override
  String get aboutSomewhereNew =>
      'Ar puro dos Alpes, estradas abertas e carimbos nítidos para sua próxima viagem.';

  @override
  String get aboutVintageAir =>
      'Tons desbotados pelo sol dos tempos dourados do correio aéreo.';

  @override
  String get aboutCoastalPost =>
      'Degraus claros, água azul e um postal da praia.';

  @override
  String get aboutBotanical =>
      'Uma página de flores prensadas para jardins, feiras e buquês.';

  @override
  String get aboutCleanFrame =>
      'Só sua foto, uma linha fina e muito espaço para respirar.';

  @override
  String get aboutAtelier =>
      'Tons de galeria e papel quente para suas fotos mais marcantes.';

  @override
  String get aboutKeepsake =>
      'Para as noites de que você ainda vai falar no ano que vem.';

  @override
  String get linkUnavailable => 'Ainda não disponível nesta versão.';

  @override
  String get linkNotOpened =>
      'Não foi possível abrir esta página. Tente de novo.';

  @override
  String supportAddress(String address) {
    return 'Escreva para $address';
  }
}
