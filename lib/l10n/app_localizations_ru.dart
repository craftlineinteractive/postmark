// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Postmark';

  @override
  String get brandName => 'POSTMARK';

  @override
  String get cancel => 'Отмена';

  @override
  String get save => 'Сохранить';

  @override
  String get close => 'Закрыть';

  @override
  String get back => 'Назад';

  @override
  String get premium => 'Премиум';

  @override
  String get navHome => 'Главная';

  @override
  String get navExplore => 'Обзор';

  @override
  String get navCreate => 'Создать';

  @override
  String get navCollection => 'Коллекция';

  @override
  String get navSettings => 'Опции';

  @override
  String get createNewStamp => 'Создать новую марку';

  @override
  String percentValue(int value) {
    return '$value %';
  }

  @override
  String get skip => 'Пропустить';

  @override
  String get continueLabel => 'Продолжить';

  @override
  String get getStarted => 'Начать';

  @override
  String get tagline => 'Пусть моменты запомнятся.';

  @override
  String get preparingMemories => 'Готовим ваши воспоминания';

  @override
  String onboardingStep(int step, int total) {
    return 'Страница $step из $total';
  }

  @override
  String get onboarding1Title => 'Ваши фото —\nтеперь марки.';

  @override
  String get onboarding1Body =>
      'Превратите любимые моменты в красивые маленькие сувениры. Создавайте марки в стиле, который подходит именно вам.';

  @override
  String get onboarding2Title => 'Маленькие моменты.\nКрасивая коллекция.';

  @override
  String get onboarding2Body =>
      'Создавайте альбомы, раскладывайте любимые марки и собирайте коллекцию дорогих воспоминаний.';

  @override
  String get onboarding3Title => 'Ваши воспоминания\nвсегда ваши.';

  @override
  String get onboarding3Body =>
      'Марки остаются на вашем устройстве. Сохраните копию на Google Диске и восстановите её, когда понадобится.';

  @override
  String get travelCollection => 'Коллекция путешествий';

  @override
  String get momentsAndPlaces => 'Моменты и места';

  @override
  String memoriesCount(String n) {
    return 'Воспоминаний: $n';
  }

  @override
  String get travels => 'Поездки';

  @override
  String get family => 'Семья';

  @override
  String get moments => 'Моменты';

  @override
  String get privateAlbum => 'Личный альбом';

  @override
  String get onDevice => 'На устройстве';

  @override
  String get backup => 'Копия';

  @override
  String get restore => 'Восстановить';

  @override
  String get storedOnDevice =>
      'Хранится на устройстве. Копия — когда решите вы.';

  @override
  String get yourMemoryStudio => 'Ваша студия воспоминаний';

  @override
  String get homeTitle => 'Создайте нечто памятное.';

  @override
  String get homeSubtitle => 'Превращайте любимые фото в коллекционные марки.';

  @override
  String get nextMemoryAwaits => 'Следующее воспоминание ждёт.';

  @override
  String get createStamp => 'Создать марку';

  @override
  String get exploreTemplates => 'Смотреть шаблоны';

  @override
  String get findYourStyle => 'Найдите свой стиль';

  @override
  String get seeAll => 'Все';

  @override
  String get viewAll => 'Показать все';

  @override
  String get yourCollection => 'Ваша коллекция';

  @override
  String get memoriesWillLiveHere => 'Здесь будут жить ваши воспоминания.';

  @override
  String get createCollection => 'Создать коллекцию';

  @override
  String get styleVintage => 'Винтаж';

  @override
  String get styleTravel => 'Поездки';

  @override
  String get styleFloral => 'Цветы';

  @override
  String get styleMinimal => 'Минимализм';

  @override
  String albumCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n альбома',
      many: '$n альбомов',
      few: '$n альбома',
      one: '$n альбом',
    );
    return '$_temp0';
  }

  @override
  String stampCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n марки',
      many: '$n марок',
      few: '$n марки',
      one: '$n марка',
    );
    return '$_temp0';
  }

  @override
  String unsortedStampCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n марки без альбома',
      many: '$n марок без альбома',
      few: '$n марки без альбома',
      one: '$n марка без альбома',
    );
    return '$_temp0';
  }

  @override
  String albumsAndStamps(String albums, String stamps) {
    return '$albums · $stamps';
  }

  @override
  String get stampLibrary => 'Библиотека марок';

  @override
  String get exploreTitle => 'Найдите свой стиль.';

  @override
  String get exploreSubtitle =>
      'Красивый дизайн для каждого маленького воспоминания.';

  @override
  String get searchTemplatesHint => 'Поиск стилей и тем...';

  @override
  String get searchTemplatesLabel => 'Поиск стилей и тем марок';

  @override
  String get clearSearch => 'Очистить поиск';

  @override
  String get filterAll => 'Все';

  @override
  String get free => 'Бесплатно';

  @override
  String get filter => 'Фильтр';

  @override
  String get editorsPick => 'Выбор редакции';

  @override
  String get editorsPickTitle => 'По кусочку отовсюду';

  @override
  String get editorsPickBody => 'Красивая коллекция о путешествиях.';

  @override
  String get exploreCollection => 'Смотреть коллекцию';

  @override
  String get exploreDesigns => 'Смотреть дизайны';

  @override
  String get noStampsFound => 'Марки не найдены.';

  @override
  String get noStampsFoundBody =>
      'Измените запрос или посмотрите другой стиль.';

  @override
  String get freshlyAdded => 'Недавно добавлено';

  @override
  String get freshlyAddedBody => 'Новые дизайны для следующего воспоминания.';

  @override
  String get newLabel => 'Новое';

  @override
  String get filterAndSort => 'Фильтр и сортировка';

  @override
  String get format => 'Формат';

  @override
  String get style => 'Стиль';

  @override
  String get sortBy => 'Сортировка';

  @override
  String get clearAll => 'Сбросить';

  @override
  String get apply => 'Применить';

  @override
  String get template => 'Шаблон';

  @override
  String get addToFavourites => 'Добавить в избранное';

  @override
  String get removeFromFavourites => 'Убрать из избранного';

  @override
  String get savedToFavourites => 'Сохранено в избранном';

  @override
  String get removedFromFavourites => 'Убрано из избранного';

  @override
  String get shareTemplatePreview => 'Поделиться видом шаблона';

  @override
  String get designPreview => 'Просмотр дизайна';

  @override
  String get original => 'Оригинал';

  @override
  String get alternate => 'Вариант';

  @override
  String get photoWillReplace => 'Ваше фото заменит пример.';

  @override
  String get specifications => 'Характеристики';

  @override
  String get specOrientation => 'Ориентация';

  @override
  String get specShape => 'Форма';

  @override
  String get specPhotoLayout => 'Макет фото';

  @override
  String get specDesignStyle => 'Стиль дизайна';

  @override
  String get specBorder => 'Край';

  @override
  String get whatsIncluded => 'Что входит';

  @override
  String get youMightAlsoLike => 'Вам может понравиться';

  @override
  String get unlockPremium => 'Открыть Премиум';

  @override
  String get useThisTemplate => 'Выбрать этот шаблон';

  @override
  String get exploreFreeTemplates => 'Бесплатные шаблоны';

  @override
  String get postmarkStudio => 'Postmark Studio';

  @override
  String get unlockAllDesigns => 'Откройте все дизайны';

  @override
  String get unlockAllDesignsBody =>
      'Полный доступ ко всем шаблонам, особым краям и сериям о путешествиях.';

  @override
  String get unlockAndUse => 'Открыть и выбрать шаблон';

  @override
  String get planYearly => 'Год';

  @override
  String get planMonthly => 'Месяц';

  @override
  String get planWeekly => 'Неделя';

  @override
  String pricePerYear(String price) {
    return '$price / год';
  }

  @override
  String pricePerMonth(String price) {
    return '$price / мес.';
  }

  @override
  String pricePerWeek(String price) {
    return '$price / нед.';
  }

  @override
  String designCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n дизайна',
      many: '$n дизайнов',
      few: '$n дизайна',
      one: '$n дизайн',
    );
    return '$_temp0';
  }

  @override
  String get newStamp => 'Новая марка';

  @override
  String get chooseYourPhoto => 'Выберите фото.';

  @override
  String get chooseYourPhotoBody =>
      'Выберите момент, который хотите превратить в марку.';

  @override
  String get yourSelectedTemplate => 'Выбранный шаблон';

  @override
  String get change => 'Изменить';

  @override
  String get chooseFromGallery => 'Выбрать из галереи';

  @override
  String get selectFromPhotos => 'Выберите из своих фото';

  @override
  String get takeAPhoto => 'Сделать фото';

  @override
  String get captureNewMoment => 'Снимите новый момент';

  @override
  String get recentPhotos => 'Недавние фото';

  @override
  String get recent => 'Недавние';

  @override
  String get albums => 'Альбомы';

  @override
  String get photos => 'Фото';

  @override
  String get screenshots => 'Скриншоты';

  @override
  String get noPhotosYet => 'Фото пока нет.';

  @override
  String get noPhotosYetBody =>
      'Выберите фото на устройстве или снимите новый момент.';

  @override
  String get selectedPhoto => 'Выбранное фото';

  @override
  String get removeSelectedPhoto => 'Убрать выбранное фото';

  @override
  String get photoStaysOnDevice => 'Ваше фото остаётся на устройстве.';

  @override
  String get photoAlbums => 'Фотоальбомы';

  @override
  String get chooseMorePhotos => 'Выбрать ещё фото';

  @override
  String photoSize(String width, String height, String format) {
    return '$width × $height · $format';
  }

  @override
  String photoCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n фото',
      many: '$n фото',
      few: '$n фото',
      one: '$n фото',
    );
    return '$_temp0';
  }

  @override
  String photoTile(int n) {
    return 'Фото $n';
  }

  @override
  String get closeCamera => 'Закрыть камеру';

  @override
  String get flash => 'Вспышка';

  @override
  String get auto => 'Авто';

  @override
  String get on => 'Вкл.';

  @override
  String get off => 'Выкл.';

  @override
  String get toggleGrid => 'Показать или скрыть сетку';

  @override
  String get moreCameraOptions => 'Другие настройки камеры';

  @override
  String get timer => 'Таймер';

  @override
  String get grid => 'Сетка';

  @override
  String get aspectRatio => 'Формат кадра';

  @override
  String get cameraSettings => 'Настройки камеры';

  @override
  String get cameraAccessNeeded => 'Нужен доступ к камере';

  @override
  String get cameraAccessNeededBody =>
      'Разрешите доступ к камере, чтобы снять фото для марки.';

  @override
  String get tryAgain => 'Повторить';

  @override
  String get useGallery => 'Из галереи';

  @override
  String get openPhotoSelection => 'Открыть выбор фото';

  @override
  String get capturePhoto => 'Снять фото';

  @override
  String get switchCamera => 'Переключить переднюю или заднюю камеру';

  @override
  String get photoMode => 'Фото';

  @override
  String get portraitMode => 'Портрет';

  @override
  String get cameraFailed => 'Не удалось сделать фото. Попробуйте ещё раз.';

  @override
  String labelValue(String label, String value) {
    return '$label: $value';
  }

  @override
  String get retake => 'Переснять';

  @override
  String get editPhoto => 'Изменить фото';

  @override
  String get replace => 'Заменить';

  @override
  String get replacePhoto => 'Заменить фото';

  @override
  String get takeNewPhoto => 'Сделать новое фото';

  @override
  String get stampShape => 'Форма марки';

  @override
  String get stampSize => 'Размер марки';

  @override
  String get shapePortrait => 'Вертикальная';

  @override
  String get shapeLandscape => 'Горизонтальная';

  @override
  String get shapeSquare => 'Квадрат';

  @override
  String get shapeCircle => 'Круг';

  @override
  String get sizeSmall => 'Малый';

  @override
  String get sizeMedium => 'Средний';

  @override
  String get sizeLarge => 'Большой';

  @override
  String sizeInMm(String width, String height) {
    return '$width×$height мм';
  }

  @override
  String get chooseAStyle => 'Выберите стиль';

  @override
  String get seeAllTitle => 'Все';

  @override
  String get continueToEditor => 'Перейти в редактор';

  @override
  String get reset => 'Сбросить';

  @override
  String get crop => 'Обрезать';

  @override
  String get rotate => 'Повернуть';

  @override
  String get flip => 'Отразить';

  @override
  String get brightness => 'Яркость';

  @override
  String get contrast => 'Контраст';

  @override
  String get saturation => 'Насыщенность';

  @override
  String timerSeconds(int n) {
    return '$n с';
  }

  @override
  String get stampSetup => 'Формат марки';

  @override
  String get makeItYours => 'Сделайте её своей';

  @override
  String get shapeYourStamp => 'Придайте марке форму.';

  @override
  String get shapeYourStampBody =>
      'Выберите формат, который придаст воспоминанию характер.';

  @override
  String get livePreview => 'Живой просмотр';

  @override
  String get chooseYourShape => 'Выберите форму';

  @override
  String get selectYourSize => 'Выберите размер';

  @override
  String get customSize => 'Свой размер';

  @override
  String get sizeSmallHint => 'Компактный';

  @override
  String get sizeMediumHint => 'Советуем';

  @override
  String get sizeLargeHint => 'Больше деталей';

  @override
  String get photoFraming => 'Кадрирование фото';

  @override
  String get adjustPhoto => 'Настроить фото';

  @override
  String get adjustPhotoHint => 'Двигайте и масштабируйте фото пальцами';

  @override
  String get done => 'Готово';

  @override
  String get fillFrame => 'Заполнить';

  @override
  String get fillFrameHint => 'От края до края';

  @override
  String get fitPhoto => 'Вместить фото';

  @override
  String get fitPhotoHint => 'Всё изображение';

  @override
  String get detailShape => 'Форма';

  @override
  String get detailSize => 'Размер';

  @override
  String get detailRatio => 'Пропорции';

  @override
  String get detailExport => 'Экспорт';

  @override
  String get printAndWeb => 'Печать и веб';

  @override
  String get templateDefaultsRestored => 'Настройки шаблона восстановлены';

  @override
  String get premiumCustomDimensions => 'Свои размеры с Премиум';

  @override
  String get customStampSize => 'Свой размер марки';

  @override
  String get lockRatio => 'Сохранять пропорции';

  @override
  String get width => 'Ширина';

  @override
  String get height => 'Высота';

  @override
  String recommendedRange(String min, String max, String unit) {
    return 'Рекомендуется: $min – $max $unit.';
  }

  @override
  String widthOutOfRange(String min, String max, String unit) {
    return 'Ширина должна быть $min – $max $unit.';
  }

  @override
  String heightOutOfRange(String min, String max, String unit) {
    return 'Высота должна быть $min – $max $unit.';
  }

  @override
  String get applySize => 'Применить размер';

  @override
  String get customSizeApplied => 'Свой размер применён';

  @override
  String get editor => 'Редактор';

  @override
  String get closeEditor => 'Закрыть редактор';

  @override
  String get undo => 'Отменить последнее действие';

  @override
  String get redo => 'Повторить действие';

  @override
  String get lightWorkspace => 'Светлая рабочая область';

  @override
  String get darkWorkspace => 'Тёмная рабочая область';

  @override
  String get moreEditorOptions => 'Другие настройки редактора';

  @override
  String get zoomIn => 'Приблизить';

  @override
  String get zoomOut => 'Отдалить';

  @override
  String get fit => 'Вместить';

  @override
  String get layers => 'Слои';

  @override
  String get showGuides => 'Показать направляющие';

  @override
  String get hideGuides => 'Скрыть направляющие';

  @override
  String get resetDesign => 'Сбросить дизайн';

  @override
  String get saveDraft => 'Сохранить черновик';

  @override
  String get saveDraftMenu => 'Сохранить черновик';

  @override
  String get draftSaved => 'Черновик сохранён на устройстве';

  @override
  String get selectPhotoLayer => 'Выбрать слой фото';

  @override
  String get selectCaptionLayer => 'Изменить текст подписи';

  @override
  String get editCaption => 'Изменить подпись';

  @override
  String get toolPhoto => 'Фото';

  @override
  String get toolFrame => 'Рамка';

  @override
  String get toolBorder => 'Край';

  @override
  String get toolBackground => 'Фон';

  @override
  String get toolText => 'Текст';

  @override
  String get toolElements => 'Элементы';

  @override
  String get toolEffects => 'Эффекты';

  @override
  String get toolLayout => 'Макет';

  @override
  String get photoAdjustments => 'Настройка фото';

  @override
  String get restoreOriginal => 'Вернуть оригинал';

  @override
  String get photoRestored => 'Фото восстановлено';

  @override
  String get flipHorizontal => 'Отразить ↔';

  @override
  String get flipVertical => 'Отразить ↕';

  @override
  String get warmth => 'Теплота';

  @override
  String get stampFrame => 'Рамка марки';

  @override
  String get frameClassic => 'Классика';

  @override
  String get frameMinimal => 'Минимализм';

  @override
  String get frameDouble => 'Двойная';

  @override
  String get frameOrnate => 'Узорная';

  @override
  String get perforatedBorder => 'Зубчатый край';

  @override
  String get edgeStyle => 'Стиль края';

  @override
  String get edgeClassic => 'Классические зубцы';

  @override
  String get edgeFine => 'Мелкие зубцы';

  @override
  String get edgeScalloped => 'Волнистый';

  @override
  String get edgeStraight => 'Ровный';

  @override
  String get stampPaperColour => 'Цвет бумаги марки';

  @override
  String get artworkOnly => 'Только рисунок';

  @override
  String get paperWhite => 'Белая бумага';

  @override
  String get paperIvory => 'Тёплая бумага цвета слоновой кости';

  @override
  String get paperBlush => 'Бледно-розовая бумага';

  @override
  String get paperPeach => 'Персиковая бумага';

  @override
  String get paperSage => 'Бумага цвета шалфея';

  @override
  String get paperButter => 'Кремово-жёлтая бумага';

  @override
  String get typographyCaptions => 'Шрифты и подписи';

  @override
  String get cycleCaption => 'Сменить подпись';

  @override
  String get fontSerif => 'Instrument Serif';

  @override
  String get fontSans => 'Manrope';

  @override
  String get fontItalic => 'Журнальный курсив';

  @override
  String get postalDetails => 'Почтовые детали и наклейки';

  @override
  String get tapToToggle => 'Нажмите для выбора';

  @override
  String get postmarkSeal => 'Почтовый штемпель';

  @override
  String get destinationBadge => 'Значок места';

  @override
  String get botanicalPack => 'Ботанический набор';

  @override
  String get photoEffects => 'Эффекты фото';

  @override
  String get photoOnly => 'Только фото';

  @override
  String get effectNatural => 'Естественный';

  @override
  String get effectWarm => 'Тёплая плёнка';

  @override
  String get effectVintage => 'Мягкий винтаж';

  @override
  String get effectMatte => 'Матовый';

  @override
  String get effectBw => 'Ч/Б';

  @override
  String get compositionLayout => 'Композиция';

  @override
  String get preservesPhoto => 'Фото сохраняется';

  @override
  String get layoutClassic => 'Классическая марка';

  @override
  String get layoutFull => 'Фото целиком';

  @override
  String get layoutEditorial => 'Журнальный';

  @override
  String get stampLayers => 'Слои марки';

  @override
  String get layerPostmark => 'Почтовый штемпель (декор)';

  @override
  String get layerTitle => 'Название и дата';

  @override
  String get layerFrame => 'Внутренняя рамка';

  @override
  String get layerPhoto => 'Основное фото';

  @override
  String get layerPaper => 'Бумажный фон';

  @override
  String showLayer(String name) {
    return 'Показать: $name';
  }

  @override
  String hideLayer(String name) {
    return 'Скрыть: $name';
  }

  @override
  String styleCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n стиля',
      many: '$n стилей',
      few: '$n стиля',
      one: '$n стиль',
    );
    return '$_temp0';
  }

  @override
  String get saveStamp => 'Сохранить марку';

  @override
  String get saving => 'Сохранение...';

  @override
  String get stampName => 'Название марки';

  @override
  String get stampNameHint => 'Дайте марке название';

  @override
  String get clearStampName => 'Очистить название марки';

  @override
  String get date => 'Дата';

  @override
  String get location => 'Место';

  @override
  String get addLocation => 'Добавить место';

  @override
  String get saveToCollection => 'Сохранить в коллекцию';

  @override
  String get newCollection => 'Новая коллекция';

  @override
  String get collectionName => 'Название коллекции';

  @override
  String get collectionNameHint => 'напр., Лето 2026';

  @override
  String get createCollectionButton => 'Создать коллекцию';

  @override
  String get untitledStamp => 'Марка без названия';

  @override
  String createdNamed(String name) {
    return 'Создано: «$name»';
  }

  @override
  String savedTo(String name) {
    return 'Сохранено в «$name»';
  }

  @override
  String get stampSavedLocally => 'Марка сохранена на устройстве';

  @override
  String get stampNotSaved => 'Не удалось сохранить марку. Попробуйте ещё раз.';

  @override
  String get collectionNotCreated =>
      'Не удалось создать коллекцию. Попробуйте ещё раз.';

  @override
  String get myCollections => 'Мои коллекции';

  @override
  String get createNewCollection => 'Создать новую коллекцию';

  @override
  String get searchCollections => 'Поиск по коллекциям';

  @override
  String get gridView => 'Вид сеткой';

  @override
  String get listView => 'Вид списком';

  @override
  String get sortCollections => 'Сортировка коллекций';

  @override
  String get sortRecent => 'Недавние';

  @override
  String get sortRecentLong => 'Недавно изменённые';

  @override
  String get sortNewest => 'Сначала новые';

  @override
  String get sortAlphabetical => 'По алфавиту';

  @override
  String get sortAlphabeticalShort => 'А–Я';

  @override
  String get noAlbumsTitle => 'Подарите воспоминаниям дом.';

  @override
  String get noAlbumsBody => 'Собирайте любимые марки в личные альбомы.';

  @override
  String noAlbumsMatch(String text) {
    return 'Нет коллекций по запросу «$text».';
  }

  @override
  String get unsorted => 'Без альбома';

  @override
  String get unsortedBody => 'Ждёт альбома';

  @override
  String get organize => 'Разложить';

  @override
  String collectionOptions(String name) {
    return 'Действия с коллекцией $name';
  }

  @override
  String get favourited => 'В избранном';

  @override
  String get rename => 'Переименовать';

  @override
  String get changeCover => 'Сменить обложку';

  @override
  String get favourite => 'В избранное';

  @override
  String get removeFavourite => 'Из избранного';

  @override
  String get deleteAlbum => 'Удалить альбом';

  @override
  String addedToFavourites(String name) {
    return '«$name» — в избранном';
  }

  @override
  String renamedTo(String name) {
    return 'Новое название: «$name»';
  }

  @override
  String updatedCover(String name) {
    return 'Обложка «$name» обновлена';
  }

  @override
  String get newCollectionTitle => 'Новая коллекция';

  @override
  String get renameCollection => 'Переименовать коллекцию';

  @override
  String get saveName => 'Сохранить название';

  @override
  String get albumName => 'Название альбома';

  @override
  String get albumNameHint => 'напр., Летние открытки';

  @override
  String get coverPalette => 'Цвета обложки';

  @override
  String get tintBlush => 'Розовый оттенок';

  @override
  String get tintSage => 'Оттенок шалфея';

  @override
  String get tintButter => 'Кремовый оттенок';

  @override
  String get tintPaper => 'Бумажный оттенок';

  @override
  String get untitledAlbum => 'Альбом без названия';

  @override
  String get changeCoverTitle => 'Сменить обложку';

  @override
  String get giveAlbumName => 'Дайте альбому название';

  @override
  String get coverStyle => 'Стиль обложки';

  @override
  String get useYourOwnPhoto => 'Использовать своё фото';

  @override
  String get addDescription => 'Добавить описание (необязательно)';

  @override
  String get descriptionHint => 'Заметка об альбоме, если нужна';

  @override
  String get coverFromGallery => 'Выбрать фото из галереи';

  @override
  String get coverCycle => 'Сменить встроенную обложку';

  @override
  String get coverPhotoUpdated => 'Фото обложки обновлено';

  @override
  String get albumNotSaved =>
      'Не удалось сохранить изменение. Попробуйте ещё раз.';

  @override
  String get coverClassic => 'Классика';

  @override
  String get coverTravel => 'Поездки';

  @override
  String get coverMinimal => 'Минимализм';

  @override
  String get coverFloral => 'Цветы';

  @override
  String get coverArtistic => 'Арт';

  @override
  String get coverVintage => 'Винтаж';

  @override
  String get justNow => 'Только что';

  @override
  String minutesAgo(int n) {
    return '$n мин назад';
  }

  @override
  String hoursAgo(int n) {
    return '$n ч назад';
  }

  @override
  String daysAgo(int n) {
    return '$n дн. назад';
  }

  @override
  String weeksAgo(int n) {
    return '$n нед. назад';
  }

  @override
  String monthsAgo(int n) {
    return '$n мес. назад';
  }

  @override
  String yearsAgo(int n) {
    return '$n г. назад';
  }

  @override
  String albumDeleted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Альбом удалён · $n марки теперь без альбома',
      many: 'Альбом удалён · $n марок теперь без альбома',
      few: 'Альбом удалён · $n марки теперь без альбома',
      one: 'Альбом удалён · $n марка теперь без альбома',
      zero: 'Альбом удалён',
    );
    return '$_temp0';
  }

  @override
  String get collectionMenu => 'Действия с коллекцией';

  @override
  String get editCollection => 'Изменить коллекцию';

  @override
  String get renameCollectionTitle => 'Переименовать коллекцию';

  @override
  String get deleteCollection => 'Удалить коллекцию';

  @override
  String get collectionCoverUpdated => 'Обложка коллекции обновлена';

  @override
  String get albumDeletedKept => 'Альбом удалён · марки сохранены';

  @override
  String get stampsHeading => 'Марки';

  @override
  String get sortStamps => 'Сортировка марок';

  @override
  String get sortOldest => 'Сначала старые';

  @override
  String get sortName => 'Название';

  @override
  String get nothingCollected => 'Здесь пока ничего нет.';

  @override
  String get addStamp => 'Добавить марку';

  @override
  String stampOptions(String name) {
    return 'Действия: $name';
  }

  @override
  String get edit => 'Изменить';

  @override
  String get moveToAnother => 'Переместить в другую коллекцию';

  @override
  String get moveToCollectionMenu => 'Переместить в коллекцию';

  @override
  String get moveToCollection => 'Переместить в коллекцию';

  @override
  String get duplicate => 'Дублировать';

  @override
  String get removeFromCollection => 'Убрать из коллекции';

  @override
  String get deleteStamp => 'Удалить марку';

  @override
  String get delete => 'Удалить';

  @override
  String get deleteAlbumTitle => 'Удалить альбом?';

  @override
  String deleteAlbumBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n марки из него не удалятся, а останутся без альбома.',
      many: '$n марок из него не удалятся, а останутся без альбома.',
      few: '$n марки из него не удалятся, а останутся без альбома.',
      one: '$n марка из него не удалится, а останется без альбома.',
      zero: 'В этом альбоме нет марок.',
    );
    return '$_temp0';
  }

  @override
  String get deleteStampTitle => 'Удалить марку?';

  @override
  String get deleteStampBody =>
      'Марка будет навсегда удалена из вашей библиотеки.';

  @override
  String get removeStampBody => 'Марка навсегда исчезнет из вашей библиотеки.';

  @override
  String duplicated(String name) {
    return 'Создана копия «$name»';
  }

  @override
  String removedFromAlbum(String name) {
    return '«$name» убрана из альбома · марка сохранена';
  }

  @override
  String deletedNamed(String name) {
    return 'Удалено: «$name»';
  }

  @override
  String get stampDeleted => 'Марка удалена';

  @override
  String movedTo(String name) {
    return 'Перемещено в «$name»';
  }

  @override
  String get renameStamp => 'Переименовать марку';

  @override
  String get toggleFavourite => 'Добавить или убрать из избранного';

  @override
  String get stampAddedToFavourites => 'Добавлено в избранное';

  @override
  String get moreOptionsMenu => 'Ещё действия';

  @override
  String get openFullScreen => 'Открыть марку на весь экран';

  @override
  String get closeFullScreen => 'Закрыть полный экран';

  @override
  String get zoomStamp => 'Увеличить марку';

  @override
  String get share => 'Поделиться';

  @override
  String get shareStamp => 'Поделиться маркой';

  @override
  String get instagramStory => 'История Instagram';

  @override
  String get instagramPost => 'Пост в Instagram';

  @override
  String get moreApps => 'Другие приложения';

  @override
  String get removeLabel => 'Убрать надпись POSTMARK';

  @override
  String get savedToGallery => 'Сохранено в галерее';

  @override
  String get imageUnavailable => 'Файл изображения недоступен';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get appearance => 'Оформление';

  @override
  String get accentColour => 'Цвет акцента';

  @override
  String get accentCoral => 'Тёплый коралл';

  @override
  String get accentLavender => 'Лаванда';

  @override
  String get accentSage => 'Шалфей';

  @override
  String get accentButter => 'Сливочный';

  @override
  String get accentRose => 'Розовый';

  @override
  String get accentTeal => 'Бирюзовый';

  @override
  String themeApplied(String name) {
    return 'Тема применена: $name';
  }

  @override
  String get editorAppearance => 'Вид редактора';

  @override
  String get editorAppearanceNote => 'Только для редактора марок';

  @override
  String get lightMode => 'Светлый';

  @override
  String get darkMode => 'Тёмный';

  @override
  String get editorSetLight => 'Редактор стал светлым';

  @override
  String get editorSetDark => 'Редактор стал тёмным';

  @override
  String get storageAndBackup => 'Память и копии';

  @override
  String get backupAndRestore => 'Копия и восстановление';

  @override
  String get googleDrive => 'Google Диск';

  @override
  String get localStorage => 'Память устройства';

  @override
  String get calculating => 'Подсчёт...';

  @override
  String storageUsed(String size) {
    return 'Занято $size';
  }

  @override
  String get storageRefreshed => 'Данные о памяти обновлены';

  @override
  String get preferences => 'Параметры';

  @override
  String get hapticFeedback => 'Виброотклик';

  @override
  String get hapticsOn => 'Виброотклик включён';

  @override
  String get hapticsOff => 'Виброотклик выключен';

  @override
  String get exportFormat => 'Формат экспорта';

  @override
  String exportFormatSet(String format) {
    return 'Экспорт по умолчанию: $format';
  }

  @override
  String get autoSaveDrafts => 'Автосохранение';

  @override
  String get autoSaveOn => 'Автосохранение черновиков включено';

  @override
  String get autoSaveOff => 'Автосохранение черновиков выключено';

  @override
  String get appLanguage => 'Язык приложения';

  @override
  String languageSet(String name) {
    return 'Язык: $name';
  }

  @override
  String get postmarkPremium => 'POSTMARK Premium';

  @override
  String get managePremium => 'Управлять Премиум';

  @override
  String get aboutAndSupport => 'О приложении и помощь';

  @override
  String get privacyPolicy => 'Политика конфиденциальности';

  @override
  String get termsOfService => 'Условия использования';

  @override
  String get contactSupport => 'Написать в поддержку';

  @override
  String get ratePostmark => 'Оценить POSTMARK';

  @override
  String get appVersionLabel => 'Версия приложения';

  @override
  String versionValue(String version) {
    return 'v$version';
  }

  @override
  String sizeBytes(String n) {
    return '$n Б';
  }

  @override
  String sizeKilobytes(String n) {
    return '$n КБ';
  }

  @override
  String sizeMegabytes(String n) {
    return '$n МБ';
  }

  @override
  String sizeGigabytes(String n) {
    return '$n ГБ';
  }

  @override
  String get notConnected => 'Не подключён';

  @override
  String get driveConnected => 'Подключён';

  @override
  String get connectDrive => 'Подключить';

  @override
  String get disconnect => 'Отключить';

  @override
  String get driveNowConnected => 'Google Диск подключён';

  @override
  String get driveNowDisconnected => 'Google Диск отключён';

  @override
  String get driveNotSetUp =>
      'Копия на Google Диске пока недоступна в этой версии.';

  @override
  String get driveOffline =>
      'Нет интернета. Попробуйте снова, когда будете в сети.';

  @override
  String get driveFull => 'Ваш Google Диск заполнен.';

  @override
  String get driveAccessLost =>
      'Google Диску нужно ваше разрешение. Подключите его снова.';

  @override
  String get driveUnknown =>
      'Что-то пошло не так с Google Диском. Попробуйте позже.';

  @override
  String get appDataBackup => 'Копия данных приложения';

  @override
  String get lastBackup => 'Последняя';

  @override
  String get never => 'Никогда';

  @override
  String get backupSize => 'Размер';

  @override
  String get backupStatus => 'Состояние';

  @override
  String get notBackedUp => 'Нет копии';

  @override
  String get backupSuccess => 'Успешно';

  @override
  String get backUpNow => 'Создать копию';

  @override
  String get backingUp => 'Создание копии...';

  @override
  String backingUpPercent(String percent) {
    return 'Создание копии... $percent';
  }

  @override
  String get backupFailed => 'Ошибка';

  @override
  String get backupSaved => 'Копия сохранена на Google Диске';

  @override
  String backupSavedWithout(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Копия сохранена без $n марки: нет фото',
      many: 'Копия сохранена без $n марок: нет их фото',
      few: 'Копия сохранена без $n марок: нет их фото',
      one: 'Копия сохранена без $n марки: нет её фото',
    );
    return '$_temp0';
  }

  @override
  String get connectDriveFirst =>
      'Чтобы создать копию, сначала подключите Google Диск';

  @override
  String get automaticBackup => 'Автокопия';

  @override
  String get automaticBackupOn => 'Автокопия включена';

  @override
  String get automaticBackupOff => 'Автокопия выключена';

  @override
  String get frequency => 'Как часто';

  @override
  String get daily => 'Каждый день';

  @override
  String get weekly => 'Раз в неделю';

  @override
  String frequencySet(String name) {
    return 'Частота копий: $name';
  }

  @override
  String get previousBackups => 'Прошлые копии';

  @override
  String backupCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n копии',
      many: '$n копий',
      few: '$n копии',
      one: '$n копия',
    );
    return '$_temp0';
  }

  @override
  String get noBackupsYet => 'Копий пока нет.';

  @override
  String get backupActions => 'Действия с копией';

  @override
  String get backupOptions => 'Действия с копией';

  @override
  String get backupDeleted => 'Копия удалена';

  @override
  String get restoreBackup => 'Восстановить копию';

  @override
  String get restoreBackupBody =>
      'Восстановить эту копию? Она заменит вашу текущую коллекцию.';

  @override
  String get restoringBackup => 'Восстанавливаем марки и коллекции...';

  @override
  String get phoneFull => 'На телефоне недостаточно свободного места.';

  @override
  String get backupTooNew => 'Обновите POSTMARK, чтобы восстановить эту копию';

  @override
  String get backupDamaged =>
      'Копия повреждена, восстановить её нельзя. Ваша коллекция не изменилась.';

  @override
  String get backupBusy => 'Дождитесь окончания копирования.';

  @override
  String get backupRestored => 'Коллекция восстановлена';

  @override
  String get closePremium => 'Закрыть Премиум';

  @override
  String get premiumHeadline => 'Пусть каждое\nвоспоминание будет особенным.';

  @override
  String get premiumSubtitle =>
      'Откройте эксклюзивные дизайны и больше творческой свободы.';

  @override
  String get benefitTemplates => 'Эксклюзивные шаблоны';

  @override
  String get benefitTemplatesNote => 'Вся библиотека Премиум.';

  @override
  String get benefitDesigns => 'Особые дизайны';

  @override
  String get benefitDesignsNote => 'Необычные рамки и текстуры.';

  @override
  String get benefitFreedom => 'Свобода творчества';

  @override
  String get benefitFreedomNote => 'Свои размеры и макеты.';

  @override
  String get benefitExport => 'Высокое качество';

  @override
  String get benefitExportNote => 'Крупнее и чётче.';

  @override
  String get bestValue => 'Выгодно';

  @override
  String get yearlyAccess => 'Доступ с оплатой раз в год';

  @override
  String get monthlyAccess => 'Доступ с оплатой раз в месяц';

  @override
  String get weeklyAccess => 'Доступ с оплатой раз в неделю';

  @override
  String get yearlyBilling =>
      'Оплата раз в год через Google Play. Отмена в любой момент.';

  @override
  String get monthlyBilling =>
      'Оплата раз в месяц через Google Play. Отмена в любой момент.';

  @override
  String get weeklyBilling =>
      'Оплата раз в неделю через Google Play. Отмена в любой момент.';

  @override
  String openingBilling(String plan) {
    return 'Открываем оплату Google Play ($plan)';
  }

  @override
  String get checkingPurchases => 'Проверяем покупки Google Play...';

  @override
  String get restorePurchases => 'Восстановить покупки';

  @override
  String get currentPlan => 'Текущий план';

  @override
  String get premiumWelcome => 'Добро пожаловать в POSTMARK Premium';

  @override
  String get premiumRestored => 'Ваш Премиум активен';

  @override
  String planChanged(String plan) {
    return 'Ваш план теперь: $plan';
  }

  @override
  String get alreadyYourPlan => 'Это уже ваш план';

  @override
  String get haveCode => 'Есть код?';

  @override
  String get reviewCode => 'Код';

  @override
  String get wrongCode => 'Код неверный. Проверьте его и попробуйте ещё раз.';

  @override
  String get reviewAccessOn => 'Premium включён (доступ для проверки)';

  @override
  String get turnOff => 'Выключить';

  @override
  String get reviewAccessOff => 'Доступ для проверки выключен';

  @override
  String get noPurchasesFound => 'Покупки не найдены';

  @override
  String get purchasePending =>
      'Платёж в обработке. Премиум откроется, когда он поступит.';

  @override
  String get purchaseFailed => 'Покупка не прошла. Можно попробовать ещё раз.';

  @override
  String get storeUnavailable =>
      'Google Play сейчас недоступен. Попробуйте позже.';

  @override
  String get terms => 'Условия';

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
    return '$name (копия)';
  }

  @override
  String get newAlbumTag => 'НОВЫЙ';

  @override
  String get albumTagFallback => 'АЛЬБОМ';

  @override
  String sliderValue(String label, String value) {
    return '$label $value';
  }

  @override
  String get albumRecent => 'Недавние';

  @override
  String get albumCamera => 'Камера';

  @override
  String get albumFavourites => 'Избранное';

  @override
  String get albumDownloads => 'Загрузки';

  @override
  String get photoNotOpened => 'Это фото не открывается. Попробуйте другое.';

  @override
  String get noRoomForPhoto =>
      'Для этого фото нет места. Освободите память и попробуйте снова.';

  @override
  String get continueDraft => 'Продолжить черновик?';

  @override
  String get draftOrNew =>
      'У вас есть незаконченная марка. Если начать новую, она удалится.';

  @override
  String get draftOrEdit =>
      'У вас есть незаконченная марка. Если изменять эту, она удалится.';

  @override
  String get draftOrStartOver =>
      'У марки есть несохранённые изменения. Если начать заново, они удалятся.';

  @override
  String get startNew => 'Начать новую';

  @override
  String get editThisOne => 'Изменить эту';

  @override
  String get startOver => 'Начать заново';

  @override
  String get draftNotSaved =>
      'Не удалось сохранить черновик. Освободите память и попробуйте снова.';

  @override
  String get effectVivid => 'Яркий';

  @override
  String get effectCinema => 'Кино';

  @override
  String get effectCoolMist => 'Прохладный туман';

  @override
  String get effectRose => 'Розовый';

  @override
  String get effectSepia => 'Сепия';

  @override
  String get effectDusk => 'Сумерки';

  @override
  String get saveChangesTitle => 'Сохранить изменения?';

  @override
  String get saveChangesBody => 'Они ещё не сохранены в черновике.';

  @override
  String get discard => 'Не сохранять';

  @override
  String get madeWithPostmark => 'Сделано в POSTMARK';

  @override
  String get preparingImage => 'Готовим вашу марку…';

  @override
  String get galleryRefused =>
      'Чтобы сохранять марки, разрешите POSTMARK добавлять фото в настройках телефона.';

  @override
  String get noRoomForStamp =>
      'Для этой марки нет места. Освободите память и попробуйте снова.';

  @override
  String get imageNotMade =>
      'Не удалось создать изображение. Попробуйте ещё раз.';

  @override
  String get bookView => 'Вид книги';

  @override
  String get previousPage => 'Предыдущая страница';

  @override
  String get nextPage => 'Следующая страница';

  @override
  String openingOf(String n, String total) {
    return '$n / $total';
  }

  @override
  String openingLabel(String n, String total) {
    return 'Страницы $n из $total';
  }

  @override
  String bookPage(String n) {
    return 'Страница $n';
  }

  @override
  String get titlePage => 'Титульный лист';

  @override
  String bookImprint(String stamps, String years) {
    return '$stamps · $years';
  }

  @override
  String yearRange(String from, String to) {
    return '$from–$to';
  }

  @override
  String get styleArtistic => 'Арт';

  @override
  String get styleMemories => 'Воспоминания';

  @override
  String get styleCute => 'Милое';

  @override
  String get styleSpecialMoments => 'Особые моменты';

  @override
  String get styleNature => 'Природа';

  @override
  String get styleDecorative => 'Декор';

  @override
  String get styleModern => 'Современный';

  @override
  String get styleWarm => 'Тёплый';

  @override
  String get styleEditorial => 'Журнальный';

  @override
  String get styleClean => 'Чистый';

  @override
  String get shapeRectangular => 'Прямоугольная';

  @override
  String get orientationVertical => 'По вертикали';

  @override
  String get orientationHorizontal => 'По горизонтали';

  @override
  String get layoutFramed => 'В рамке';

  @override
  String get layoutFullFrame => 'На весь кадр';

  @override
  String get layoutDoubleFrame => 'Двойная рамка';

  @override
  String get borderPerforated => 'Зубчатый';

  @override
  String get featureBorder => 'Зубчатый край';

  @override
  String get featurePostmark => 'Почтовый штемпель (декор)';

  @override
  String get featureDate => 'Своя дата';

  @override
  String get featureText => 'Изменяемый текст';

  @override
  String get featurePhoto => 'Замена фото';

  @override
  String get featureSerif => 'Подпись с засечками';

  @override
  String get featureTravelType => 'Шрифты путешествий';

  @override
  String get featureAtelierType => 'Шрифты ателье';

  @override
  String get sortPopular => 'Популярные';

  @override
  String get sortRecentlyAdded => 'Недавно добавленные';

  @override
  String templateCollection(String category) {
    return 'Коллекция: $category';
  }

  @override
  String get aboutSundayMemories =>
      'Тёплое утро выходного дня, столики в солнце и спокойная рамка вне времени.';

  @override
  String get aboutSomewhereBeautiful =>
      'Для мест, поездок и моментов, которые не хочется забывать.';

  @override
  String get aboutLittleBlooms =>
      'Свежие стебли и мягкий свет, бережно прижатые к странице.';

  @override
  String get aboutModernMoments =>
      'Чистые линии и простор для любимых сцен каждого дня.';

  @override
  String get aboutDearSummer =>
      'Долгие дни, солёные волосы и друзья, с которыми они стали золотыми.';

  @override
  String get aboutGoldenHour =>
      'Мягкий вечерний свет, тонкие линии и пропорции галереи.';

  @override
  String get aboutPressedLinen =>
      'Тихая зелень на мягком льне — для неспешных простых дней.';

  @override
  String get aboutEveningToast =>
      'Столы при свечах и поднятые бокалы, сохранённые на годы.';

  @override
  String get aboutWildflowerPost =>
      'Прогулка в высокой траве, отправленная домой с любовью.';

  @override
  String get aboutSomewhereNew =>
      'Чистый горный воздух, открытые дороги и чёткие штемпели для новой поездки.';

  @override
  String get aboutVintageAir =>
      'Выгоревшие на солнце тона золотых дней авиапочты.';

  @override
  String get aboutCoastalPost =>
      'Светлые ступени, синяя вода и открытка с берега.';

  @override
  String get aboutBotanical =>
      'Страница с засушенными цветами для садов, рынков и букетов.';

  @override
  String get aboutCleanFrame =>
      'Только ваше фото, тонкая линия и много воздуха.';

  @override
  String get aboutAtelier =>
      'Галерейные тона и тёплая бумага для самых ярких фото.';

  @override
  String get aboutKeepsake =>
      'Для вечеров, о которых вы будете говорить и через год.';

  @override
  String get linkUnavailable => 'Пока недоступно в этой версии.';

  @override
  String get linkNotOpened =>
      'Не удалось открыть страницу. Попробуйте ещё раз.';

  @override
  String supportAddress(String address) {
    return 'Напишите нам: $address';
  }
}
