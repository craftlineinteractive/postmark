// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'Postmark';

  @override
  String get brandName => 'POSTMARK';

  @override
  String get cancel => 'キャンセル';

  @override
  String get save => '保存';

  @override
  String get close => '閉じる';

  @override
  String get back => '戻る';

  @override
  String get premium => 'プレミアム';

  @override
  String get navHome => 'ホーム';

  @override
  String get navExplore => 'さがす';

  @override
  String get navCreate => '作る';

  @override
  String get navCollection => 'コレクション';

  @override
  String get navSettings => '設定';

  @override
  String get createNewStamp => '新しい切手を作る';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get skip => 'スキップ';

  @override
  String get continueLabel => '続ける';

  @override
  String get getStarted => 'はじめる';

  @override
  String get tagline => '思い出を、忘れられないものに。';

  @override
  String get preparingMemories => '思い出を準備しています';

  @override
  String onboardingStep(int step, int total) {
    return '$totalページ中$stepページ目';
  }

  @override
  String get onboarding1Title => 'あなたの写真を、\n切手に。';

  @override
  String get onboarding1Body => 'お気に入りの瞬間を、小さくて美しい記念品に。あなたらしいスタイルで切手を作れます。';

  @override
  String get onboarding2Title => '小さな瞬間を、\n美しく集めて。';

  @override
  String get onboarding2Body =>
      '自分のアルバムを作り、お気に入りの切手を整理して、残したい思い出のコレクションを育てましょう。';

  @override
  String get onboarding3Title => '思い出は、\nいつもあなたのもの。';

  @override
  String get onboarding3Body =>
      '切手は端末に保存されます。Google ドライブにバックアップして、必要なときに復元できます。';

  @override
  String get travelCollection => '旅のコレクション';

  @override
  String get momentsAndPlaces => '瞬間と場所';

  @override
  String memoriesCount(String n) {
    return '$nの思い出';
  }

  @override
  String get travels => '旅の記録';

  @override
  String get family => '家族';

  @override
  String get moments => '瞬間';

  @override
  String get privateAlbum => 'プライベートアルバム';

  @override
  String get onDevice => '端末内';

  @override
  String get backup => 'バックアップ';

  @override
  String get restore => '復元';

  @override
  String get storedOnDevice => '端末に保存。バックアップはお好きなときに。';

  @override
  String get yourMemoryStudio => 'あなたの思い出スタジオ';

  @override
  String get homeTitle => '心に残るものを作ろう。';

  @override
  String get homeSubtitle => 'お気に入りの写真を、集めたくなる切手に。';

  @override
  String get nextMemoryAwaits => '次の思い出が待っています。';

  @override
  String get createStamp => '切手を作る';

  @override
  String get exploreTemplates => 'テンプレートを見る';

  @override
  String get findYourStyle => 'スタイルを見つける';

  @override
  String get seeAll => 'すべて見る';

  @override
  String get viewAll => 'すべて表示';

  @override
  String get yourCollection => 'あなたのコレクション';

  @override
  String get memoriesWillLiveHere => '思い出はここに集まります。';

  @override
  String get createCollection => 'コレクションを作成';

  @override
  String get styleVintage => 'ヴィンテージ';

  @override
  String get styleTravel => '旅';

  @override
  String get styleFloral => '花';

  @override
  String get styleMinimal => 'ミニマル';

  @override
  String albumCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'アルバム$n冊',
    );
    return '$_temp0';
  }

  @override
  String stampCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '切手$n枚',
    );
    return '$_temp0';
  }

  @override
  String unsortedStampCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '未整理の切手$n枚',
    );
    return '$_temp0';
  }

  @override
  String albumsAndStamps(String albums, String stamps) {
    return '$albums · $stamps';
  }

  @override
  String get stampLibrary => '切手ライブラリ';

  @override
  String get exploreTitle => '好きなスタイルを見つけよう。';

  @override
  String get exploreSubtitle => '小さな思い出のための、美しいデザイン。';

  @override
  String get searchTemplatesHint => 'スタイル、テーマを検索...';

  @override
  String get searchTemplatesLabel => '切手のスタイルやテーマを検索';

  @override
  String get clearSearch => '検索をクリア';

  @override
  String get filterAll => 'すべて';

  @override
  String get free => '無料';

  @override
  String get filter => '絞り込み';

  @override
  String get editorsPick => '編集部のおすすめ';

  @override
  String get editorsPickTitle => '世界中の小さなかけら';

  @override
  String get editorsPickBody => '旅から生まれた美しいコレクション。';

  @override
  String get exploreCollection => 'コレクションを見る';

  @override
  String get exploreDesigns => 'デザインを見る';

  @override
  String get noStampsFound => '切手が見つかりません。';

  @override
  String get noStampsFoundBody => '別の言葉で検索するか、ほかのスタイルを見てください。';

  @override
  String get freshlyAdded => '新着';

  @override
  String get freshlyAddedBody => '次の思い出のための新しいデザイン。';

  @override
  String get newLabel => '新着';

  @override
  String get filterAndSort => '絞り込みと並べ替え';

  @override
  String get format => '形式';

  @override
  String get style => 'スタイル';

  @override
  String get sortBy => '並べ替え';

  @override
  String get clearAll => 'すべてクリア';

  @override
  String get apply => '適用';

  @override
  String get template => 'テンプレート';

  @override
  String get addToFavourites => 'お気に入りに追加';

  @override
  String get removeFromFavourites => 'お気に入りから削除';

  @override
  String get savedToFavourites => 'お気に入りに保存しました';

  @override
  String get removedFromFavourites => 'お気に入りから削除しました';

  @override
  String get shareTemplatePreview => 'テンプレートのプレビューを共有';

  @override
  String get designPreview => 'デザインのプレビュー';

  @override
  String get original => 'オリジナル';

  @override
  String get alternate => '別バージョン';

  @override
  String get photoWillReplace => 'サンプル画像はあなたの写真に置き換わります。';

  @override
  String get specifications => '仕様';

  @override
  String get specOrientation => '向き';

  @override
  String get specShape => '形';

  @override
  String get specPhotoLayout => '写真の配置';

  @override
  String get specDesignStyle => 'デザインのスタイル';

  @override
  String get specBorder => '縁';

  @override
  String get whatsIncluded => '含まれるもの';

  @override
  String get youMightAlsoLike => 'こちらもおすすめ';

  @override
  String get unlockPremium => 'プレミアムを解放';

  @override
  String get useThisTemplate => 'このテンプレートを使う';

  @override
  String get exploreFreeTemplates => '無料テンプレートを見る';

  @override
  String get postmarkStudio => 'Postmark Studio';

  @override
  String get unlockAllDesigns => 'すべての切手デザインを解放';

  @override
  String get unlockAllDesignsBody => 'すべてのテンプレート、特別な縁、厳選された旅のシリーズが使い放題。';

  @override
  String get unlockAndUse => '解放してこのテンプレートを使う';

  @override
  String get planYearly => '年額';

  @override
  String get planMonthly => '月額';

  @override
  String get planWeekly => '週額';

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
      other: '$n種類のデザイン',
    );
    return '$_temp0';
  }

  @override
  String get newStamp => '新しい切手';

  @override
  String get chooseYourPhoto => '写真を選ぶ。';

  @override
  String get chooseYourPhotoBody => '切手にしたい瞬間を選んでください。';

  @override
  String get yourSelectedTemplate => '選択中のテンプレート';

  @override
  String get change => '変更';

  @override
  String get chooseFromGallery => 'ギャラリーから選ぶ';

  @override
  String get selectFromPhotos => '手持ちの写真から選ぶ';

  @override
  String get takeAPhoto => '写真を撮る';

  @override
  String get captureNewMoment => '新しい瞬間を撮影';

  @override
  String get recentPhotos => '最近の写真';

  @override
  String get recent => '最近';

  @override
  String get albums => 'アルバム';

  @override
  String get photos => '写真';

  @override
  String get screenshots => 'スクリーンショット';

  @override
  String get noPhotosYet => '写真はまだありません。';

  @override
  String get noPhotosYetBody => '端末から写真を選ぶか、新しい瞬間を撮影してください。';

  @override
  String get selectedPhoto => '選択した写真';

  @override
  String get removeSelectedPhoto => '選択した写真を外す';

  @override
  String get photoStaysOnDevice => '写真は端末の外に出ません。';

  @override
  String get photoAlbums => '写真アルバム';

  @override
  String get chooseMorePhotos => 'ほかの写真を選ぶ';

  @override
  String photoSize(String width, String height, String format) {
    return '$width × $height · $format';
  }

  @override
  String photoCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n枚の写真',
    );
    return '$_temp0';
  }

  @override
  String photoTile(int n) {
    return '写真$n';
  }

  @override
  String get closeCamera => 'カメラを閉じる';

  @override
  String get flash => 'フラッシュ';

  @override
  String get auto => '自動';

  @override
  String get on => 'オン';

  @override
  String get off => 'オフ';

  @override
  String get toggleGrid => 'グリッドの表示を切り替え';

  @override
  String get moreCameraOptions => 'その他のカメラ設定';

  @override
  String get timer => 'タイマー';

  @override
  String get grid => 'グリッド';

  @override
  String get aspectRatio => '縦横比';

  @override
  String get cameraSettings => 'カメラ設定';

  @override
  String get cameraAccessNeeded => 'カメラの許可が必要です';

  @override
  String get cameraAccessNeededBody => '切手用の写真を撮るには、カメラの使用を許可してください。';

  @override
  String get tryAgain => 'もう一度';

  @override
  String get useGallery => 'ギャラリーを使う';

  @override
  String get openPhotoSelection => '写真の選択を開く';

  @override
  String get capturePhoto => '撮影する';

  @override
  String get switchCamera => '前後のカメラを切り替え';

  @override
  String get photoMode => '写真';

  @override
  String get portraitMode => 'ポートレート';

  @override
  String get cameraFailed => '撮影できませんでした。もう一度お試しください。';

  @override
  String labelValue(String label, String value) {
    return '$label: $value';
  }

  @override
  String get retake => '撮り直す';

  @override
  String get editPhoto => '写真を編集';

  @override
  String get replace => '置き換え';

  @override
  String get replacePhoto => '写真を置き換え';

  @override
  String get takeNewPhoto => '新しい写真を撮る';

  @override
  String get stampShape => '切手の形';

  @override
  String get stampSize => '切手のサイズ';

  @override
  String get shapePortrait => '縦長';

  @override
  String get shapeLandscape => '横長';

  @override
  String get shapeSquare => '正方形';

  @override
  String get shapeCircle => '円形';

  @override
  String get sizeSmall => '小';

  @override
  String get sizeMedium => '中';

  @override
  String get sizeLarge => '大';

  @override
  String sizeInMm(String width, String height) {
    return '$width×$height mm';
  }

  @override
  String get chooseAStyle => 'スタイルを選ぶ';

  @override
  String get seeAllTitle => 'すべて見る';

  @override
  String get continueToEditor => 'エディターへ進む';

  @override
  String get reset => 'リセット';

  @override
  String get crop => '切り抜き';

  @override
  String get rotate => '回転';

  @override
  String get flip => '反転';

  @override
  String get brightness => '明るさ';

  @override
  String get contrast => 'コントラスト';

  @override
  String get saturation => '彩度';

  @override
  String timerSeconds(int n) {
    return '$n秒';
  }

  @override
  String get stampSetup => '切手の設定';

  @override
  String get makeItYours => '自分らしく';

  @override
  String get shapeYourStamp => '切手の形を決めよう。';

  @override
  String get shapeYourStampBody => '思い出に個性を与える形式を選んでください。';

  @override
  String get livePreview => 'ライブプレビュー';

  @override
  String get chooseYourShape => '形を選ぶ';

  @override
  String get selectYourSize => 'サイズを選ぶ';

  @override
  String get customSize => 'カスタムサイズ';

  @override
  String get sizeSmallHint => 'コンパクト';

  @override
  String get sizeMediumHint => 'おすすめ';

  @override
  String get sizeLargeHint => 'より細やか';

  @override
  String get photoFraming => '写真の収め方';

  @override
  String get adjustPhoto => '写真を調整';

  @override
  String get adjustPhotoHint => 'ドラッグやピンチで写真の位置を調整';

  @override
  String get done => '完了';

  @override
  String get fillFrame => '枠を埋める';

  @override
  String get fillFrameHint => '端から端まで';

  @override
  String get fitPhoto => '写真を収める';

  @override
  String get fitPhotoHint => '画像全体';

  @override
  String get detailShape => '形';

  @override
  String get detailSize => 'サイズ';

  @override
  String get detailRatio => '比率';

  @override
  String get detailExport => '書き出し';

  @override
  String get printAndWeb => '印刷とWeb';

  @override
  String get templateDefaultsRestored => 'テンプレートの初期値に戻しました';

  @override
  String get premiumCustomDimensions => 'プレミアムのカスタム寸法';

  @override
  String get customStampSize => '切手のカスタムサイズ';

  @override
  String get lockRatio => '比率を固定';

  @override
  String get width => '幅';

  @override
  String get height => '高さ';

  @override
  String recommendedRange(String min, String max, String unit) {
    return '推奨範囲：$min – $max $unit。';
  }

  @override
  String widthOutOfRange(String min, String max, String unit) {
    return '幅は $min – $max $unit にしてください。';
  }

  @override
  String heightOutOfRange(String min, String max, String unit) {
    return '高さは $min – $max $unit にしてください。';
  }

  @override
  String get applySize => 'サイズを適用';

  @override
  String get customSizeApplied => 'カスタムサイズを適用しました';

  @override
  String get editor => 'エディター';

  @override
  String get closeEditor => 'エディターを閉じる';

  @override
  String get undo => '直前の編集を取り消す';

  @override
  String get redo => '編集をやり直す';

  @override
  String get lightWorkspace => '明るい作業画面';

  @override
  String get darkWorkspace => '暗い作業画面';

  @override
  String get moreEditorOptions => 'その他の編集オプション';

  @override
  String get zoomIn => '拡大';

  @override
  String get zoomOut => '縮小';

  @override
  String get fit => '全体表示';

  @override
  String get layers => 'レイヤー';

  @override
  String get showGuides => 'ガイドを表示';

  @override
  String get hideGuides => 'ガイドを隠す';

  @override
  String get resetDesign => 'デザインをリセット';

  @override
  String get saveDraft => '下書きを保存';

  @override
  String get saveDraftMenu => '下書きを保存';

  @override
  String get draftSaved => '下書きを端末に保存しました';

  @override
  String get selectPhotoLayer => '写真レイヤーを選択';

  @override
  String get selectCaptionLayer => 'キャプションの文字を編集';

  @override
  String get editCaption => 'キャプションを編集';

  @override
  String get toolPhoto => '写真';

  @override
  String get toolFrame => 'フレーム';

  @override
  String get toolBorder => '縁';

  @override
  String get toolBackground => '背景';

  @override
  String get toolText => '文字';

  @override
  String get toolElements => '要素';

  @override
  String get toolEffects => '効果';

  @override
  String get toolLayout => 'レイアウト';

  @override
  String get photoAdjustments => '写真の調整';

  @override
  String get restoreOriginal => '元に戻す';

  @override
  String get photoRestored => '写真を元に戻しました';

  @override
  String get flipHorizontal => '左右反転';

  @override
  String get flipVertical => '上下反転';

  @override
  String get warmth => '暖かさ';

  @override
  String get stampFrame => '切手のフレーム';

  @override
  String get frameClassic => 'クラシック';

  @override
  String get frameMinimal => 'ミニマル';

  @override
  String get frameDouble => '二重';

  @override
  String get frameOrnate => '装飾';

  @override
  String get perforatedBorder => '目打ちの縁';

  @override
  String get edgeStyle => '縁のスタイル';

  @override
  String get edgeClassic => '標準の目打ち';

  @override
  String get edgeFine => '細かい目打ち';

  @override
  String get edgeScalloped => '波形';

  @override
  String get edgeStraight => '直線';

  @override
  String get stampPaperColour => '切手の紙の色';

  @override
  String get artworkOnly => 'デザインのみ';

  @override
  String get paperWhite => '白い紙';

  @override
  String get paperIvory => 'アイボリーの紙';

  @override
  String get paperBlush => '淡いピンクの紙';

  @override
  String get paperPeach => 'ピーチの紙';

  @override
  String get paperSage => 'セージの紙';

  @override
  String get paperButter => 'バターイエローの紙';

  @override
  String get typographyCaptions => '文字とキャプション';

  @override
  String get cycleCaption => 'キャプションを切り替え';

  @override
  String get fontSerif => 'Instrument Serif';

  @override
  String get fontSans => 'Manrope';

  @override
  String get fontItalic => 'エディトリアル斜体';

  @override
  String get postalDetails => '郵便の飾りとステッカー';

  @override
  String get tapToToggle => 'タップで切り替え';

  @override
  String get postmarkSeal => '消印';

  @override
  String get destinationBadge => '行き先バッジ';

  @override
  String get botanicalPack => '植物パック';

  @override
  String get photoEffects => '写真の効果';

  @override
  String get photoOnly => '写真のみ';

  @override
  String get effectNatural => 'ナチュラル';

  @override
  String get effectWarm => '暖かいフィルム';

  @override
  String get effectVintage => 'やわらかヴィンテージ';

  @override
  String get effectMatte => 'マット';

  @override
  String get effectBw => '白黒';

  @override
  String get compositionLayout => '構図のレイアウト';

  @override
  String get preservesPhoto => '写真はそのまま';

  @override
  String get layoutClassic => 'クラシック切手';

  @override
  String get layoutFull => '写真いっぱい';

  @override
  String get layoutEditorial => 'エディトリアル';

  @override
  String get stampLayers => '切手のレイヤー';

  @override
  String get layerPostmark => '消印の飾り';

  @override
  String get layerTitle => 'タイトルと日付';

  @override
  String get layerFrame => '内側のフレーム';

  @override
  String get layerPhoto => 'メイン写真';

  @override
  String get layerPaper => '紙の背景';

  @override
  String showLayer(String name) {
    return '$nameを表示';
  }

  @override
  String hideLayer(String name) {
    return '$nameを隠す';
  }

  @override
  String styleCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n種類のスタイル',
    );
    return '$_temp0';
  }

  @override
  String get saveStamp => '切手を保存';

  @override
  String get saving => '保存中...';

  @override
  String get stampName => '切手の名前';

  @override
  String get stampNameHint => '切手に名前を付ける';

  @override
  String get clearStampName => '切手の名前を消去';

  @override
  String get date => '日付';

  @override
  String get location => '場所';

  @override
  String get addLocation => '場所を追加';

  @override
  String get saveToCollection => 'コレクションに保存';

  @override
  String get newCollection => '新しいコレクション';

  @override
  String get collectionName => 'コレクション名';

  @override
  String get collectionNameHint => '例：2026年の夏';

  @override
  String get createCollectionButton => 'コレクションを作成';

  @override
  String get untitledStamp => '無題の切手';

  @override
  String createdNamed(String name) {
    return '「$name」を作成しました';
  }

  @override
  String savedTo(String name) {
    return '$nameに保存しました';
  }

  @override
  String get stampSavedLocally => '切手を端末に保存しました';

  @override
  String get stampNotSaved => '切手を保存できませんでした。もう一度お試しください。';

  @override
  String get collectionNotCreated => 'コレクションを作成できませんでした。もう一度お試しください。';

  @override
  String get myCollections => 'マイコレクション';

  @override
  String get createNewCollection => '新しいコレクションを作成';

  @override
  String get searchCollections => 'コレクションを検索';

  @override
  String get gridView => 'グリッド表示';

  @override
  String get listView => 'リスト表示';

  @override
  String get sortCollections => 'コレクションを並べ替え';

  @override
  String get sortRecent => '最近';

  @override
  String get sortRecentLong => '更新順';

  @override
  String get sortNewest => '新しい順';

  @override
  String get sortAlphabetical => '名前順';

  @override
  String get sortAlphabeticalShort => 'A–Z';

  @override
  String get noAlbumsTitle => '思い出に居場所を。';

  @override
  String get noAlbumsBody => 'お気に入りの切手を自分のアルバムにまとめましょう。';

  @override
  String noAlbumsMatch(String text) {
    return '「$text」に一致するコレクションはありません。';
  }

  @override
  String get unsorted => '未整理';

  @override
  String get unsortedBody => 'アルバム待ち';

  @override
  String get organize => '整理する';

  @override
  String collectionOptions(String name) {
    return 'コレクション「$name」のオプション';
  }

  @override
  String get favourited => 'お気に入り済み';

  @override
  String get rename => '名前を変更';

  @override
  String get changeCover => 'カバーを変更';

  @override
  String get favourite => 'お気に入り';

  @override
  String get removeFavourite => 'お気に入り解除';

  @override
  String get deleteAlbum => 'アルバムを削除';

  @override
  String addedToFavourites(String name) {
    return '「$name」をお気に入りに追加しました';
  }

  @override
  String renamedTo(String name) {
    return '名前を「$name」に変更しました';
  }

  @override
  String updatedCover(String name) {
    return '「$name」のカバーを更新しました';
  }

  @override
  String get newCollectionTitle => '新しいコレクション';

  @override
  String get renameCollection => 'コレクション名を変更';

  @override
  String get saveName => '名前を保存';

  @override
  String get albumName => 'アルバム名';

  @override
  String get albumNameHint => '例：夏の絵はがき';

  @override
  String get coverPalette => 'カバーの配色';

  @override
  String get tintBlush => 'ピンク系';

  @override
  String get tintSage => 'セージ系';

  @override
  String get tintButter => 'バター系';

  @override
  String get tintPaper => '紙の色';

  @override
  String get untitledAlbum => '無題のアルバム';

  @override
  String get changeCoverTitle => 'カバーを変更';

  @override
  String get giveAlbumName => 'アルバムに名前を付ける';

  @override
  String get coverStyle => 'カバーのスタイル';

  @override
  String get useYourOwnPhoto => '自分の写真を使う';

  @override
  String get addDescription => '説明を追加（任意）';

  @override
  String get descriptionHint => 'このアルバムについてのメモ（任意）';

  @override
  String get coverFromGallery => 'ギャラリーから写真を選ぶ';

  @override
  String get coverCycle => '内蔵カバーを切り替え';

  @override
  String get coverPhotoUpdated => 'カバー写真を更新しました';

  @override
  String get albumNotSaved => '変更を保存できませんでした。もう一度お試しください。';

  @override
  String get coverClassic => 'クラシック';

  @override
  String get coverTravel => '旅';

  @override
  String get coverMinimal => 'ミニマル';

  @override
  String get coverFloral => '花';

  @override
  String get coverArtistic => 'アート';

  @override
  String get coverVintage => 'ヴィンテージ';

  @override
  String get justNow => 'たった今';

  @override
  String minutesAgo(int n) {
    return '$n分前';
  }

  @override
  String hoursAgo(int n) {
    return '$n時間前';
  }

  @override
  String daysAgo(int n) {
    return '$n日前';
  }

  @override
  String weeksAgo(int n) {
    return '$n週間前';
  }

  @override
  String monthsAgo(int n) {
    return '$nか月前';
  }

  @override
  String yearsAgo(int n) {
    return '$n年前';
  }

  @override
  String albumDeleted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'アルバムを削除しました · 切手$n枚を未整理に移動',
      zero: 'アルバムを削除しました',
    );
    return '$_temp0';
  }

  @override
  String get collectionMenu => 'コレクションのオプション';

  @override
  String get editCollection => 'コレクションを編集';

  @override
  String get renameCollectionTitle => 'コレクション名を変更';

  @override
  String get deleteCollection => 'コレクションを削除';

  @override
  String get collectionCoverUpdated => 'コレクションのカバーを更新しました';

  @override
  String get albumDeletedKept => 'アルバムを削除しました · 切手は残っています';

  @override
  String get stampsHeading => '切手';

  @override
  String get sortStamps => '切手を並べ替え';

  @override
  String get sortOldest => '古い順';

  @override
  String get sortName => '名前';

  @override
  String get nothingCollected => 'まだ何もありません。';

  @override
  String get addStamp => '切手を追加';

  @override
  String stampOptions(String name) {
    return '$nameのオプション';
  }

  @override
  String get edit => '編集';

  @override
  String get moveToAnother => '別のコレクションに移動';

  @override
  String get moveToCollectionMenu => 'コレクションに移動';

  @override
  String get moveToCollection => 'コレクションに移動';

  @override
  String get duplicate => '複製';

  @override
  String get removeFromCollection => 'コレクションから外す';

  @override
  String get deleteStamp => '切手を削除';

  @override
  String get delete => '削除';

  @override
  String get deleteAlbumTitle => 'アルバムを削除しますか？';

  @override
  String deleteAlbumBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '中の切手$n枚は削除されず、未整理に移動します。',
      zero: 'このアルバムに切手はありません。',
    );
    return '$_temp0';
  }

  @override
  String get deleteStampTitle => '切手を削除しますか？';

  @override
  String get deleteStampBody => '切手はライブラリから完全に削除されます。';

  @override
  String get removeStampBody => '切手はライブラリから完全に取り除かれます。';

  @override
  String duplicated(String name) {
    return '「$name」を複製しました';
  }

  @override
  String removedFromAlbum(String name) {
    return '「$name」をアルバムから外しました · 切手は残っています';
  }

  @override
  String deletedNamed(String name) {
    return '「$name」を削除しました';
  }

  @override
  String get stampDeleted => '切手を削除しました';

  @override
  String movedTo(String name) {
    return '$nameに移動しました';
  }

  @override
  String get renameStamp => '切手の名前を変更';

  @override
  String get toggleFavourite => 'お気に入りを切り替え';

  @override
  String get stampAddedToFavourites => 'お気に入りに追加しました';

  @override
  String get moreOptionsMenu => 'その他のオプション';

  @override
  String get openFullScreen => '切手を全画面で開く';

  @override
  String get closeFullScreen => '全画面を閉じる';

  @override
  String get zoomStamp => '切手を拡大';

  @override
  String get share => '共有';

  @override
  String get shareStamp => '切手を共有';

  @override
  String get instagramStory => 'Instagram ストーリーズ';

  @override
  String get instagramPost => 'Instagram 投稿';

  @override
  String get moreApps => 'その他のアプリ';

  @override
  String get removeLabel => 'POSTMARK の表記を消す';

  @override
  String get savedToGallery => 'ギャラリーに保存しました';

  @override
  String get imageUnavailable => '画像ファイルがありません';

  @override
  String get settingsTitle => '設定';

  @override
  String get appearance => '外観';

  @override
  String get accentColour => 'アクセントカラー';

  @override
  String get accentCoral => 'ウォームコーラル';

  @override
  String get accentLavender => 'ラベンダー';

  @override
  String get accentSage => 'セージ';

  @override
  String get accentButter => 'バター';

  @override
  String get accentRose => 'ローズ';

  @override
  String get accentTeal => 'ティール';

  @override
  String themeApplied(String name) {
    return '$nameのテーマを適用しました';
  }

  @override
  String get editorAppearance => 'エディターの外観';

  @override
  String get editorAppearanceNote => '切手エディターのみに適用';

  @override
  String get lightMode => 'ライト';

  @override
  String get darkMode => 'ダーク';

  @override
  String get editorSetLight => 'エディターをライトにしました';

  @override
  String get editorSetDark => 'エディターをダークにしました';

  @override
  String get storageAndBackup => '保存容量とバックアップ';

  @override
  String get backupAndRestore => 'バックアップと復元';

  @override
  String get googleDrive => 'Google ドライブ';

  @override
  String get localStorage => '端末の使用容量';

  @override
  String get calculating => '計算中...';

  @override
  String storageUsed(String size) {
    return '$sizeを使用中';
  }

  @override
  String get storageRefreshed => '使用容量を更新しました';

  @override
  String get preferences => '環境設定';

  @override
  String get hapticFeedback => '触覚フィードバック';

  @override
  String get hapticsOn => '触覚フィードバックをオンにしました';

  @override
  String get hapticsOff => '触覚フィードバックをオフにしました';

  @override
  String get exportFormat => '標準の書き出し形式';

  @override
  String exportFormatSet(String format) {
    return '標準の書き出し：$format';
  }

  @override
  String get autoSaveDrafts => '下書きの自動保存';

  @override
  String get autoSaveOn => '下書きの自動保存をオンにしました';

  @override
  String get autoSaveOff => '下書きの自動保存をオフにしました';

  @override
  String get appLanguage => 'アプリの言語';

  @override
  String languageSet(String name) {
    return '言語：$name';
  }

  @override
  String get postmarkPremium => 'POSTMARK Premium';

  @override
  String get managePremium => 'プレミアムの管理';

  @override
  String get aboutAndSupport => '情報とサポート';

  @override
  String get privacyPolicy => 'プライバシーポリシー';

  @override
  String get termsOfService => '利用規約';

  @override
  String get contactSupport => 'サポートに連絡';

  @override
  String get ratePostmark => 'POSTMARK を評価';

  @override
  String get appVersionLabel => 'アプリのバージョン';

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
  String get notConnected => '未接続';

  @override
  String get driveConnected => '接続済み';

  @override
  String get connectDrive => '接続する';

  @override
  String get disconnect => '接続を解除';

  @override
  String get driveNowConnected => 'Google ドライブに接続しました';

  @override
  String get driveNowDisconnected => 'Google ドライブの接続を解除しました';

  @override
  String get driveNotSetUp => 'Google ドライブへのバックアップは、このバージョンではまだ使えません。';

  @override
  String get driveOffline => 'インターネットに接続されていません。接続後にもう一度お試しください。';

  @override
  String get driveFull => 'Google ドライブの容量がいっぱいです。';

  @override
  String get driveAccessLost => 'Google ドライブの許可が必要です。もう一度接続してください。';

  @override
  String get driveUnknown => 'Google ドライブで問題が発生しました。後でもう一度お試しください。';

  @override
  String get appDataBackup => 'アプリデータのバックアップ';

  @override
  String get lastBackup => '前回';

  @override
  String get never => 'なし';

  @override
  String get backupSize => 'サイズ';

  @override
  String get backupStatus => '状態';

  @override
  String get notBackedUp => '未バックアップ';

  @override
  String get backupSuccess => '成功';

  @override
  String get backUpNow => '今すぐバックアップ';

  @override
  String get backingUp => 'バックアップ中...';

  @override
  String backingUpPercent(String percent) {
    return 'バックアップ中... $percent';
  }

  @override
  String get backupFailed => '失敗';

  @override
  String get backupSaved => 'Google ドライブにバックアップを保存しました';

  @override
  String backupSavedWithout(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '写真が見つからない切手$n枚を除いてバックアップしました',
    );
    return '$_temp0';
  }

  @override
  String get connectDriveFirst => 'バックアップするには、先に Google ドライブに接続してください';

  @override
  String get automaticBackup => '自動バックアップ';

  @override
  String get automaticBackupOn => '自動バックアップをオンにしました';

  @override
  String get automaticBackupOff => '自動バックアップをオフにしました';

  @override
  String get frequency => '頻度';

  @override
  String get daily => '毎日';

  @override
  String get weekly => '毎週';

  @override
  String frequencySet(String name) {
    return 'バックアップの頻度：$name';
  }

  @override
  String get previousBackups => '以前のバックアップ';

  @override
  String backupCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n件のバックアップ',
    );
    return '$_temp0';
  }

  @override
  String get noBackupsYet => 'バックアップはまだありません。';

  @override
  String get backupActions => 'バックアップの操作';

  @override
  String get backupOptions => 'バックアップのオプション';

  @override
  String get backupDeleted => 'バックアップを削除しました';

  @override
  String get restoreBackup => 'バックアップを復元';

  @override
  String get restoreBackupBody => 'このバックアップを復元しますか？今のコレクションは置き換えられます。';

  @override
  String get restoringBackup => '切手とコレクションを復元中...';

  @override
  String get phoneFull => 'このスマートフォンの空き容量が足りません。';

  @override
  String get backupTooNew => 'このバックアップを復元するには POSTMARK を更新してください';

  @override
  String get backupDamaged => 'このバックアップは壊れていて復元できません。コレクションは変わっていません。';

  @override
  String get backupBusy => 'バックアップが終わるまでお待ちください。';

  @override
  String get backupRestored => 'コレクションを復元しました';

  @override
  String get closePremium => 'プレミアムを閉じる';

  @override
  String get premiumHeadline => 'すべての思い出を\n特別なものに。';

  @override
  String get premiumSubtitle => '限定デザインと、より自由な創作を。';

  @override
  String get benefitTemplates => '限定テンプレート';

  @override
  String get benefitTemplatesNote => 'プレミアムの全ライブラリ。';

  @override
  String get benefitDesigns => '高度なデザイン';

  @override
  String get benefitDesignsNote => '特別なフレームと質感。';

  @override
  String get benefitFreedom => '自由な創作';

  @override
  String get benefitFreedomNote => 'サイズもレイアウトも自由に。';

  @override
  String get benefitExport => '高解像度の書き出し';

  @override
  String get benefitExportNote => 'より大きく、より鮮明に。';

  @override
  String get bestValue => 'いちばんお得';

  @override
  String get yearlyAccess => '1年ごとに自動更新';

  @override
  String get monthlyAccess => '1か月ごとに自動更新';

  @override
  String get weeklyAccess => '1週間ごとに自動更新';

  @override
  String get yearlyBilling => 'Google Play で毎年自動的に請求されます。いつでも解約できます。';

  @override
  String get monthlyBilling => 'Google Play で毎月自動的に請求されます。いつでも解約できます。';

  @override
  String get weeklyBilling => 'Google Play で毎週自動的に請求されます。いつでも解約できます。';

  @override
  String openingBilling(String plan) {
    return 'Google Play のお支払いを開いています（$plan）';
  }

  @override
  String get checkingPurchases => 'Google Play の購入を確認中...';

  @override
  String get restorePurchases => '購入を復元';

  @override
  String get currentPlan => '現在のプラン';

  @override
  String get premiumWelcome => 'POSTMARK Premium へようこそ';

  @override
  String get premiumRestored => 'プレミアムは有効です';

  @override
  String planChanged(String plan) {
    return 'プランが$planになりました';
  }

  @override
  String get alreadyYourPlan => 'すでにこのプランです';

  @override
  String get haveCode => 'コードをお持ちですか？';

  @override
  String get reviewCode => 'コード';

  @override
  String get wrongCode => 'コードが正しくありません。確認してもう一度お試しください。';

  @override
  String get reviewAccessOn => 'Premiumが有効です（審査用アクセス）';

  @override
  String get turnOff => 'オフにする';

  @override
  String get reviewAccessOff => '審査用アクセスをオフにしました';

  @override
  String get noPurchasesFound => '購入が見つかりません';

  @override
  String get purchasePending => 'お支払いは保留中です。完了するとプレミアムが使えます。';

  @override
  String get purchaseFailed => '購入が完了しませんでした。もう一度お試しいただけます。';

  @override
  String get storeUnavailable => 'Google Play は現在利用できません。後でもう一度お試しください。';

  @override
  String get terms => '規約';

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
    return '$name（コピー）';
  }

  @override
  String get newAlbumTag => '新規';

  @override
  String get albumTagFallback => 'アルバム';

  @override
  String sliderValue(String label, String value) {
    return '$label $value';
  }

  @override
  String get albumRecent => '最近';

  @override
  String get albumCamera => 'カメラ';

  @override
  String get albumFavourites => 'お気に入り';

  @override
  String get albumDownloads => 'ダウンロード';

  @override
  String get photoNotOpened => 'この写真は開けません。別の写真をお試しください。';

  @override
  String get noRoomForPhoto => 'この写真を入れる空きがありません。空き容量を増やしてもう一度お試しください。';

  @override
  String get continueDraft => '下書きを続けますか？';

  @override
  String get draftOrNew => '作りかけの切手があります。新しく始めると削除されます。';

  @override
  String get draftOrEdit => '作りかけの切手があります。こちらを編集すると削除されます。';

  @override
  String get draftOrStartOver => 'この切手には保存していない変更があります。最初からやり直すと消えます。';

  @override
  String get startNew => '新しく始める';

  @override
  String get editThisOne => 'こちらを編集';

  @override
  String get startOver => '最初から';

  @override
  String get draftNotSaved => '下書きを保存できませんでした。空き容量を増やしてもう一度お試しください。';

  @override
  String get effectVivid => '鮮やか';

  @override
  String get effectCinema => 'シネマ';

  @override
  String get effectCoolMist => '涼しい霧';

  @override
  String get effectRose => 'ローズ';

  @override
  String get effectSepia => 'セピア';

  @override
  String get effectDusk => '夕暮れ';

  @override
  String get saveChangesTitle => '変更を保存しますか？';

  @override
  String get saveChangesBody => 'まだ下書きに保存されていません。';

  @override
  String get discard => '破棄';

  @override
  String get madeWithPostmark => 'POSTMARK で作成';

  @override
  String get preparingImage => '切手を準備しています…';

  @override
  String get galleryRefused =>
      '切手を保存するには、スマートフォンの設定で POSTMARK に写真の追加を許可してください。';

  @override
  String get noRoomForStamp => 'この切手を保存する空きがありません。空き容量を増やしてもう一度お試しください。';

  @override
  String get imageNotMade => 'この画像を作成できませんでした。もう一度お試しください。';

  @override
  String get bookView => 'ブック表示';

  @override
  String get previousPage => '前のページ';

  @override
  String get nextPage => '次のページ';

  @override
  String openingOf(String n, String total) {
    return '$n / $total';
  }

  @override
  String openingLabel(String n, String total) {
    return '$totalページ中$nページ';
  }

  @override
  String bookPage(String n) {
    return '$nページ';
  }

  @override
  String get titlePage => '扉ページ';

  @override
  String bookImprint(String stamps, String years) {
    return '$stamps · $years';
  }

  @override
  String yearRange(String from, String to) {
    return '$from–$to';
  }

  @override
  String get styleArtistic => 'アート';

  @override
  String get styleMemories => '思い出';

  @override
  String get styleCute => 'かわいい';

  @override
  String get styleSpecialMoments => '特別な瞬間';

  @override
  String get styleNature => '自然';

  @override
  String get styleDecorative => '装飾的';

  @override
  String get styleModern => 'モダン';

  @override
  String get styleWarm => 'あたたか';

  @override
  String get styleEditorial => 'エディトリアル';

  @override
  String get styleClean => 'すっきり';

  @override
  String get shapeRectangular => '長方形';

  @override
  String get orientationVertical => '縦';

  @override
  String get orientationHorizontal => '横';

  @override
  String get layoutFramed => '枠あり';

  @override
  String get layoutFullFrame => '全面';

  @override
  String get layoutDoubleFrame => '二重枠';

  @override
  String get borderPerforated => '目打ち';

  @override
  String get featureBorder => '目打ちの縁';

  @override
  String get featurePostmark => '消印の飾り';

  @override
  String get featureDate => '自由な日付';

  @override
  String get featureText => '編集できる文字';

  @override
  String get featurePhoto => '写真の差し替え';

  @override
  String get featureSerif => 'セリフ体のキャプション';

  @override
  String get featureTravelType => '旅の書体';

  @override
  String get featureAtelierType => 'アトリエの書体';

  @override
  String get sortPopular => '人気';

  @override
  String get sortRecentlyAdded => '最近の追加';

  @override
  String templateCollection(String category) {
    return '$categoryコレクション';
  }

  @override
  String get aboutSundayMemories => '暖かな週末の朝、日の差すカフェのテーブル、静かで時代を超えたフレーム。';

  @override
  String get aboutSomewhereBeautiful => '決して忘れたくない場所と旅と瞬間のために。';

  @override
  String get aboutLittleBlooms => 'みずみずしい茎とやわらかな光を、ページにそっと押し花に。';

  @override
  String get aboutModernMoments => '大好きな日常のための、すっきりした線と広い余白。';

  @override
  String get aboutDearSummer => '長い一日、潮風の髪、そして日々を輝かせてくれた友だち。';

  @override
  String get aboutGoldenHour => 'やわらかな夕暮れの光を、細い線とギャラリーの比率で。';

  @override
  String get aboutPressedLinen => 'やさしいリネンに静かな緑を。ゆっくりと過ごす日のために。';

  @override
  String get aboutEveningToast => 'キャンドルの食卓と掲げたグラスを、これからもずっと。';

  @override
  String get aboutWildflowerPost => '背の高い草の中の散歩を、愛をこめて家へ。';

  @override
  String get aboutSomewhereNew => '澄んだ山の空気、広がる道、次の旅のためのくっきりした消印。';

  @override
  String get aboutVintageAir => '航空便の黄金時代の、日に焼けた色合い。';

  @override
  String get aboutCoastalPost => '明るい階段、青い海、そして海辺からの絵はがき。';

  @override
  String get aboutBotanical => '庭と市場と花束のための、押し花のページ。';

  @override
  String get aboutCleanFrame => 'あなたの写真と細い線、そしてたっぷりの余白だけ。';

  @override
  String get aboutAtelier => 'とっておきの写真のための、ギャラリーの色とあたたかな紙。';

  @override
  String get aboutKeepsake => '来年になってもきっと話している、そんな夜のために。';

  @override
  String get linkUnavailable => 'このバージョンではまだ利用できません。';

  @override
  String get linkNotOpened => 'このページを開けませんでした。もう一度お試しください。';

  @override
  String supportAddress(String address) {
    return '$address までご連絡ください';
  }
}
