// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'Postmark';

  @override
  String get brandName => 'POSTMARK';

  @override
  String get cancel => '取消';

  @override
  String get save => '保存';

  @override
  String get close => '关闭';

  @override
  String get back => '返回';

  @override
  String get premium => '高级版';

  @override
  String get navHome => '首页';

  @override
  String get navExplore => '探索';

  @override
  String get navCreate => '创作';

  @override
  String get navCollection => '收藏';

  @override
  String get navSettings => '设置';

  @override
  String get createNewStamp => '制作新邮票';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get skip => '跳过';

  @override
  String get continueLabel => '继续';

  @override
  String get getStarted => '开始使用';

  @override
  String get tagline => '让每一刻都值得纪念。';

  @override
  String get preparingMemories => '正在准备你的回忆';

  @override
  String onboardingStep(int step, int total) {
    return '第 $step 页，共 $total 页';
  }

  @override
  String get onboarding1Title => '你的照片，\n化作一枚邮票。';

  @override
  String get onboarding1Body => '把喜欢的瞬间变成精美的小纪念。用属于你的风格制作专属邮票。';

  @override
  String get onboarding2Title => '微小的瞬间，\n美好地珍藏。';

  @override
  String get onboarding2Body => '创建自己的相册，整理喜欢的邮票，积累一份值得保留的回忆。';

  @override
  String get onboarding3Title => '你的回忆，\n永远属于你。';

  @override
  String get onboarding3Body => '邮票保存在你的设备上。可将收藏备份到 Google Drive，需要时随时恢复。';

  @override
  String get travelCollection => '旅行收藏';

  @override
  String get momentsAndPlaces => '瞬间与地点';

  @override
  String memoriesCount(String n) {
    return '$n 个回忆';
  }

  @override
  String get travels => '旅途';

  @override
  String get family => '家人';

  @override
  String get moments => '瞬间';

  @override
  String get privateAlbum => '私人相册';

  @override
  String get onDevice => '在设备上';

  @override
  String get backup => '备份';

  @override
  String get restore => '恢复';

  @override
  String get storedOnDevice => '保存在你的设备上，由你决定何时备份。';

  @override
  String get yourMemoryStudio => '你的回忆工作室';

  @override
  String get homeTitle => '制作值得纪念的作品。';

  @override
  String get homeSubtitle => '把喜欢的照片变成可收藏的邮票。';

  @override
  String get nextMemoryAwaits => '下一个回忆在等你。';

  @override
  String get createStamp => '制作邮票';

  @override
  String get exploreTemplates => '浏览模板';

  @override
  String get findYourStyle => '找到你的风格';

  @override
  String get seeAll => '查看全部';

  @override
  String get viewAll => '显示全部';

  @override
  String get yourCollection => '你的收藏';

  @override
  String get memoriesWillLiveHere => '你的回忆将住在这里。';

  @override
  String get createCollection => '创建收藏';

  @override
  String get styleVintage => '复古';

  @override
  String get styleTravel => '旅行';

  @override
  String get styleFloral => '花卉';

  @override
  String get styleMinimal => '简约';

  @override
  String albumCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 个相册',
    );
    return '$_temp0';
  }

  @override
  String stampCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 枚邮票',
    );
    return '$_temp0';
  }

  @override
  String unsortedStampCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 枚未整理的邮票',
    );
    return '$_temp0';
  }

  @override
  String albumsAndStamps(String albums, String stamps) {
    return '$albums · $stamps';
  }

  @override
  String get stampLibrary => '邮票库';

  @override
  String get exploreTitle => '找到你的风格。';

  @override
  String get exploreSubtitle => '为每个小小回忆准备的精美设计。';

  @override
  String get searchTemplatesHint => '搜索风格、主题...';

  @override
  String get searchTemplatesLabel => '搜索邮票风格和主题';

  @override
  String get clearSearch => '清除搜索';

  @override
  String get filterAll => '全部';

  @override
  String get free => '免费';

  @override
  String get filter => '筛选';

  @override
  String get editorsPick => '编辑精选';

  @override
  String get editorsPickTitle => '世界各地的一小片';

  @override
  String get editorsPickBody => '以旅行为灵感的精美合集。';

  @override
  String get exploreCollection => '浏览合集';

  @override
  String get exploreDesigns => '浏览设计';

  @override
  String get noStampsFound => '没有找到邮票。';

  @override
  String get noStampsFoundBody => '换个关键词，或看看其他风格。';

  @override
  String get freshlyAdded => '新近添加';

  @override
  String get freshlyAddedBody => '为下一个回忆准备的新设计。';

  @override
  String get newLabel => '新';

  @override
  String get filterAndSort => '筛选与排序';

  @override
  String get format => '版式';

  @override
  String get style => '风格';

  @override
  String get sortBy => '排序方式';

  @override
  String get clearAll => '全部清除';

  @override
  String get apply => '应用';

  @override
  String get template => '模板';

  @override
  String get addToFavourites => '加入喜爱';

  @override
  String get removeFromFavourites => '移出喜爱';

  @override
  String get savedToFavourites => '已加入喜爱';

  @override
  String get removedFromFavourites => '已移出喜爱';

  @override
  String get shareTemplatePreview => '分享模板预览';

  @override
  String get designPreview => '设计预览';

  @override
  String get original => '原版';

  @override
  String get alternate => '备选';

  @override
  String get photoWillReplace => '你的照片会替换示例图片。';

  @override
  String get specifications => '规格';

  @override
  String get specOrientation => '方向';

  @override
  String get specShape => '形状';

  @override
  String get specPhotoLayout => '照片布局';

  @override
  String get specDesignStyle => '设计风格';

  @override
  String get specBorder => '边缘';

  @override
  String get whatsIncluded => '包含内容';

  @override
  String get youMightAlsoLike => '你可能还喜欢';

  @override
  String get unlockPremium => '解锁高级版';

  @override
  String get useThisTemplate => '使用此模板';

  @override
  String get exploreFreeTemplates => '浏览免费模板';

  @override
  String get postmarkStudio => 'Postmark Studio';

  @override
  String get unlockAllDesigns => '解锁所有邮票设计';

  @override
  String get unlockAllDesignsBody => '无限使用所有收藏模板、特色边缘和精选旅行系列。';

  @override
  String get unlockAndUse => '解锁并使用此模板';

  @override
  String get planYearly => '每年';

  @override
  String get planMonthly => '每月';

  @override
  String get planWeekly => '每周';

  @override
  String pricePerYear(String price) {
    return '$price / 年';
  }

  @override
  String pricePerMonth(String price) {
    return '$price / 月';
  }

  @override
  String pricePerWeek(String price) {
    return '$price / 周';
  }

  @override
  String designCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 款设计',
    );
    return '$_temp0';
  }

  @override
  String get newStamp => '新邮票';

  @override
  String get chooseYourPhoto => '选择你的照片。';

  @override
  String get chooseYourPhotoBody => '选一个你想变成邮票的瞬间。';

  @override
  String get yourSelectedTemplate => '你选的模板';

  @override
  String get change => '更改';

  @override
  String get chooseFromGallery => '从相册选择';

  @override
  String get selectFromPhotos => '从你的照片中选择';

  @override
  String get takeAPhoto => '拍照';

  @override
  String get captureNewMoment => '捕捉新的瞬间';

  @override
  String get recentPhotos => '最近的照片';

  @override
  String get recent => '最近';

  @override
  String get albums => '相册';

  @override
  String get photos => '照片';

  @override
  String get screenshots => '截图';

  @override
  String get noPhotosYet => '还没有照片。';

  @override
  String get noPhotosYetBody => '从设备选择照片，或捕捉新的瞬间。';

  @override
  String get selectedPhoto => '已选照片';

  @override
  String get removeSelectedPhoto => '移除已选照片';

  @override
  String get photoStaysOnDevice => '照片只留在你的设备上。';

  @override
  String get photoAlbums => '照片相册';

  @override
  String get chooseMorePhotos => '选择更多照片';

  @override
  String photoSize(String width, String height, String format) {
    return '$width × $height · $format';
  }

  @override
  String photoCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 张照片',
    );
    return '$_temp0';
  }

  @override
  String photoTile(int n) {
    return '照片 $n';
  }

  @override
  String get closeCamera => '关闭相机';

  @override
  String get flash => '闪光灯';

  @override
  String get auto => '自动';

  @override
  String get on => '开';

  @override
  String get off => '关';

  @override
  String get toggleGrid => '显示或隐藏网格';

  @override
  String get moreCameraOptions => '更多相机选项';

  @override
  String get timer => '定时';

  @override
  String get grid => '网格';

  @override
  String get aspectRatio => '宽高比';

  @override
  String get cameraSettings => '相机设置';

  @override
  String get cameraAccessNeeded => '需要相机权限';

  @override
  String get cameraAccessNeededBody => '请允许使用相机，为邮票拍一张照片。';

  @override
  String get tryAgain => '重试';

  @override
  String get useGallery => '使用相册';

  @override
  String get openPhotoSelection => '打开照片选择';

  @override
  String get capturePhoto => '拍摄照片';

  @override
  String get switchCamera => '切换前后摄像头';

  @override
  String get photoMode => '照片';

  @override
  String get portraitMode => '人像';

  @override
  String get cameraFailed => '无法拍照，请重试。';

  @override
  String labelValue(String label, String value) {
    return '$label: $value';
  }

  @override
  String get retake => '重拍';

  @override
  String get editPhoto => '编辑照片';

  @override
  String get replace => '替换';

  @override
  String get replacePhoto => '替换照片';

  @override
  String get takeNewPhoto => '拍一张新照片';

  @override
  String get stampShape => '邮票形状';

  @override
  String get stampSize => '邮票尺寸';

  @override
  String get shapePortrait => '竖版';

  @override
  String get shapeLandscape => '横版';

  @override
  String get shapeSquare => '方形';

  @override
  String get shapeCircle => '圆形';

  @override
  String get sizeSmall => '小';

  @override
  String get sizeMedium => '中';

  @override
  String get sizeLarge => '大';

  @override
  String sizeInMm(String width, String height) {
    return '$width×$height 毫米';
  }

  @override
  String get chooseAStyle => '选择风格';

  @override
  String get seeAllTitle => '查看全部';

  @override
  String get continueToEditor => '前往编辑器';

  @override
  String get reset => '重置';

  @override
  String get crop => '裁剪';

  @override
  String get rotate => '旋转';

  @override
  String get flip => '翻转';

  @override
  String get brightness => '亮度';

  @override
  String get contrast => '对比度';

  @override
  String get saturation => '饱和度';

  @override
  String timerSeconds(int n) {
    return '$n 秒';
  }

  @override
  String get stampSetup => '邮票设置';

  @override
  String get makeItYours => '打造你的专属';

  @override
  String get shapeYourStamp => '塑造你的邮票。';

  @override
  String get shapeYourStampBody => '选择一种版式，赋予回忆独特的个性。';

  @override
  String get livePreview => '实时预览';

  @override
  String get chooseYourShape => '选择形状';

  @override
  String get selectYourSize => '选择尺寸';

  @override
  String get customSize => '自定义尺寸';

  @override
  String get sizeSmallHint => '小巧';

  @override
  String get sizeMediumHint => '推荐';

  @override
  String get sizeLargeHint => '更多细节';

  @override
  String get photoFraming => '照片取景';

  @override
  String get adjustPhoto => '调整照片';

  @override
  String get adjustPhotoHint => '拖动或双指缩放照片来定位';

  @override
  String get done => '完成';

  @override
  String get fillFrame => '填满边框';

  @override
  String get fillFrameHint => '铺满到边';

  @override
  String get fitPhoto => '适应照片';

  @override
  String get fitPhotoHint => '完整图片';

  @override
  String get detailShape => '形状';

  @override
  String get detailSize => '尺寸';

  @override
  String get detailRatio => '比例';

  @override
  String get detailExport => '导出';

  @override
  String get printAndWeb => '打印与网页';

  @override
  String get templateDefaultsRestored => '已恢复模板默认值';

  @override
  String get premiumCustomDimensions => '高级版自定义尺寸';

  @override
  String get customStampSize => '自定义邮票尺寸';

  @override
  String get lockRatio => '锁定比例';

  @override
  String get width => '宽';

  @override
  String get height => '高';

  @override
  String recommendedRange(String min, String max, String unit) {
    return '推荐范围：$min – $max $unit。';
  }

  @override
  String widthOutOfRange(String min, String max, String unit) {
    return '宽度须为 $min – $max $unit。';
  }

  @override
  String heightOutOfRange(String min, String max, String unit) {
    return '高度须为 $min – $max $unit。';
  }

  @override
  String get applySize => '应用尺寸';

  @override
  String get customSizeApplied => '已应用自定义尺寸';

  @override
  String get editor => '编辑器';

  @override
  String get closeEditor => '关闭编辑器';

  @override
  String get undo => '撤销上次编辑';

  @override
  String get redo => '重做编辑';

  @override
  String get lightWorkspace => '浅色工作区';

  @override
  String get darkWorkspace => '深色工作区';

  @override
  String get moreEditorOptions => '更多编辑选项';

  @override
  String get zoomIn => '放大';

  @override
  String get zoomOut => '缩小';

  @override
  String get fit => '适应';

  @override
  String get layers => '图层';

  @override
  String get showGuides => '显示参考线';

  @override
  String get hideGuides => '隐藏参考线';

  @override
  String get resetDesign => '重置设计';

  @override
  String get saveDraft => '保存草稿';

  @override
  String get saveDraftMenu => '保存草稿';

  @override
  String get draftSaved => '草稿已保存到设备';

  @override
  String get selectPhotoLayer => '选择照片图层';

  @override
  String get selectCaptionLayer => '编辑标题文字';

  @override
  String get editCaption => '编辑标题';

  @override
  String get toolPhoto => '照片';

  @override
  String get toolFrame => '边框';

  @override
  String get toolBorder => '边缘';

  @override
  String get toolBackground => '背景';

  @override
  String get toolText => '文字';

  @override
  String get toolElements => '元素';

  @override
  String get toolEffects => '效果';

  @override
  String get toolLayout => '布局';

  @override
  String get photoAdjustments => '照片调整';

  @override
  String get restoreOriginal => '恢复原图';

  @override
  String get photoRestored => '照片已恢复';

  @override
  String get flipHorizontal => '水平翻转';

  @override
  String get flipVertical => '垂直翻转';

  @override
  String get warmth => '色温';

  @override
  String get stampFrame => '邮票边框';

  @override
  String get frameClassic => '经典';

  @override
  String get frameMinimal => '简约';

  @override
  String get frameDouble => '双线';

  @override
  String get frameOrnate => '华丽';

  @override
  String get perforatedBorder => '齿孔边缘';

  @override
  String get edgeStyle => '边缘样式';

  @override
  String get edgeClassic => '经典齿孔';

  @override
  String get edgeFine => '细齿孔';

  @override
  String get edgeScalloped => '波浪';

  @override
  String get edgeStraight => '直边';

  @override
  String get stampPaperColour => '邮票纸张颜色';

  @override
  String get artworkOnly => '仅图案';

  @override
  String get paperWhite => '白色纸';

  @override
  String get paperIvory => '暖象牙色纸';

  @override
  String get paperBlush => '浅粉色纸';

  @override
  String get paperPeach => '暖桃色纸';

  @override
  String get paperSage => '柔和灰绿纸';

  @override
  String get paperButter => '奶油黄色纸';

  @override
  String get typographyCaptions => '字体与标题';

  @override
  String get cycleCaption => '切换标题';

  @override
  String get fontSerif => 'Instrument Serif';

  @override
  String get fontSans => 'Manrope';

  @override
  String get fontItalic => '编辑风斜体';

  @override
  String get postalDetails => '邮政细节与贴纸';

  @override
  String get tapToToggle => '点按切换';

  @override
  String get postmarkSeal => '邮戳';

  @override
  String get destinationBadge => '目的地徽章';

  @override
  String get botanicalPack => '植物组合';

  @override
  String get photoEffects => '照片效果';

  @override
  String get photoOnly => '仅照片';

  @override
  String get effectNatural => '自然';

  @override
  String get effectWarm => '暖色胶片';

  @override
  String get effectVintage => '柔和复古';

  @override
  String get effectMatte => '哑光';

  @override
  String get effectBw => '黑白';

  @override
  String get compositionLayout => '构图布局';

  @override
  String get preservesPhoto => '保留照片';

  @override
  String get layoutClassic => '经典邮票';

  @override
  String get layoutFull => '整幅照片';

  @override
  String get layoutEditorial => '杂志风';

  @override
  String get stampLayers => '邮票图层';

  @override
  String get layerPostmark => '邮戳装饰';

  @override
  String get layerTitle => '标题与日期';

  @override
  String get layerFrame => '内框';

  @override
  String get layerPhoto => '主照片';

  @override
  String get layerPaper => '纸张背景';

  @override
  String showLayer(String name) {
    return '显示$name';
  }

  @override
  String hideLayer(String name) {
    return '隐藏$name';
  }

  @override
  String styleCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 种风格',
    );
    return '$_temp0';
  }

  @override
  String get saveStamp => '保存邮票';

  @override
  String get saving => '正在保存...';

  @override
  String get stampName => '邮票名称';

  @override
  String get stampNameHint => '给邮票起个名字';

  @override
  String get clearStampName => '清除邮票名称';

  @override
  String get date => '日期';

  @override
  String get location => '地点';

  @override
  String get addLocation => '添加地点';

  @override
  String get saveToCollection => '保存到收藏';

  @override
  String get newCollection => '新收藏';

  @override
  String get collectionName => '收藏名称';

  @override
  String get collectionNameHint => '例如：2026 年夏天';

  @override
  String get createCollectionButton => '创建收藏';

  @override
  String get untitledStamp => '未命名邮票';

  @override
  String createdNamed(String name) {
    return '已创建“$name”';
  }

  @override
  String savedTo(String name) {
    return '已保存到 $name';
  }

  @override
  String get stampSavedLocally => '邮票已保存到设备';

  @override
  String get stampNotSaved => '无法保存邮票，请重试。';

  @override
  String get collectionNotCreated => '无法创建收藏，请重试。';

  @override
  String get myCollections => '我的收藏';

  @override
  String get createNewCollection => '创建新收藏';

  @override
  String get searchCollections => '搜索收藏';

  @override
  String get gridView => '网格视图';

  @override
  String get listView => '列表视图';

  @override
  String get sortCollections => '收藏排序';

  @override
  String get sortRecent => '最近';

  @override
  String get sortRecentLong => '最近更新';

  @override
  String get sortNewest => '最新';

  @override
  String get sortAlphabetical => '按字母顺序';

  @override
  String get sortAlphabeticalShort => 'A–Z';

  @override
  String get noAlbumsTitle => '给回忆一个家。';

  @override
  String get noAlbumsBody => '把喜欢的邮票归入个人相册。';

  @override
  String noAlbumsMatch(String text) {
    return '没有与“$text”匹配的收藏。';
  }

  @override
  String get unsorted => '未整理';

  @override
  String get unsortedBody => '等待归入相册';

  @override
  String get organize => '整理';

  @override
  String collectionOptions(String name) {
    return '收藏 $name 的选项';
  }

  @override
  String get favourited => '已喜爱';

  @override
  String get rename => '重命名';

  @override
  String get changeCover => '更换封面';

  @override
  String get favourite => '喜爱';

  @override
  String get removeFavourite => '取消喜爱';

  @override
  String get deleteAlbum => '删除相册';

  @override
  String addedToFavourites(String name) {
    return '已将“$name”加入喜爱';
  }

  @override
  String renamedTo(String name) {
    return '已重命名为“$name”';
  }

  @override
  String updatedCover(String name) {
    return '已更新“$name”的封面';
  }

  @override
  String get newCollectionTitle => '新收藏';

  @override
  String get renameCollection => '重命名收藏';

  @override
  String get saveName => '保存名称';

  @override
  String get albumName => '相册名称';

  @override
  String get albumNameHint => '例如：夏日明信片';

  @override
  String get coverPalette => '封面配色';

  @override
  String get tintBlush => '粉色调';

  @override
  String get tintSage => '灰绿色调';

  @override
  String get tintButter => '奶油色调';

  @override
  String get tintPaper => '纸张色调';

  @override
  String get untitledAlbum => '未命名相册';

  @override
  String get changeCoverTitle => '更换封面';

  @override
  String get giveAlbumName => '给相册起个名字';

  @override
  String get coverStyle => '封面样式';

  @override
  String get useYourOwnPhoto => '使用自己的照片';

  @override
  String get addDescription => '添加说明（可选）';

  @override
  String get descriptionHint => '关于此相册的可选备注';

  @override
  String get coverFromGallery => '从相册选择照片';

  @override
  String get coverCycle => '切换内置封面';

  @override
  String get coverPhotoUpdated => '封面照片已更新';

  @override
  String get albumNotSaved => '无法保存更改，请重试。';

  @override
  String get coverClassic => '经典';

  @override
  String get coverTravel => '旅行';

  @override
  String get coverMinimal => '简约';

  @override
  String get coverFloral => '花卉';

  @override
  String get coverArtistic => '艺术';

  @override
  String get coverVintage => '复古';

  @override
  String get justNow => '刚刚';

  @override
  String minutesAgo(int n) {
    return '$n 分钟前';
  }

  @override
  String hoursAgo(int n) {
    return '$n 小时前';
  }

  @override
  String daysAgo(int n) {
    return '$n 天前';
  }

  @override
  String weeksAgo(int n) {
    return '$n 周前';
  }

  @override
  String monthsAgo(int n) {
    return '$n 个月前';
  }

  @override
  String yearsAgo(int n) {
    return '$n 年前';
  }

  @override
  String albumDeleted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '相册已删除 · $n 枚邮票移至未整理',
      zero: '相册已删除',
    );
    return '$_temp0';
  }

  @override
  String get collectionMenu => '收藏选项';

  @override
  String get editCollection => '编辑收藏';

  @override
  String get renameCollectionTitle => '重命名收藏';

  @override
  String get deleteCollection => '删除收藏';

  @override
  String get collectionCoverUpdated => '收藏封面已更新';

  @override
  String get albumDeletedKept => '相册已删除 · 邮票仍在库中';

  @override
  String get stampsHeading => '邮票';

  @override
  String get sortStamps => '邮票排序';

  @override
  String get sortOldest => '最早';

  @override
  String get sortName => '名称';

  @override
  String get nothingCollected => '还没有任何收藏。';

  @override
  String get addStamp => '添加邮票';

  @override
  String stampOptions(String name) {
    return '$name 的选项';
  }

  @override
  String get edit => '编辑';

  @override
  String get moveToAnother => '移到其他收藏';

  @override
  String get moveToCollectionMenu => '移到收藏';

  @override
  String get moveToCollection => '移到收藏';

  @override
  String get duplicate => '复制';

  @override
  String get removeFromCollection => '从收藏中移除';

  @override
  String get deleteStamp => '删除邮票';

  @override
  String get delete => '删除';

  @override
  String get deleteAlbumTitle => '删除相册？';

  @override
  String deleteAlbumBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '其中的 $n 枚邮票不会被删除，将移至未整理。',
      zero: '此相册中没有邮票。',
    );
    return '$_temp0';
  }

  @override
  String get deleteStampTitle => '删除邮票？';

  @override
  String get deleteStampBody => '这枚邮票将从库中永久删除。';

  @override
  String get removeStampBody => '这枚邮票将从库中永久移除。';

  @override
  String duplicated(String name) {
    return '已复制“$name”';
  }

  @override
  String removedFromAlbum(String name) {
    return '已将“$name”移出相册 · 邮票已保留';
  }

  @override
  String deletedNamed(String name) {
    return '已删除“$name”';
  }

  @override
  String get stampDeleted => '邮票已删除';

  @override
  String movedTo(String name) {
    return '已移到 $name';
  }

  @override
  String get renameStamp => '重命名邮票';

  @override
  String get toggleFavourite => '切换喜爱';

  @override
  String get stampAddedToFavourites => '已添加到喜爱';

  @override
  String get moreOptionsMenu => '更多选项';

  @override
  String get openFullScreen => '全屏预览邮票';

  @override
  String get closeFullScreen => '关闭全屏预览';

  @override
  String get zoomStamp => '放大邮票';

  @override
  String get share => '分享';

  @override
  String get shareStamp => '分享邮票';

  @override
  String get instagramStory => 'Instagram 快拍';

  @override
  String get instagramPost => 'Instagram 帖子';

  @override
  String get moreApps => '更多应用';

  @override
  String get removeLabel => '去除 POSTMARK 标记';

  @override
  String get savedToGallery => '已保存到设备相册';

  @override
  String get imageUnavailable => '图片文件不可用';

  @override
  String get settingsTitle => '设置';

  @override
  String get appearance => '外观';

  @override
  String get accentColour => '强调色';

  @override
  String get accentCoral => '暖珊瑚';

  @override
  String get accentLavender => '薰衣草';

  @override
  String get accentSage => '鼠尾草';

  @override
  String get accentButter => '奶油';

  @override
  String get accentRose => '玫瑰';

  @override
  String get accentTeal => '青绿';

  @override
  String themeApplied(String name) {
    return '已应用$name主题';
  }

  @override
  String get editorAppearance => '编辑器外观';

  @override
  String get editorAppearanceNote => '仅适用于邮票编辑器';

  @override
  String get lightMode => '浅色';

  @override
  String get darkMode => '深色';

  @override
  String get editorSetLight => '编辑器已设为浅色';

  @override
  String get editorSetDark => '编辑器已设为深色';

  @override
  String get storageAndBackup => '存储与备份';

  @override
  String get backupAndRestore => '备份与恢复';

  @override
  String get googleDrive => 'Google Drive';

  @override
  String get localStorage => '本地存储';

  @override
  String get calculating => '正在计算...';

  @override
  String storageUsed(String size) {
    return '已用 $size';
  }

  @override
  String get storageRefreshed => '本地存储已刷新';

  @override
  String get preferences => '偏好';

  @override
  String get hapticFeedback => '触感反馈';

  @override
  String get hapticsOn => '触感反馈已开启';

  @override
  String get hapticsOff => '触感反馈已关闭';

  @override
  String get exportFormat => '默认导出格式';

  @override
  String exportFormatSet(String format) {
    return '默认导出：$format';
  }

  @override
  String get autoSaveDrafts => '自动保存草稿';

  @override
  String get autoSaveOn => '已开启自动保存草稿';

  @override
  String get autoSaveOff => '已关闭自动保存草稿';

  @override
  String get appLanguage => '应用语言';

  @override
  String languageSet(String name) {
    return '语言：$name';
  }

  @override
  String get postmarkPremium => 'POSTMARK Premium';

  @override
  String get managePremium => '管理高级版';

  @override
  String get aboutAndSupport => '关于与支持';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get termsOfService => '服务条款';

  @override
  String get contactSupport => '联系支持';

  @override
  String get ratePostmark => '为 POSTMARK 评分';

  @override
  String get appVersionLabel => '应用版本';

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
  String get notConnected => '未连接';

  @override
  String get driveConnected => '已连接';

  @override
  String get connectDrive => '连接 Drive';

  @override
  String get disconnect => '断开连接';

  @override
  String get driveNowConnected => 'Google Drive 已连接';

  @override
  String get driveNowDisconnected => 'Google Drive 已断开';

  @override
  String get driveNotSetUp => '此版本暂不支持 Google Drive 备份。';

  @override
  String get driveOffline => '没有网络连接，请联网后重试。';

  @override
  String get driveFull => '你的 Google Drive 已满。';

  @override
  String get driveAccessLost => 'Google Drive 需要你的授权，请重新连接。';

  @override
  String get driveUnknown => 'Google Drive 出了点问题，请稍后重试。';

  @override
  String get appDataBackup => '应用数据备份';

  @override
  String get lastBackup => '上次备份';

  @override
  String get never => '从未';

  @override
  String get backupSize => '尺寸';

  @override
  String get backupStatus => '状态';

  @override
  String get notBackedUp => '未备份';

  @override
  String get backupSuccess => '成功';

  @override
  String get backUpNow => '立即备份';

  @override
  String get backingUp => '正在备份...';

  @override
  String backingUpPercent(String percent) {
    return '正在备份... $percent';
  }

  @override
  String get backupFailed => '失败';

  @override
  String get backupSaved => '备份已保存到 Google Drive';

  @override
  String backupSavedWithout(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '备份已保存，但有 $n 枚邮票因照片缺失未包含',
    );
    return '$_temp0';
  }

  @override
  String get connectDriveFirst => '请先连接 Google Drive 再备份';

  @override
  String get automaticBackup => '自动备份';

  @override
  String get automaticBackupOn => '自动备份已开启';

  @override
  String get automaticBackupOff => '自动备份已关闭';

  @override
  String get frequency => '频率';

  @override
  String get daily => '每天';

  @override
  String get weekly => '每周';

  @override
  String frequencySet(String name) {
    return '备份频率：$name';
  }

  @override
  String get previousBackups => '以往备份';

  @override
  String backupCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 个备份',
    );
    return '$_temp0';
  }

  @override
  String get noBackupsYet => '还没有备份。';

  @override
  String get backupActions => '备份操作';

  @override
  String get backupOptions => '备份选项';

  @override
  String get backupDeleted => '备份已删除';

  @override
  String get restoreBackup => '恢复备份';

  @override
  String get restoreBackupBody => '恢复此备份？你当前的收藏将被替换。';

  @override
  String get restoringBackup => '正在恢复邮票和收藏...';

  @override
  String get phoneFull => '这部手机的可用空间不足。';

  @override
  String get backupTooNew => '请更新 POSTMARK 以恢复此备份';

  @override
  String get backupDamaged => '此备份已损坏，无法恢复。你的收藏没有变化。';

  @override
  String get backupBusy => '请等待备份完成。';

  @override
  String get backupRestored => '收藏已成功恢复';

  @override
  String get closePremium => '关闭高级版';

  @override
  String get premiumHeadline => '让每个回忆\n都非凡。';

  @override
  String get premiumSubtitle => '解锁专属设计和更多创作自由。';

  @override
  String get benefitTemplates => '专属模板';

  @override
  String get benefitTemplatesNote => '完整的高级邮票库。';

  @override
  String get benefitDesigns => '进阶设计';

  @override
  String get benefitDesignsNote => '特别的边框与纹理。';

  @override
  String get benefitFreedom => '创作自由';

  @override
  String get benefitFreedomNote => '自定义尺寸与布局。';

  @override
  String get benefitExport => '高清导出';

  @override
  String get benefitExportNote => '更大、更清晰的邮票图片。';

  @override
  String get bestValue => '最划算';

  @override
  String get yearlyAccess => '按年自动续订';

  @override
  String get monthlyAccess => '按月自动续订';

  @override
  String get weeklyAccess => '按周自动续订';

  @override
  String get yearlyBilling => '通过 Google Play 每年自动扣款，可随时取消。';

  @override
  String get monthlyBilling => '通过 Google Play 每月自动扣款，可随时取消。';

  @override
  String get weeklyBilling => '通过 Google Play 每周自动扣款，可随时取消。';

  @override
  String openingBilling(String plan) {
    return '正在打开 Google Play 付款（$plan）';
  }

  @override
  String get checkingPurchases => '正在检查 Google Play 购买记录...';

  @override
  String get restorePurchases => '恢复购买';

  @override
  String get currentPlan => '当前方案';

  @override
  String get premiumWelcome => '欢迎使用 POSTMARK Premium';

  @override
  String get premiumRestored => '你的高级版已生效';

  @override
  String planChanged(String plan) {
    return '你的方案现在是$plan';
  }

  @override
  String get alreadyYourPlan => '这已是你的方案';

  @override
  String get haveCode => '有代码吗？';

  @override
  String get reviewCode => '代码';

  @override
  String get wrongCode => '代码不正确。请检查后重试。';

  @override
  String get reviewAccessOn => 'Premium 已开启（审核访问）';

  @override
  String get turnOff => '关闭';

  @override
  String get reviewAccessOff => '审核访问已关闭';

  @override
  String get noPurchasesFound => '没有找到购买记录';

  @override
  String get purchasePending => '付款处理中，到账后即可解锁高级版。';

  @override
  String get purchaseFailed => '购买未完成，你可以重试。';

  @override
  String get storeUnavailable => 'Google Play 暂时不可用，请稍后重试。';

  @override
  String get terms => '条款';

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
    return '$name（副本）';
  }

  @override
  String get newAlbumTag => '新';

  @override
  String get albumTagFallback => '相册';

  @override
  String sliderValue(String label, String value) {
    return '$label $value';
  }

  @override
  String get albumRecent => '最近';

  @override
  String get albumCamera => '相机';

  @override
  String get albumFavourites => '喜爱';

  @override
  String get albumDownloads => '下载';

  @override
  String get photoNotOpened => '无法打开这张照片，请换一张。';

  @override
  String get noRoomForPhoto => '空间不足，无法添加这张照片。请释放空间后重试。';

  @override
  String get continueDraft => '继续编辑草稿？';

  @override
  String get draftOrNew => '你有一枚未完成的邮票。开始新的会将它删除。';

  @override
  String get draftOrEdit => '你有一枚未完成的邮票。编辑这一枚会将它删除。';

  @override
  String get draftOrStartOver => '这枚邮票有未保存的更改。重新开始会将其删除。';

  @override
  String get startNew => '开始新的';

  @override
  String get editThisOne => '编辑这一枚';

  @override
  String get startOver => '重新开始';

  @override
  String get draftNotSaved => '无法保存草稿。请释放空间后重试。';

  @override
  String get effectVivid => '鲜艳';

  @override
  String get effectCinema => '电影';

  @override
  String get effectCoolMist => '冷雾';

  @override
  String get effectRose => '玫瑰';

  @override
  String get effectSepia => '棕褐';

  @override
  String get effectDusk => '暮色';

  @override
  String get saveChangesTitle => '保存更改？';

  @override
  String get saveChangesBody => '它们尚未存为草稿。';

  @override
  String get discard => '放弃';

  @override
  String get madeWithPostmark => '由 POSTMARK 制作';

  @override
  String get preparingImage => '正在准备你的邮票…';

  @override
  String get galleryRefused => '要保存邮票，请在手机设置中允许 POSTMARK 添加照片。';

  @override
  String get noRoomForStamp => '空间不足，无法保存这枚邮票。请释放空间后重试。';

  @override
  String get imageNotMade => '无法生成这张图片，请重试。';

  @override
  String get bookView => '书本视图';

  @override
  String get previousPage => '上一页';

  @override
  String get nextPage => '下一页';

  @override
  String openingOf(String n, String total) {
    return '$n / $total';
  }

  @override
  String openingLabel(String n, String total) {
    return '第 $n 页，共 $total 页';
  }

  @override
  String bookPage(String n) {
    return '第 $n 页';
  }

  @override
  String get titlePage => '扉页';

  @override
  String bookImprint(String stamps, String years) {
    return '$stamps · $years';
  }

  @override
  String yearRange(String from, String to) {
    return '$from–$to';
  }

  @override
  String get styleArtistic => '艺术';

  @override
  String get styleMemories => '回忆';

  @override
  String get styleCute => '可爱';

  @override
  String get styleSpecialMoments => '特别时刻';

  @override
  String get styleNature => '自然';

  @override
  String get styleDecorative => '装饰';

  @override
  String get styleModern => '现代';

  @override
  String get styleWarm => '温暖';

  @override
  String get styleEditorial => '杂志风';

  @override
  String get styleClean => '清爽';

  @override
  String get shapeRectangular => '矩形';

  @override
  String get orientationVertical => '纵向';

  @override
  String get orientationHorizontal => '横向';

  @override
  String get layoutFramed => '带框';

  @override
  String get layoutFullFrame => '满幅';

  @override
  String get layoutDoubleFrame => '双框';

  @override
  String get borderPerforated => '齿孔';

  @override
  String get featureBorder => '齿孔边缘';

  @override
  String get featurePostmark => '邮戳装饰';

  @override
  String get featureDate => '自定义日期';

  @override
  String get featureText => '可编辑文字';

  @override
  String get featurePhoto => '可替换照片';

  @override
  String get featureSerif => '衬线标题';

  @override
  String get featureTravelType => '旅行字体';

  @override
  String get featureAtelierType => '工坊字体';

  @override
  String get sortPopular => '热门';

  @override
  String get sortRecentlyAdded => '最近添加';

  @override
  String templateCollection(String category) {
    return '$category合集';
  }

  @override
  String get aboutSundayMemories => '温暖的周末清晨、洒满阳光的咖啡桌，以及安静隽永的边框。';

  @override
  String get aboutSomewhereBeautiful => '献给你永远不想忘记的地方、旅程和瞬间。';

  @override
  String get aboutLittleBlooms => '新鲜花枝与柔和光线，轻轻压在纸页上。';

  @override
  String get aboutModernMoments => '利落的线条与开阔的留白，留给你喜爱的日常。';

  @override
  String get aboutDearSummer => '漫长的白昼、带盐味的头发，还有让日子闪光的朋友。';

  @override
  String get aboutGoldenHour => '柔和的暮光，配上纤细的线条与画廊般的比例。';

  @override
  String get aboutPressedLinen => '柔软亚麻上的静谧绿意，献给缓慢而简单的日子。';

  @override
  String get aboutEveningToast => '烛光下的餐桌与举起的酒杯，留存到往后多年。';

  @override
  String get aboutWildflowerPost => '漫步高高的草丛，带着爱意寄回家。';

  @override
  String get aboutSomewhereNew => '清新的山间空气、开阔的公路，以及为下次旅行准备的清晰邮戳。';

  @override
  String get aboutVintageAir => '航空邮件黄金年代里被阳光晒淡的色调。';

  @override
  String get aboutCoastalPost => '明亮的台阶、湛蓝的海水，和一张来自海边的明信片。';

  @override
  String get aboutBotanical => '一页压花，献给花园、集市与花束。';

  @override
  String get aboutCleanFrame => '只有你的照片、一条细线和充足的留白。';

  @override
  String get aboutAtelier => '画廊色调与温暖纸张，衬托你最动人的照片。';

  @override
  String get aboutKeepsake => '献给那些明年仍会聊起的夜晚。';

  @override
  String get linkUnavailable => '此版本暂不可用。';

  @override
  String get linkNotOpened => '无法打开此页面，请重试。';

  @override
  String supportAddress(String address) {
    return '请写信至 $address';
  }
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get appTitle => 'Postmark';

  @override
  String get brandName => 'POSTMARK';

  @override
  String get cancel => '取消';

  @override
  String get save => '儲存';

  @override
  String get close => '關閉';

  @override
  String get back => '返回';

  @override
  String get premium => '進階版';

  @override
  String get navHome => '首頁';

  @override
  String get navExplore => '探索';

  @override
  String get navCreate => '製作';

  @override
  String get navCollection => '收藏';

  @override
  String get navSettings => '設定';

  @override
  String get createNewStamp => '製作新郵票';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get skip => '略過';

  @override
  String get continueLabel => '繼續';

  @override
  String get getStarted => '開始使用';

  @override
  String get tagline => '讓每一刻都值得紀念。';

  @override
  String get preparingMemories => '正在準備你的回憶';

  @override
  String onboardingStep(int step, int total) {
    return '第 $step 頁，共 $total 頁';
  }

  @override
  String get onboarding1Title => '你的照片，\n化作一枚郵票。';

  @override
  String get onboarding1Body => '把喜歡的瞬間變成精美的小紀念。用屬於你的風格製作專屬郵票。';

  @override
  String get onboarding2Title => '微小的瞬間，\n美好地珍藏。';

  @override
  String get onboarding2Body => '建立自己的相簿，整理喜歡的郵票，累積一份值得保留的回憶。';

  @override
  String get onboarding3Title => '你的回憶，\n永遠屬於你。';

  @override
  String get onboarding3Body => '郵票儲存在你的裝置上。可將收藏備份到 Google 雲端硬碟，需要時隨時還原。';

  @override
  String get travelCollection => '旅行收藏';

  @override
  String get momentsAndPlaces => '瞬間與地點';

  @override
  String memoriesCount(String n) {
    return '$n 個回憶';
  }

  @override
  String get travels => '旅程';

  @override
  String get family => '家人';

  @override
  String get moments => '瞬間';

  @override
  String get privateAlbum => '私人相簿';

  @override
  String get onDevice => '在裝置上';

  @override
  String get backup => '備份';

  @override
  String get restore => '還原';

  @override
  String get storedOnDevice => '儲存在你的裝置上，由你決定何時備份。';

  @override
  String get yourMemoryStudio => '你的回憶工作室';

  @override
  String get homeTitle => '製作值得紀念的作品。';

  @override
  String get homeSubtitle => '把喜歡的照片變成可收藏的郵票。';

  @override
  String get nextMemoryAwaits => '下一個回憶在等你。';

  @override
  String get createStamp => '製作郵票';

  @override
  String get exploreTemplates => '瀏覽範本';

  @override
  String get findYourStyle => '找到你的風格';

  @override
  String get seeAll => '查看全部';

  @override
  String get viewAll => '顯示全部';

  @override
  String get yourCollection => '你的收藏';

  @override
  String get memoriesWillLiveHere => '你的回憶會住在這裡。';

  @override
  String get createCollection => '建立收藏';

  @override
  String get styleVintage => '復古';

  @override
  String get styleTravel => '旅行';

  @override
  String get styleFloral => '花卉';

  @override
  String get styleMinimal => '簡約';

  @override
  String albumCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 本相簿',
    );
    return '$_temp0';
  }

  @override
  String stampCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 枚郵票',
    );
    return '$_temp0';
  }

  @override
  String unsortedStampCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 枚未整理的郵票',
    );
    return '$_temp0';
  }

  @override
  String albumsAndStamps(String albums, String stamps) {
    return '$albums · $stamps';
  }

  @override
  String get stampLibrary => '郵票庫';

  @override
  String get exploreTitle => '找到你的風格。';

  @override
  String get exploreSubtitle => '為每個小小回憶準備的精美設計。';

  @override
  String get searchTemplatesHint => '搜尋風格、主題...';

  @override
  String get searchTemplatesLabel => '搜尋郵票風格和主題';

  @override
  String get clearSearch => '清除搜尋';

  @override
  String get filterAll => '全部';

  @override
  String get free => '免費';

  @override
  String get filter => '篩選';

  @override
  String get editorsPick => '編輯精選';

  @override
  String get editorsPickTitle => '世界各地的一小片';

  @override
  String get editorsPickBody => '以旅行為靈感的精美系列。';

  @override
  String get exploreCollection => '瀏覽系列';

  @override
  String get exploreDesigns => '瀏覽設計';

  @override
  String get noStampsFound => '找不到郵票。';

  @override
  String get noStampsFoundBody => '換個關鍵字，或看看其他風格。';

  @override
  String get freshlyAdded => '最新加入';

  @override
  String get freshlyAddedBody => '為下一個回憶準備的新設計。';

  @override
  String get newLabel => '新';

  @override
  String get filterAndSort => '篩選與排序';

  @override
  String get format => '版式';

  @override
  String get style => '風格';

  @override
  String get sortBy => '排序方式';

  @override
  String get clearAll => '全部清除';

  @override
  String get apply => '套用';

  @override
  String get template => '範本';

  @override
  String get addToFavourites => '加入最愛';

  @override
  String get removeFromFavourites => '移出最愛';

  @override
  String get savedToFavourites => '已加入最愛';

  @override
  String get removedFromFavourites => '已移出最愛';

  @override
  String get shareTemplatePreview => '分享範本預覽';

  @override
  String get designPreview => '設計預覽';

  @override
  String get original => '原版';

  @override
  String get alternate => '替代';

  @override
  String get photoWillReplace => '你的照片會取代範例圖片。';

  @override
  String get specifications => '規格';

  @override
  String get specOrientation => '方向';

  @override
  String get specShape => '形狀';

  @override
  String get specPhotoLayout => '照片版面';

  @override
  String get specDesignStyle => '設計風格';

  @override
  String get specBorder => '邊緣';

  @override
  String get whatsIncluded => '包含內容';

  @override
  String get youMightAlsoLike => '你可能也喜歡';

  @override
  String get unlockPremium => '解鎖進階版';

  @override
  String get useThisTemplate => '使用此範本';

  @override
  String get exploreFreeTemplates => '瀏覽免費範本';

  @override
  String get postmarkStudio => 'Postmark Studio';

  @override
  String get unlockAllDesigns => '解鎖所有郵票設計';

  @override
  String get unlockAllDesignsBody => '無限使用所有收藏範本、特色邊緣和精選旅行系列。';

  @override
  String get unlockAndUse => '解鎖並使用此範本';

  @override
  String get planYearly => '每年';

  @override
  String get planMonthly => '每月';

  @override
  String get planWeekly => '每週';

  @override
  String pricePerYear(String price) {
    return '$price / 年';
  }

  @override
  String pricePerMonth(String price) {
    return '$price / 月';
  }

  @override
  String pricePerWeek(String price) {
    return '$price / 週';
  }

  @override
  String designCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 款設計',
    );
    return '$_temp0';
  }

  @override
  String get newStamp => '新郵票';

  @override
  String get chooseYourPhoto => '選擇你的照片。';

  @override
  String get chooseYourPhotoBody => '選一個你想變成郵票的瞬間。';

  @override
  String get yourSelectedTemplate => '你選的範本';

  @override
  String get change => '更改';

  @override
  String get chooseFromGallery => '從圖庫選擇';

  @override
  String get selectFromPhotos => '從你的照片中選擇';

  @override
  String get takeAPhoto => '拍照';

  @override
  String get captureNewMoment => '捕捉新的瞬間';

  @override
  String get recentPhotos => '最近的照片';

  @override
  String get recent => '最近';

  @override
  String get albums => '相簿';

  @override
  String get photos => '照片';

  @override
  String get screenshots => '螢幕截圖';

  @override
  String get noPhotosYet => '還沒有照片。';

  @override
  String get noPhotosYetBody => '從裝置選擇照片，或捕捉新的瞬間。';

  @override
  String get selectedPhoto => '已選照片';

  @override
  String get removeSelectedPhoto => '移除已選照片';

  @override
  String get photoStaysOnDevice => '照片只留在你的裝置上。';

  @override
  String get photoAlbums => '照片相簿';

  @override
  String get chooseMorePhotos => '選擇更多照片';

  @override
  String photoSize(String width, String height, String format) {
    return '$width × $height · $format';
  }

  @override
  String photoCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 張照片',
    );
    return '$_temp0';
  }

  @override
  String photoTile(int n) {
    return '照片 $n';
  }

  @override
  String get closeCamera => '關閉相機';

  @override
  String get flash => '閃光燈';

  @override
  String get auto => '自動';

  @override
  String get on => '開';

  @override
  String get off => '關';

  @override
  String get toggleGrid => '顯示或隱藏格線';

  @override
  String get moreCameraOptions => '更多相機選項';

  @override
  String get timer => '計時器';

  @override
  String get grid => '格線';

  @override
  String get aspectRatio => '長寬比';

  @override
  String get cameraSettings => '相機設定';

  @override
  String get cameraAccessNeeded => '需要相機權限';

  @override
  String get cameraAccessNeededBody => '請允許使用相機，為郵票拍一張照片。';

  @override
  String get tryAgain => '重試';

  @override
  String get useGallery => '使用圖庫';

  @override
  String get openPhotoSelection => '開啟照片選擇';

  @override
  String get capturePhoto => '拍攝照片';

  @override
  String get switchCamera => '切換前後鏡頭';

  @override
  String get photoMode => '照片';

  @override
  String get portraitMode => '人像';

  @override
  String get cameraFailed => '無法拍照，請再試一次。';

  @override
  String labelValue(String label, String value) {
    return '$label: $value';
  }

  @override
  String get retake => '重拍';

  @override
  String get editPhoto => '編輯照片';

  @override
  String get replace => '替換';

  @override
  String get replacePhoto => '替換照片';

  @override
  String get takeNewPhoto => '拍一張新照片';

  @override
  String get stampShape => '郵票形狀';

  @override
  String get stampSize => '郵票尺寸';

  @override
  String get shapePortrait => '直式';

  @override
  String get shapeLandscape => '橫式';

  @override
  String get shapeSquare => '方形';

  @override
  String get shapeCircle => '圓形';

  @override
  String get sizeSmall => '小';

  @override
  String get sizeMedium => '中';

  @override
  String get sizeLarge => '大';

  @override
  String sizeInMm(String width, String height) {
    return '$width×$height 公釐';
  }

  @override
  String get chooseAStyle => '選擇風格';

  @override
  String get seeAllTitle => '查看全部';

  @override
  String get continueToEditor => '前往編輯器';

  @override
  String get reset => '重設';

  @override
  String get crop => '裁切';

  @override
  String get rotate => '旋轉';

  @override
  String get flip => '翻轉';

  @override
  String get brightness => '亮度';

  @override
  String get contrast => '對比';

  @override
  String get saturation => '飽和度';

  @override
  String timerSeconds(int n) {
    return '$n 秒';
  }

  @override
  String get stampSetup => '郵票設定';

  @override
  String get makeItYours => '打造你的專屬';

  @override
  String get shapeYourStamp => '塑造你的郵票。';

  @override
  String get shapeYourStampBody => '選擇一種版式，賦予回憶獨特的個性。';

  @override
  String get livePreview => '即時預覽';

  @override
  String get chooseYourShape => '選擇形狀';

  @override
  String get selectYourSize => '選擇尺寸';

  @override
  String get customSize => '自訂尺寸';

  @override
  String get sizeSmallHint => '小巧';

  @override
  String get sizeMediumHint => '推薦';

  @override
  String get sizeLargeHint => '更多細節';

  @override
  String get photoFraming => '照片取景';

  @override
  String get adjustPhoto => '調整照片';

  @override
  String get adjustPhotoHint => '拖曳或雙指縮放照片來定位';

  @override
  String get done => '完成';

  @override
  String get fillFrame => '填滿邊框';

  @override
  String get fillFrameHint => '滿版到邊';

  @override
  String get fitPhoto => '符合照片';

  @override
  String get fitPhotoHint => '完整圖片';

  @override
  String get detailShape => '形狀';

  @override
  String get detailSize => '尺寸';

  @override
  String get detailRatio => '比例';

  @override
  String get detailExport => '匯出';

  @override
  String get printAndWeb => '列印與網頁';

  @override
  String get templateDefaultsRestored => '已還原範本預設值';

  @override
  String get premiumCustomDimensions => '進階版自訂尺寸';

  @override
  String get customStampSize => '自訂郵票尺寸';

  @override
  String get lockRatio => '鎖定比例';

  @override
  String get width => '寬';

  @override
  String get height => '高';

  @override
  String recommendedRange(String min, String max, String unit) {
    return '建議範圍：$min – $max $unit。';
  }

  @override
  String widthOutOfRange(String min, String max, String unit) {
    return '寬度須為 $min – $max $unit。';
  }

  @override
  String heightOutOfRange(String min, String max, String unit) {
    return '高度須為 $min – $max $unit。';
  }

  @override
  String get applySize => '套用尺寸';

  @override
  String get customSizeApplied => '已套用自訂尺寸';

  @override
  String get editor => '編輯器';

  @override
  String get closeEditor => '關閉編輯器';

  @override
  String get undo => '復原上次編輯';

  @override
  String get redo => '重做編輯';

  @override
  String get lightWorkspace => '淺色工作區';

  @override
  String get darkWorkspace => '深色工作區';

  @override
  String get moreEditorOptions => '更多編輯選項';

  @override
  String get zoomIn => '放大';

  @override
  String get zoomOut => '縮小';

  @override
  String get fit => '符合';

  @override
  String get layers => '圖層';

  @override
  String get showGuides => '顯示參考線';

  @override
  String get hideGuides => '隱藏參考線';

  @override
  String get resetDesign => '重設設計';

  @override
  String get saveDraft => '儲存草稿';

  @override
  String get saveDraftMenu => '儲存草稿';

  @override
  String get draftSaved => '草稿已儲存到裝置';

  @override
  String get selectPhotoLayer => '選擇照片圖層';

  @override
  String get selectCaptionLayer => '編輯標題文字';

  @override
  String get editCaption => '編輯標題';

  @override
  String get toolPhoto => '照片';

  @override
  String get toolFrame => '邊框';

  @override
  String get toolBorder => '邊緣';

  @override
  String get toolBackground => '背景';

  @override
  String get toolText => '文字';

  @override
  String get toolElements => '元素';

  @override
  String get toolEffects => '效果';

  @override
  String get toolLayout => '版面';

  @override
  String get photoAdjustments => '照片調整';

  @override
  String get restoreOriginal => '還原原圖';

  @override
  String get photoRestored => '照片已還原';

  @override
  String get flipHorizontal => '水平翻轉';

  @override
  String get flipVertical => '垂直翻轉';

  @override
  String get warmth => '色溫';

  @override
  String get stampFrame => '郵票邊框';

  @override
  String get frameClassic => '經典';

  @override
  String get frameMinimal => '簡約';

  @override
  String get frameDouble => '雙線';

  @override
  String get frameOrnate => '華麗';

  @override
  String get perforatedBorder => '齒孔邊緣';

  @override
  String get edgeStyle => '邊緣樣式';

  @override
  String get edgeClassic => '經典齒孔';

  @override
  String get edgeFine => '細齒孔';

  @override
  String get edgeScalloped => '波浪';

  @override
  String get edgeStraight => '直邊';

  @override
  String get stampPaperColour => '郵票紙張顏色';

  @override
  String get artworkOnly => '僅圖案';

  @override
  String get paperWhite => '白色紙';

  @override
  String get paperIvory => '暖象牙色紙';

  @override
  String get paperBlush => '淺粉色紙';

  @override
  String get paperPeach => '暖桃色紙';

  @override
  String get paperSage => '柔和灰綠紙';

  @override
  String get paperButter => '奶油黃色紙';

  @override
  String get typographyCaptions => '字型與標題';

  @override
  String get cycleCaption => '切換標題';

  @override
  String get fontSerif => 'Instrument Serif';

  @override
  String get fontSans => 'Manrope';

  @override
  String get fontItalic => '編輯風斜體';

  @override
  String get postalDetails => '郵政細節與貼紙';

  @override
  String get tapToToggle => '點一下切換';

  @override
  String get postmarkSeal => '郵戳';

  @override
  String get destinationBadge => '目的地徽章';

  @override
  String get botanicalPack => '植物組合';

  @override
  String get photoEffects => '照片效果';

  @override
  String get photoOnly => '僅照片';

  @override
  String get effectNatural => '自然';

  @override
  String get effectWarm => '暖色底片';

  @override
  String get effectVintage => '柔和復古';

  @override
  String get effectMatte => '霧面';

  @override
  String get effectBw => '黑白';

  @override
  String get compositionLayout => '構圖版面';

  @override
  String get preservesPhoto => '保留照片';

  @override
  String get layoutClassic => '經典郵票';

  @override
  String get layoutFull => '整幅照片';

  @override
  String get layoutEditorial => '雜誌風';

  @override
  String get stampLayers => '郵票圖層';

  @override
  String get layerPostmark => '郵戳裝飾';

  @override
  String get layerTitle => '標題與日期';

  @override
  String get layerFrame => '內框';

  @override
  String get layerPhoto => '主照片';

  @override
  String get layerPaper => '紙張背景';

  @override
  String showLayer(String name) {
    return '顯示$name';
  }

  @override
  String hideLayer(String name) {
    return '隱藏$name';
  }

  @override
  String styleCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 種風格',
    );
    return '$_temp0';
  }

  @override
  String get saveStamp => '儲存郵票';

  @override
  String get saving => '正在儲存...';

  @override
  String get stampName => '郵票名稱';

  @override
  String get stampNameHint => '為郵票取個名字';

  @override
  String get clearStampName => '清除郵票名稱';

  @override
  String get date => '日期';

  @override
  String get location => '地點';

  @override
  String get addLocation => '新增地點';

  @override
  String get saveToCollection => '儲存到收藏';

  @override
  String get newCollection => '新收藏';

  @override
  String get collectionName => '收藏名稱';

  @override
  String get collectionNameHint => '例如：2026 年夏天';

  @override
  String get createCollectionButton => '建立收藏';

  @override
  String get untitledStamp => '未命名郵票';

  @override
  String createdNamed(String name) {
    return '已建立「$name」';
  }

  @override
  String savedTo(String name) {
    return '已儲存到 $name';
  }

  @override
  String get stampSavedLocally => '郵票已儲存到裝置';

  @override
  String get stampNotSaved => '無法儲存郵票，請再試一次。';

  @override
  String get collectionNotCreated => '無法建立收藏，請再試一次。';

  @override
  String get myCollections => '我的收藏';

  @override
  String get createNewCollection => '建立新收藏';

  @override
  String get searchCollections => '搜尋收藏';

  @override
  String get gridView => '格狀檢視';

  @override
  String get listView => '清單檢視';

  @override
  String get sortCollections => '收藏排序';

  @override
  String get sortRecent => '最近';

  @override
  String get sortRecentLong => '最近更新';

  @override
  String get sortNewest => '最新';

  @override
  String get sortAlphabetical => '依字母順序';

  @override
  String get sortAlphabeticalShort => 'A–Z';

  @override
  String get noAlbumsTitle => '給回憶一個家。';

  @override
  String get noAlbumsBody => '把喜歡的郵票歸入個人相簿。';

  @override
  String noAlbumsMatch(String text) {
    return '沒有符合「$text」的收藏。';
  }

  @override
  String get unsorted => '未整理';

  @override
  String get unsortedBody => '等待歸入相簿';

  @override
  String get organize => '整理';

  @override
  String collectionOptions(String name) {
    return '收藏 $name 的選項';
  }

  @override
  String get favourited => '已加最愛';

  @override
  String get rename => '重新命名';

  @override
  String get changeCover => '更換封面';

  @override
  String get favourite => '加入最愛';

  @override
  String get removeFavourite => '取消最愛';

  @override
  String get deleteAlbum => '刪除相簿';

  @override
  String addedToFavourites(String name) {
    return '已將「$name」加入最愛';
  }

  @override
  String renamedTo(String name) {
    return '已重新命名為「$name」';
  }

  @override
  String updatedCover(String name) {
    return '已更新「$name」的封面';
  }

  @override
  String get newCollectionTitle => '新收藏';

  @override
  String get renameCollection => '重新命名收藏';

  @override
  String get saveName => '儲存名稱';

  @override
  String get albumName => '相簿名稱';

  @override
  String get albumNameHint => '例如：夏日明信片';

  @override
  String get coverPalette => '封面配色';

  @override
  String get tintBlush => '粉色調';

  @override
  String get tintSage => '灰綠色調';

  @override
  String get tintButter => '奶油色調';

  @override
  String get tintPaper => '紙張色調';

  @override
  String get untitledAlbum => '未命名相簿';

  @override
  String get changeCoverTitle => '更換封面';

  @override
  String get giveAlbumName => '為相簿取個名字';

  @override
  String get coverStyle => '封面樣式';

  @override
  String get useYourOwnPhoto => '使用自己的照片';

  @override
  String get addDescription => '新增說明（選填）';

  @override
  String get descriptionHint => '關於此相簿的選填備註';

  @override
  String get coverFromGallery => '從圖庫選擇照片';

  @override
  String get coverCycle => '切換內建封面';

  @override
  String get coverPhotoUpdated => '封面照片已更新';

  @override
  String get albumNotSaved => '無法儲存變更，請再試一次。';

  @override
  String get coverClassic => '經典';

  @override
  String get coverTravel => '旅行';

  @override
  String get coverMinimal => '簡約';

  @override
  String get coverFloral => '花卉';

  @override
  String get coverArtistic => '藝術';

  @override
  String get coverVintage => '復古';

  @override
  String get justNow => '剛剛';

  @override
  String minutesAgo(int n) {
    return '$n 分鐘前';
  }

  @override
  String hoursAgo(int n) {
    return '$n 小時前';
  }

  @override
  String daysAgo(int n) {
    return '$n 天前';
  }

  @override
  String weeksAgo(int n) {
    return '$n 週前';
  }

  @override
  String monthsAgo(int n) {
    return '$n 個月前';
  }

  @override
  String yearsAgo(int n) {
    return '$n 年前';
  }

  @override
  String albumDeleted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '相簿已刪除 · $n 枚郵票移至未整理',
      zero: '相簿已刪除',
    );
    return '$_temp0';
  }

  @override
  String get collectionMenu => '收藏選項';

  @override
  String get editCollection => '編輯收藏';

  @override
  String get renameCollectionTitle => '重新命名收藏';

  @override
  String get deleteCollection => '刪除收藏';

  @override
  String get collectionCoverUpdated => '收藏封面已更新';

  @override
  String get albumDeletedKept => '相簿已刪除 · 郵票仍在庫中';

  @override
  String get stampsHeading => '郵票';

  @override
  String get sortStamps => '郵票排序';

  @override
  String get sortOldest => '最舊';

  @override
  String get sortName => '名稱';

  @override
  String get nothingCollected => '還沒有任何收藏。';

  @override
  String get addStamp => '新增郵票';

  @override
  String stampOptions(String name) {
    return '$name 的選項';
  }

  @override
  String get edit => '編輯';

  @override
  String get moveToAnother => '移到其他收藏';

  @override
  String get moveToCollectionMenu => '移到收藏';

  @override
  String get moveToCollection => '移到收藏';

  @override
  String get duplicate => '複製';

  @override
  String get removeFromCollection => '從收藏中移除';

  @override
  String get deleteStamp => '刪除郵票';

  @override
  String get delete => '刪除';

  @override
  String get deleteAlbumTitle => '刪除相簿？';

  @override
  String deleteAlbumBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '其中的 $n 枚郵票不會被刪除，將移至未整理。',
      zero: '此相簿中沒有郵票。',
    );
    return '$_temp0';
  }

  @override
  String get deleteStampTitle => '刪除郵票？';

  @override
  String get deleteStampBody => '這枚郵票將從庫中永久刪除。';

  @override
  String get removeStampBody => '這枚郵票將從庫中永久移除。';

  @override
  String duplicated(String name) {
    return '已複製「$name」';
  }

  @override
  String removedFromAlbum(String name) {
    return '已將「$name」移出相簿 · 郵票已保留';
  }

  @override
  String deletedNamed(String name) {
    return '已刪除「$name」';
  }

  @override
  String get stampDeleted => '郵票已刪除';

  @override
  String movedTo(String name) {
    return '已移到 $name';
  }

  @override
  String get renameStamp => '重新命名郵票';

  @override
  String get toggleFavourite => '切換最愛';

  @override
  String get stampAddedToFavourites => '已新增到最愛';

  @override
  String get moreOptionsMenu => '更多選項';

  @override
  String get openFullScreen => '全螢幕預覽郵票';

  @override
  String get closeFullScreen => '關閉全螢幕預覽';

  @override
  String get zoomStamp => '放大郵票';

  @override
  String get share => '分享';

  @override
  String get shareStamp => '分享郵票';

  @override
  String get instagramStory => 'Instagram 限時動態';

  @override
  String get instagramPost => 'Instagram 貼文';

  @override
  String get moreApps => '更多應用程式';

  @override
  String get removeLabel => '移除 POSTMARK 標記';

  @override
  String get savedToGallery => '已儲存到裝置圖庫';

  @override
  String get imageUnavailable => '圖片檔案無法使用';

  @override
  String get settingsTitle => '設定';

  @override
  String get appearance => '外觀';

  @override
  String get accentColour => '強調色';

  @override
  String get accentCoral => '暖珊瑚';

  @override
  String get accentLavender => '薰衣草';

  @override
  String get accentSage => '鼠尾草';

  @override
  String get accentButter => '奶油';

  @override
  String get accentRose => '玫瑰';

  @override
  String get accentTeal => '藍綠';

  @override
  String themeApplied(String name) {
    return '已套用$name主題';
  }

  @override
  String get editorAppearance => '編輯器外觀';

  @override
  String get editorAppearanceNote => '僅適用於郵票編輯器';

  @override
  String get lightMode => '淺色';

  @override
  String get darkMode => '深色';

  @override
  String get editorSetLight => '編輯器已設為淺色';

  @override
  String get editorSetDark => '編輯器已設為深色';

  @override
  String get storageAndBackup => '儲存空間與備份';

  @override
  String get backupAndRestore => '備份與還原';

  @override
  String get googleDrive => 'Google 雲端硬碟';

  @override
  String get localStorage => '本機儲存空間';

  @override
  String get calculating => '正在計算...';

  @override
  String storageUsed(String size) {
    return '已使用 $size';
  }

  @override
  String get storageRefreshed => '本機儲存空間已更新';

  @override
  String get preferences => '偏好設定';

  @override
  String get hapticFeedback => '觸覺回饋';

  @override
  String get hapticsOn => '觸覺回饋已開啟';

  @override
  String get hapticsOff => '觸覺回饋已關閉';

  @override
  String get exportFormat => '預設匯出格式';

  @override
  String exportFormatSet(String format) {
    return '預設匯出：$format';
  }

  @override
  String get autoSaveDrafts => '自動儲存草稿';

  @override
  String get autoSaveOn => '已開啟自動儲存草稿';

  @override
  String get autoSaveOff => '已關閉自動儲存草稿';

  @override
  String get appLanguage => '應用程式語言';

  @override
  String languageSet(String name) {
    return '語言：$name';
  }

  @override
  String get postmarkPremium => 'POSTMARK Premium';

  @override
  String get managePremium => '管理進階版';

  @override
  String get aboutAndSupport => '關於與支援';

  @override
  String get privacyPolicy => '隱私權政策';

  @override
  String get termsOfService => '服務條款';

  @override
  String get contactSupport => '聯絡支援';

  @override
  String get ratePostmark => '為 POSTMARK 評分';

  @override
  String get appVersionLabel => '應用程式版本';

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
  String get notConnected => '未連結';

  @override
  String get driveConnected => '已連結';

  @override
  String get connectDrive => '連結雲端硬碟';

  @override
  String get disconnect => '中斷連結';

  @override
  String get driveNowConnected => 'Google 雲端硬碟已連結';

  @override
  String get driveNowDisconnected => 'Google 雲端硬碟已中斷連結';

  @override
  String get driveNotSetUp => '此版本尚不支援 Google 雲端硬碟備份。';

  @override
  String get driveOffline => '沒有網路連線，請連線後再試。';

  @override
  String get driveFull => '你的 Google 雲端硬碟已滿。';

  @override
  String get driveAccessLost => 'Google 雲端硬碟需要你的授權，請重新連結。';

  @override
  String get driveUnknown => 'Google 雲端硬碟發生問題，請稍後再試。';

  @override
  String get appDataBackup => '應用程式資料備份';

  @override
  String get lastBackup => '上次備份';

  @override
  String get never => '從未';

  @override
  String get backupSize => '尺寸';

  @override
  String get backupStatus => '狀態';

  @override
  String get notBackedUp => '未備份';

  @override
  String get backupSuccess => '成功';

  @override
  String get backUpNow => '立即備份';

  @override
  String get backingUp => '正在備份...';

  @override
  String backingUpPercent(String percent) {
    return '正在備份... $percent';
  }

  @override
  String get backupFailed => '失敗';

  @override
  String get backupSaved => '備份已儲存到 Google 雲端硬碟';

  @override
  String backupSavedWithout(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '備份已儲存，但有 $n 枚郵票因照片遺失未包含',
    );
    return '$_temp0';
  }

  @override
  String get connectDriveFirst => '請先連結 Google 雲端硬碟再備份';

  @override
  String get automaticBackup => '自動備份';

  @override
  String get automaticBackupOn => '自動備份已開啟';

  @override
  String get automaticBackupOff => '自動備份已關閉';

  @override
  String get frequency => '頻率';

  @override
  String get daily => '每天';

  @override
  String get weekly => '每週';

  @override
  String frequencySet(String name) {
    return '備份頻率：$name';
  }

  @override
  String get previousBackups => '先前的備份';

  @override
  String backupCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 個備份',
    );
    return '$_temp0';
  }

  @override
  String get noBackupsYet => '還沒有備份。';

  @override
  String get backupActions => '備份動作';

  @override
  String get backupOptions => '備份選項';

  @override
  String get backupDeleted => '備份已刪除';

  @override
  String get restoreBackup => '還原備份';

  @override
  String get restoreBackupBody => '還原此備份？你目前的收藏將被取代。';

  @override
  String get restoringBackup => '正在還原郵票和收藏...';

  @override
  String get phoneFull => '這支手機的可用空間不足。';

  @override
  String get backupTooNew => '請更新 POSTMARK 以還原此備份';

  @override
  String get backupDamaged => '此備份已損壞，無法還原。你的收藏沒有變動。';

  @override
  String get backupBusy => '請等候備份完成。';

  @override
  String get backupRestored => '收藏已成功還原';

  @override
  String get closePremium => '關閉進階版';

  @override
  String get premiumHeadline => '讓每個回憶\n都非凡。';

  @override
  String get premiumSubtitle => '解鎖專屬設計和更多創作自由。';

  @override
  String get benefitTemplates => '專屬範本';

  @override
  String get benefitTemplatesNote => '完整的進階郵票庫。';

  @override
  String get benefitDesigns => '進階設計';

  @override
  String get benefitDesignsNote => '特別的邊框與紋理。';

  @override
  String get benefitFreedom => '創作自由';

  @override
  String get benefitFreedomNote => '自訂尺寸與版面。';

  @override
  String get benefitExport => '高解析匯出';

  @override
  String get benefitExportNote => '更大、更清晰的郵票圖片。';

  @override
  String get bestValue => '最划算';

  @override
  String get yearlyAccess => '每年自動續訂';

  @override
  String get monthlyAccess => '每月自動續訂';

  @override
  String get weeklyAccess => '每週自動續訂';

  @override
  String get yearlyBilling => '透過 Google Play 每年自動扣款，可隨時取消。';

  @override
  String get monthlyBilling => '透過 Google Play 每月自動扣款，可隨時取消。';

  @override
  String get weeklyBilling => '透過 Google Play 每週自動扣款，可隨時取消。';

  @override
  String openingBilling(String plan) {
    return '正在開啟 Google Play 付款（$plan）';
  }

  @override
  String get checkingPurchases => '正在檢查 Google Play 購買紀錄...';

  @override
  String get restorePurchases => '恢復購買';

  @override
  String get currentPlan => '目前方案';

  @override
  String get premiumWelcome => '歡迎使用 POSTMARK Premium';

  @override
  String get premiumRestored => '你的進階版已生效';

  @override
  String planChanged(String plan) {
    return '你的方案現在是$plan';
  }

  @override
  String get alreadyYourPlan => '這已是你的方案';

  @override
  String get haveCode => '有代碼嗎？';

  @override
  String get reviewCode => '代碼';

  @override
  String get wrongCode => '代碼不正確。請檢查後重試。';

  @override
  String get reviewAccessOn => 'Premium 已開啟（審核存取）';

  @override
  String get turnOff => '關閉';

  @override
  String get reviewAccessOff => '審核存取已關閉';

  @override
  String get noPurchasesFound => '找不到購買紀錄';

  @override
  String get purchasePending => '付款處理中，入帳後即可解鎖進階版。';

  @override
  String get purchaseFailed => '購買未完成，你可以再試一次。';

  @override
  String get storeUnavailable => 'Google Play 暫時無法使用，請稍後再試。';

  @override
  String get terms => '條款';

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
    return '$name（副本）';
  }

  @override
  String get newAlbumTag => '新';

  @override
  String get albumTagFallback => '相簿';

  @override
  String sliderValue(String label, String value) {
    return '$label $value';
  }

  @override
  String get albumRecent => '最近';

  @override
  String get albumCamera => '相機';

  @override
  String get albumFavourites => '最愛';

  @override
  String get albumDownloads => '下載';

  @override
  String get photoNotOpened => '無法開啟這張照片，請換一張。';

  @override
  String get noRoomForPhoto => '空間不足，無法加入這張照片。請釋出空間後再試。';

  @override
  String get continueDraft => '繼續編輯草稿？';

  @override
  String get draftOrNew => '你有一枚未完成的郵票。開始新的會將它刪除。';

  @override
  String get draftOrEdit => '你有一枚未完成的郵票。編輯這一枚會將它刪除。';

  @override
  String get draftOrStartOver => '這枚郵票有未儲存的變更。重新開始會將其刪除。';

  @override
  String get startNew => '開始新的';

  @override
  String get editThisOne => '編輯這一枚';

  @override
  String get startOver => '重新開始';

  @override
  String get draftNotSaved => '無法儲存草稿。請釋出空間後再試。';

  @override
  String get effectVivid => '鮮豔';

  @override
  String get effectCinema => '電影';

  @override
  String get effectCoolMist => '冷霧';

  @override
  String get effectRose => '玫瑰';

  @override
  String get effectSepia => '棕褐';

  @override
  String get effectDusk => '暮色';

  @override
  String get saveChangesTitle => '儲存變更？';

  @override
  String get saveChangesBody => '它們尚未存為草稿。';

  @override
  String get discard => '捨棄';

  @override
  String get madeWithPostmark => '以 POSTMARK 製作';

  @override
  String get preparingImage => '正在準備你的郵票…';

  @override
  String get galleryRefused => '若要儲存郵票，請在手機設定中允許 POSTMARK 新增照片。';

  @override
  String get noRoomForStamp => '空間不足，無法儲存這枚郵票。請釋出空間後再試。';

  @override
  String get imageNotMade => '無法產生這張圖片，請再試一次。';

  @override
  String get bookView => '書本檢視';

  @override
  String get previousPage => '上一頁';

  @override
  String get nextPage => '下一頁';

  @override
  String openingOf(String n, String total) {
    return '$n / $total';
  }

  @override
  String openingLabel(String n, String total) {
    return '第 $n 頁，共 $total 頁';
  }

  @override
  String bookPage(String n) {
    return '第 $n 頁';
  }

  @override
  String get titlePage => '書名頁';

  @override
  String bookImprint(String stamps, String years) {
    return '$stamps · $years';
  }

  @override
  String yearRange(String from, String to) {
    return '$from–$to';
  }

  @override
  String get styleArtistic => '藝術';

  @override
  String get styleMemories => '回憶';

  @override
  String get styleCute => '可愛';

  @override
  String get styleSpecialMoments => '特別時刻';

  @override
  String get styleNature => '自然';

  @override
  String get styleDecorative => '裝飾';

  @override
  String get styleModern => '現代';

  @override
  String get styleWarm => '溫暖';

  @override
  String get styleEditorial => '雜誌風';

  @override
  String get styleClean => '清爽';

  @override
  String get shapeRectangular => '矩形';

  @override
  String get orientationVertical => '縱向';

  @override
  String get orientationHorizontal => '橫向';

  @override
  String get layoutFramed => '有框';

  @override
  String get layoutFullFrame => '滿版';

  @override
  String get layoutDoubleFrame => '雙框';

  @override
  String get borderPerforated => '齒孔';

  @override
  String get featureBorder => '齒孔邊緣';

  @override
  String get featurePostmark => '郵戳裝飾';

  @override
  String get featureDate => '自訂日期';

  @override
  String get featureText => '可編輯文字';

  @override
  String get featurePhoto => '可替換照片';

  @override
  String get featureSerif => '襯線標題';

  @override
  String get featureTravelType => '旅行字型';

  @override
  String get featureAtelierType => '工坊字型';

  @override
  String get sortPopular => '熱門';

  @override
  String get sortRecentlyAdded => '最近加入';

  @override
  String templateCollection(String category) {
    return '$category系列';
  }

  @override
  String get aboutSundayMemories => '溫暖的週末早晨、灑滿陽光的咖啡桌，以及安靜雋永的邊框。';

  @override
  String get aboutSomewhereBeautiful => '獻給你永遠不想忘記的地方、旅程和瞬間。';

  @override
  String get aboutLittleBlooms => '新鮮花枝與柔和光線，輕輕壓在紙頁上。';

  @override
  String get aboutModernMoments => '俐落的線條與開闊的留白，留給你喜愛的日常。';

  @override
  String get aboutDearSummer => '漫長的白晝、帶鹽味的頭髮，還有讓日子閃亮的朋友。';

  @override
  String get aboutGoldenHour => '柔和的暮光，配上纖細的線條與畫廊般的比例。';

  @override
  String get aboutPressedLinen => '柔軟亞麻上的靜謐綠意，獻給緩慢而簡單的日子。';

  @override
  String get aboutEveningToast => '燭光下的餐桌與舉起的酒杯，留存到往後多年。';

  @override
  String get aboutWildflowerPost => '漫步高高的草叢，帶著愛寄回家。';

  @override
  String get aboutSomewhereNew => '清新的山間空氣、開闊的公路，以及為下次旅行準備的清晰郵戳。';

  @override
  String get aboutVintageAir => '航空郵件黃金年代裡被陽光曬淡的色調。';

  @override
  String get aboutCoastalPost => '明亮的階梯、湛藍的海水，和一張來自海邊的明信片。';

  @override
  String get aboutBotanical => '一頁壓花，獻給花園、市集與花束。';

  @override
  String get aboutCleanFrame => '只有你的照片、一條細線和充足的留白。';

  @override
  String get aboutAtelier => '畫廊色調與溫暖紙張，襯托你最動人的照片。';

  @override
  String get aboutKeepsake => '獻給那些明年仍會聊起的夜晚。';

  @override
  String get linkUnavailable => '此版本尚無法使用。';

  @override
  String get linkNotOpened => '無法開啟此頁面，請再試一次。';

  @override
  String supportAddress(String address) {
    return '請寫信至 $address';
  }
}
