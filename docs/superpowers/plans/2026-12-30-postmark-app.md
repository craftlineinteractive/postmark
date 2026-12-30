# POSTMARK App Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Build POSTMARK, an Android Flutter app that turns photos into collectible stamps, keeps them in albums on the device, sells a premium plan and backs up to the user's Google Drive.

**Architecture:** All 20 mockup screens are built first against repository interfaces with in-memory data, then each interface gets its real implementation (Drift, camera, photo library, Play Billing, Drive) without touching the screens. One `StampPainter` draws every stamp, on screen and in exports, from a `StampDesign` value, so what the user sees is what they get.

**Tech Stack:** Flutter 3.44 / Dart 3.12, flutter_riverpod 3, go_router 18, Drift 2, camera, photo_manager, image_picker, in_app_purchase, google_sign_in 7 + googleapis.

**Spec:** `docs/superpowers/specs/2026-12-30-postmark-design.md`. The visual spec is `postmark_mockups/*/code.html`. Read both.

## Global Constraints

- **The UI matches the mockups exactly.** Sizes, colours, spacing, copy and hidden states (sheets, menus, dialogs, toasts, empty states) come from that screen's `code.html`. 1 CSS px = 1 logical px. Only spec decisions D1–D7 deviate.
- Phases run in order: all UI (Tasks 1–16) before any real data, premium or Drive work.
- Android first; `applicationId` is `com.postmark.memory`. Portrait orientation only.
- No login, no server, no analytics. Drive scope is `https://www.googleapis.com/auth/drive.file` and nothing wider.
- Never name a colour, font size or radius in a screen: use `PmColors`, `PmText`, `PmRadius` (Task 1). Every user-visible string goes in `lib/l10n/app_en.arb`.
- Layouts use `EdgeInsetsDirectional`, `AlignmentDirectional` and `PositionedDirectional`, so Arabic mirrors. Stamps are always laid out left to right and never mirrored.
- Strings use ICU plurals for counts and are never built by joining pieces.
- Fonts are bundled files, not `google_fonts` (which needs a newer Flutter and downloads at run time). Icons are `material_symbols_icons`, outlined, weight 400, fill 0 unless the mockup sets `FILL 1`.
- Screens must not overflow at 360×640 dp or at text scale 1.3. Text scale is clamped to 1.0–1.3 in the app root.
- Add packages with `flutter pub add <name>` so pub picks versions that fit the installed Flutter 3.44.9. Do not upgrade Flutter mid-plan.
- In test listings, `…` means the body follows directly from the name and the values in it. Write the assertion before the code.
- **Done means:** `flutter analyze` clean, the task's tests pass, checked on the emulator, then commit **and push** to `main`. Never commit a task that failed its emulator check.

### Emulator check (used by every task as "Emulator check: …")

```
adb shell wm size 1170x2652 && adb shell wm density 480      # once: gives the mockups' 390×884 dp
flutter run -d emulator-5554
flutter screenshot -o build/shots/<screen>.png
```
Put the shot beside `postmark_mockups/<screen>/screen.png`. Layout, copy, colour and spacing must match; status bar, real data and D1–D7 may differ. Use an emulator image that includes the Play Store, needed from Phase 3.

## Review Focus

1. **Huge, rotated or unreadable photos** (48 MP, EXIF-rotated, HEIC, truncated): imported upright and downscaled, or refused with a message; never a crash or a sideways stamp. → Task 18
2. **App killed mid-edit** by a call or low memory: the draft comes back with the same photo and every change. → Task 21
3. **Interrupted Drive backup or restore** (network lost, Drive full, access revoked): local collection unchanged, no half backup listed, retry continues. → Tasks 27, 28
4. **Premium edge cases** (pending payment, offline launch, expired plan, stamp made with premium parts): never locks a paying user out, never destroys a stamp. → Task 25
5. **Permission refused or partial** (camera, "selected photos only"): every screen still has a way forward. → Tasks 19, 20

## File Structure

```
lib/
  main.dart                      bootstrap, provider overrides
  app/app.dart, router.dart      MaterialApp.router, routes, shell
  l10n/app_{en,fr,es,de,it}.arb
  core/config.dart               product ids, URLs, client id
  core/theme/                    pm_colors.dart pm_text.dart pm_theme.dart
  core/widgets/                  pm_* shared widgets, perforated_paper.dart
  stamp/                         stamp_design.dart template_catalog.dart photo_color_matrix.dart
                                 stamp_geometry.dart stamp_painter.dart stamp_view.dart stamp_exporter.dart
  data/                          models.dart repositories.dart (interfaces) fixtures.dart (Phase 1)
                                 database.dart drift_repositories.dart media_store.dart
                                 settings_store.dart photo_library.dart
  premium/                       store_gateway.dart premium_controller.dart premium_gate.dart
  backup/                        backup_manifest.dart drive_gateway.dart backup_service.dart
  features/<screen>/             one folder per mockup screen: screen + its private widgets/controller
test/                            mirrors lib/; test/support/harness.dart, fakes.dart
assets/fonts, assets/samples
```

---

# Phase 1: Every screen

### Task 1: Foundation: theme, fonts, samples, icon, test harness

**Files:**
- Create: `lib/core/theme/{pm_colors,pm_text,pm_theme}.dart`, `lib/app/app.dart`, `lib/l10n/app_en.arb`, `l10n.yaml`, `tool/prepare_samples.dart`, `test/support/harness.dart`
- Modify: `pubspec.yaml`, `lib/main.dart`, `android/app/src/main/AndroidManifest.xml` (label `Postmark`, portrait), `.gitignore` (`/build/shots/`)
- Delete: `test/widget_test.dart` (counter test)
- Test: `test/core/theme_test.dart`

**Interfaces, produces:**
- `enum PmAccent { coral, lavender, sage, butter, rose, teal }`, each with `Color accent, primary, blush`
- `class PmColors extends ThemeExtension<PmColors>`: `primary onPrimary accent accentBlush accentPeach accentSage accentButter surface surfaceLow surfaceContainer surfaceHigh surfaceHighest onSurface onSurfaceVariant outlineVariant success warning error`; `context.pm`
- `class PmText`: static `TextStyle displayLg displayLgMobile headlineLg headlineMd titleMd bodyMd labelLg labelMd labelSm`
- `class PmRadius`: `xs 2, sm 4, base 8, md 14, lg 18`; `ThemeData pmTheme(PmAccent accent)`
- `Future<void> pumpScreen(WidgetTester t, Widget child, {Size size = const Size(390, 884), double textScale = 1, List<Override> overrides = const []})`: loads the real fonts, wraps theme, l10n and `ProviderScope`

- [ ] **Step 1: Add packages**

```bash
flutter pub add flutter_localizations --sdk=flutter
flutter pub add flutter_riverpod go_router material_symbols_icons intl
flutter pub add dev:flutter_launcher_icons dev:mocktail dev:image dev:fake_async
```
Set `flutter: generate: true`.

- [ ] **Step 2: Bundle fonts and samples.** Download `ofl/manrope/Manrope[wght].ttf` and `ofl/instrumentserif/InstrumentSerif-{Regular,Italic}.ttf` with their `OFL.txt` from `github.com/google/fonts` to `assets/fonts/`; register both licences with `LicenseRegistry`. `tool/prepare_samples.dart` writes these as JPEG quality 85, longest side 1080, to `assets/samples/`:

| Output | Source under `postmark_mockups/` |
|---|---|
| splash_back, splash_front | `splash_screen/images/image_1`, `image_2` |
| mountain_lake, amalfi_steps, cafe_table, floral_bouquet, pastel_street | `explore_templates/images/image_1` … `image_5` |
| friends_pier, coastal_terrace, eucalyptus, garden_dinner, meadow_trail | `explore_templates/images/image_6` … `image_10` |

- [ ] **Step 3: Write the failing test**

```dart
test('coral matches the mockup tokens', () {
  final c = pmTheme(PmAccent.coral).extension<PmColors>()!;
  expect(c.primary, const Color(0xFFC2503D));
  expect(c.accent, const Color(0xFFE98270));
  expect(c.outlineVariant, const Color(0xFFECE9E3));
});
test('accent changes only accent, primary and blush', () {
  final c = pmTheme(PmAccent.teal).extension<PmColors>()!;
  expect(c.primary, const Color(0xFF2D736A));
  expect(c.accentBlush, const Color(0xFFEDF6F5));
  expect(c.onSurface, const Color(0xFF282522));
});
test('label style', () {
  expect(PmText.labelMd.fontSize, 12);
  expect(PmText.labelMd.letterSpacing, 1.4);
  expect(PmText.labelMd.height, closeTo(16 / 12, .001));
  expect(PmText.headlineLg.fontFamily, 'InstrumentSerif');
});
```

- [ ] **Step 4: Run** `flutter test test/core/theme_test.dart`. Expected: FAIL, `pmTheme` undefined.
- [ ] **Step 5: Implement.** Token values are the `tailwind.config` block, identical in all 20 `code.html` files; the six accents are the `data-accent/primary/blush` attributes in `settings/code.html`. Ink ripples off (the mockups scale to 0.95–0.98 when pressed).
- [ ] **Step 6: App icon.** `flutter_launcher_icons` from `assets/postmark.png`, adaptive background `#FD8862` (the image's own background), foreground inset so the stamp stays inside the safe circle.
- [ ] **Step 7: Run** tests and `flutter analyze`. Expected: PASS, "No issues found!".
- [ ] **Step 8: Emulator check:** app opens on a white page; launcher shows the Paris stamp icon uncropped and the name "Postmark".
- [ ] **Step 9: Commit and push** (includes `docs/superpowers/`): `feat: add theme, fonts, samples and app icon`

### Task 2: Shared widgets

**Files:** Create `lib/core/widgets/` files below; Test: `test/core/widgets_test.dart`

**Interfaces, produces:**
- `PmPressable({required VoidCallback? onTap, double scale = .97, required Widget child})`: 160 ms ease-out, `HapticFeedback.selectionClick` when haptics are on
- `PmPrimaryButton({required String label, IconData? icon, bool iconAfter = false, VoidCallback? onPressed, bool busy = false, double radius, PmButtonDisabled disabled})`: `enum PmButtonDisabled { grey, faded }` (Photo Selection greys out, New Collection fades to 50 %)
- `PmSegmented<T>({required List<(T, String)> options, required T value, required ValueChanged<T> onChanged})`, `PmChip`, `PmSwitch`, `PmTextField`, `PmSliderRow`
- `Future<T?> showPmSheet<T>(BuildContext c, {required String title, required WidgetBuilder builder})`, `Future<bool> showPmConfirm(BuildContext c, {required String title, required String body, required String confirm})`, `Future<String?> showPmTextDialog(BuildContext c, {required String title, String initial, int maxLength})`
- `void showPmToast(BuildContext c, String message)`: one at a time, 2.2 s
- `PmLogo`, `PmBrandHeader({Widget? trailing})`, `PmBackHeader({String? title, List<Widget> actions})`, `PmNavBar({required PmTab? current, required ValueChanged<PmTab> onTab, required VoidCallback onCreate})`, `enum PmTab { home, explore, collection, settings }`
- `PerforatedPaper({required Color color, required double notchRadius, required double pitch, Color? borderColor, required Widget child})` for the decorative stamps on splash, onboarding and home

- [ ] **Step 1: Failing tests**

```dart
testWidgets('busy or disabled button ignores taps', (t) async {
  var taps = 0;
  await pumpScreen(t, PmPrimaryButton(label: 'Go', busy: true, onPressed: () => taps++));
  await t.tap(find.byType(PmPrimaryButton), warnIfMissed: false);
  expect(taps, 0);
});
testWidgets('text dialog returns null on cancel and trims on save', (t) async { /* cancel → null; '  Amalfi ' + Save → 'Amalfi' */ });
testWidgets('a second toast replaces the first', (t) async { /* show A, show B → A gone, B present; after 2.2 s none */ });
testWidgets('nav bar fits 360 wide at text scale 1.3', (t) async {
  await pumpScreen(t, navBar, size: const Size(360, 640), textScale: 1.3);
  expect(t.takeException(), isNull);
});
```
- [ ] **Step 2: Run**; expected FAIL (undefined). **Step 3: Implement** from: header, nav bar and logo path in `home_screen/code.html`; back header in `save_stamp`; sheet and dialogs in `stamp_details`; switch and segmented in `settings`. Every tap target at least 48×48 dp even where the drawn control is smaller. **Step 4: Run**; expected PASS.
- [ ] **Step 5: Emulator check:** temporary gallery route shows each widget; remove the route. **Step 6: Commit and push:** `feat: add shared widgets`

### Task 3: Stamp design model and template catalogue

**Files:** Create `lib/stamp/{stamp_design,template_catalog,photo_color_matrix}.dart`; Test: `test/stamp/{stamp_design,template_catalog,photo_color_matrix}_test.dart`

**Interfaces, produces:**

```dart
enum StampShape { portrait, landscape, square, circle }
enum StampSize { small, medium, large }
enum PhotoFraming { fill, fit }
enum FrameStyle { classic, minimal, double, ornate }
enum EdgeStyle { classicPerf, finePerf, scalloped, straight }
enum CaptionFont { serif, sans, italic }
enum StampLayout { classic, full, editorial }
enum StampLayer { postmark, title, frame, photo }

class PhotoAdjustments { final int brightness, contrast, saturation, warmth; }   // 100,100,100,0
class PhotoTint { gain, offset }  // per channel, after the four values
enum PhotoEffect { natural, warm, vintage, matte, bw, vivid, cinema, coolMist, rose, sepia, dusk; PhotoAdjustments get adjustments; PhotoTint get tint; bool get premium; }
class CustomSize { final double widthMm, heightMm; }
class StampDesign {                              // immutable, ==, copyWith, toJson, fromJson
  String templateId; StampShape shape; StampSize size; CustomSize? customSize;
  PhotoFraming framing; String? photoHash;
  int quarterTurns; bool flipH, flipV; double photoScale; Offset photoOffset;   // offset −1..1 of spare room
  PhotoAdjustments adjustments; FrameStyle frame; EdgeStyle edge;
  Color paper, rule, dot; CaptionFont captionFont; StampLayout layout;
  String topLeft; String? topRight;              // null → the stamp's own number
  String caption, dateMark; bool showPostmark, showBadge, showBotanical; String badgeText;
  Set<StampLayer> hiddenLayers;
  ({double w, double h}) get sizeMm; double get photoAspect;
}
class StampTemplate { String id, name, category, collectionLabel, description; bool premium, fresh;
  String style, format; List<String> tags, features; TemplateSpecs specs;
  String sampleAsset; String? alternateAsset, alternateCaption, alternateTopRight;
  TemplateCardArt card; StampDesign design; }
const templateCatalog = <StampTemplate>[…]; StampTemplate templateById(String id);
class TemplateSpecs { String format, orientation, shape, layout, style, border; }
class TemplateCardArt { String sampleAsset; double photoAspect; String? topLeft, topRight, bottomLeft, bottomRight;
  Color paper, border, photoBorder; bool dashed, serifCaption, italicCaption; Color? dot; }
class TemplateQuery { String text, category, access, format, style, sort; List<StampTemplate> apply(List<StampTemplate> all); }
List<double> photoColorMatrix(PhotoAdjustments a);   // 20 values for ColorFilter.matrix
```

- [ ] **Step 1: Failing tests**

```dart
test('json round trip keeps every field', () => expect(StampDesign.fromJson(jsonDecode(jsonEncode(full.toJson()))), full));
test('unknown enum or missing key falls back to the default', () {
  final d = StampDesign.fromJson({'templateId': 'vintage-air', 'frame': 'from-the-future'});
  expect(d.frame, FrameStyle.classic);
});
test('sizes in mm', () {
  expect(design(StampShape.portrait, StampSize.medium).sizeMm, (w: 36.0, h: 48.0));
  expect(design(StampShape.landscape, StampSize.large).sizeMm, (w: 60.0, h: 46.0));
  expect(design(StampShape.circle, StampSize.small).sizeMm, (w: 28.0, h: 28.0));
});
test('catalogue: 16 unique ids, 6 premium, first is free', () { … });
test('Cute chip matches by tag', () => expect(ids(TemplateQuery(category: 'Cute')), ['little-blooms']));
test('filters combine', () => expect(ids(TemplateQuery(category: 'Travel', access: 'Premium')), ['somewhere-beautiful', 'golden-hour']));
test('neutral matrix changes nothing', () => expect(apply(photoColorMatrix(const PhotoAdjustments()), red), red));
test('B&W makes channels equal', () { /* r == g == b for any colour */ });
test('brightness 50 halves', () => expect(apply(m(brightness: 50), grey200), closeToColor(100, 100, 100)));
```
- [ ] **Step 2: Run**; expected FAIL. **Step 3: Implement.** Catalogue data: spec table plus the mockup named in its last column; for templates without a preview entry use collection label `<CATEGORY> COLLECTION`, a one-sentence description, the Sunday Memories feature list, and the lower-case category and style as tags. The matrix reproduces CSS filters, multiplied in the order brightness → contrast → saturate → sepia: brightness `b` scales rgb; contrast `c` scales and adds `127.5·(1−c)`; saturate uses luma `.213 .715 .072`; sepia amount `s` blends identity with `[.393 .769 .189 / .349 .686 .168 / .272 .534 .131]`. **Step 4: Run**; expected PASS.
- [ ] **Step 5: Commit and push** (no UI yet): `feat: add stamp model and template catalogue`

### Task 4: Stamp painter

**Files:** Create `lib/stamp/{stamp_geometry,stamp_painter,stamp_view}.dart`; Test: `test/stamp/{stamp_geometry,stamp_view,photo_edits}_test.dart`

**Interfaces:**
- Consumes: `StampDesign`, `photoColorMatrix`
- Produces: `StampGeometry.of(StampDesign d)` → `Size size; Rect frame, topRow, photo, caption; Path outline`, in stamp units; `Offset clampPhotoOffset(...)`; `StampPainter({required StampDesign design, required int number, ui.Image? photo, bool shadow})`; `StampView({required StampDesign design, required int number, required double width, ImageProvider? photo, bool shadow = true})`; `imageProviderFor(StampDesign)` provider (Phase 1: the template's sample asset)

- [ ] **Step 1: Failing tests**

```dart
test('portrait matches the editor mockup: 208 wide, photo 168×224, 322 high', () {
  final g = StampGeometry.of(portrait);
  expect(g.size, const Size(208, 322));
  expect(g.photo.size, const Size(168, 224));
});
test('photo window follows shape', () { /* landscape 4:3, square 1:1, circle outline is an oval, custom 40×80 → 1:2 */ });
test('full layout removes the top row and hands its height to nothing else', () { … });
test('perforations are evenly spaced and never cut a corner', () {
  /* on every shape and custom ratio: notch count n = round(edge/pitch), actual pitch = edge/n, first notch at pitch/2 */ });
testWidgets('photo edits change only pixels inside the photo window', (t) async {
  /* every shape, with B&W, rotate and flip: each pixel outside the photo window is identical to the unedited stamp; the seal and badge over the photo are not filtered */ });
testWidgets('goldens', (t) async { /* 4 shapes; 4 edges; 4 frames; 3 layouts; 11 effects; fit + circle */ });
```
- [ ] **Step 2: Run**; expected FAIL. **Step 3: Implement.** Portrait units from `stamp_editor/code.html` `#stampArtwork`: border 1, padding 10, frame border 1, padding 8, top row 12, gap 8, photo, gap 8, caption block 30. Stamp width for other shapes: landscape 300, square 231, circle 254. Classic Perf: notch radius 4, pitch 12.5 (splash and home proportions); Fine: 2.5 / 8; Scalloped: outward half-circles radius 6, pitch 12; Straight: none. Circle notches follow the circumference. Cut notches from the outline with `Path.combine` so whatever is behind shows through and exports stay transparent. Clip the photo to its window; apply framing, then scale and offset, then flips and quarter turns. Caption shrinks to 70 % and then ellipsises rather than overflow.
- [ ] **Step 4: Run** `flutter test --update-goldens test/stamp/stamp_view_test.dart`, open each golden and compare with `stamp_editor/screen.png`; then run without the flag. Expected: PASS.
- [ ] **Step 5: Commit and push:** `feat: draw stamps from a design`

### Task 5: Repository interfaces, sample data, routes

**Files:** Create `lib/data/{models,repositories,fixtures}.dart`, `lib/app/router.dart`; Test: `test/app/router_test.dart`, `test/data/repository_contract.dart`, `test/data/fixtures_test.dart`

**Interfaces, produces:**

```dart
class Stamp { String id; int number; String name; DateTime date; String location; String? collectionId;
  bool favourite; StampDesign design; DateTime createdAt, updatedAt; }
class Collection { String id, name, description; CoverStyle coverStyle; String? coverPhoto; int tint;
  bool favourite; DateTime createdAt, updatedAt; }
class CollectionSummary { Collection collection; int stampCount; List<Stamp> latest; String get tag; }  // latest: at most 2

enum StampSort { newest, oldest, name }        enum CollectionSort { recent, newest, alphabetical }
enum CoverStyle { classic, travel, minimal, floral, artistic, vintage }

abstract interface class StampRepository {
  Stream<List<Stamp>> watchIn(String? collectionId, {StampSort sort});   // null = Unsorted
  Stream<Stamp?> watch(String id); Stream<int> watchCount();
  Future<Stamp> create({required String name, required DateTime date, String location, String? collectionId, required StampDesign design});
  Future<void> update(Stamp s); Future<Stamp> duplicate(String id, {required String name});
  Future<void> move(String id, String? collectionId); Future<void> delete(String id); }
abstract interface class CollectionRepository {
  Stream<List<CollectionSummary>> watchAll({CollectionSort sort, String query});
  Stream<CollectionSummary?> watch(String id);
  Future<Collection> create({required String name, String description, CoverStyle coverStyle, String? coverPhoto, int tint});
  Future<void> update(Collection c); Future<void> delete(String id); }
```
Riverpod: `stampRepositoryProvider`, `collectionRepositoryProvider`. Routes: `/splash /onboarding /home /explore /templates/:id /create/{photo,camera,review,format,editor,save} /collections /collections/new /collections/:id (id "unsorted" allowed) /stamps/:id /settings /backup /premium`; tabs in a `StatefulShellRoute` so each keeps its scroll position.

- [ ] **Step 1: Failing contract test.** `repository_contract.dart` exposes `void runRepositoryContract(FutureOr<Repos> Function() open)`, reused against Drift in Task 17:

```dart
test('numbers rise and are never reused', () async {
  final a = await stamps.create(…); final b = await stamps.create(…); await stamps.delete(b.id);
  expect((await stamps.create(…)).number, a.number + 2);
});
test('deleting an album moves its stamps to Unsorted', () async { … });
test('duplicate appends (Copy) and gets a new number', () async { … });
test('names are trimmed; blank stamp → "Untitled Stamp"; blank album throws ArgumentError', () async { … });
test('album tag', () { /* 'Amalfi Coast, Italy', 2026 → 'AMALFI · 26'; no location → album name; empty → 'NEW · yy' */ });
test('adding or moving a stamp makes both albums most recently updated', () async { … });
```
- [ ] **Step 2: Run**; expected FAIL. **Step 3: Implement** the in-memory repositories, seeded with the six albums of `my_collections` holding 14, 9, 11, 7, 6 and 5 stamps (cycle the six stamps of `collection_details`) and three unsorted stamps, plus `fixtures.empty()`. Unbuilt screens are placeholders showing their route name; tapping each tab must land on the right one. **Step 4: Run**; expected PASS.
- [ ] **Step 5: Emulator check:** tabs switch, Create opens its placeholder, Android back works. **Step 6: Commit and push:** `feat: add routes and in-memory data`

---

**Tasks 6–16 share one shape.** Each screen is one `lib/features/<screen>/<screen>_screen.dart` plus private widgets, and one `test/features/<screen>_test.dart`. Steps for each task:

- [ ] **Step 1:** Write the listed tests, plus one per screen that pumps it at 390×884 and at 360×640 with text scale 1.3 and expects no exception.
- [ ] **Step 2:** Run them; expected FAIL (screen undefined).
- [ ] **Step 3:** Build the screen from its `code.html`, including every element marked `hidden`, and the behaviour in its `<script>`.
- [ ] **Step 4:** Run them; expected PASS.
- [ ] **Step 5:** Emulator check against `screen.png`, opening every sheet, menu and dialog.
- [ ] **Step 6:** Commit and push with the message given.

### Task 6: Splash and onboarding

**Files:** `features/splash/`, `features/onboarding/` (one `PageView`, three pages). **Mockups:** `splash_screen`, `onboarding_01…`, `02…`, `03…`

**Produces:** `onboardingDoneProvider` (in memory until Task 17).

- Splash plays the CSS timeline once (last part ends at 2800 ms), then opens Onboarding or Home. If the system asks for reduced motion, use the mockup's 400 ms fade.
- Onboarding: swipe, dots, back arrow on pages 2–3, Skip and Get Started → Home.

```dart
testWidgets('first launch goes to onboarding, later launches to home', …);
testWidgets('Skip on page 1 opens Home and is remembered', …);
testWidgets('Continue twice then Get Started opens Home', …);
```
Commit: `feat: add splash and onboarding`

### Task 7: Home

**Files:** `features/home/`. **Mockup:** `home_screen`

- Empty state exactly as the mockup; with data, spec section 3 (Albums). Style tiles open Explore filtered to that category; Floral (premium) opens its preview. Entry animation plays once per app start, not on every tab switch.

```dart
testWidgets('empty library shows "Your memories will live here."', …);
testWidgets('with data shows "6 albums · 52 stamps"', …);     // stamps in albums; the 3 unsorted are not counted
testWidgets('Create Stamp opens photo selection; Vintage tile opens Explore on Vintage', …);
```
Commit: `feat: add home screen`

### Task 8: Explore and Template Preview

**Files:** `features/explore/`, `features/template_preview/`. **Mockups:** `explore_templates`, `template_preview`

**Produces:** `selectedTemplateProvider` (`NotifierProvider<…, String?>`), `favouriteTemplatesProvider` (`Set<String>`), `isPremiumProvider` (`Provider<bool>`, false until Task 25).

- The Explore card uses `TemplateCardArt`; the preview hero uses `StampView`. "Unlock Premium" opens the mockup's dialog: its two rows are Yearly and Weekly with prices from the plan provider, and its button opens `/premium`. Share renders the preview (Task 23); until then it shows the mockup's toast.

```dart
testWidgets('search "coffee" leaves only Sunday Memories and "1 design"', …);
testWidgets('no match shows "No stamps found."; Clear search resets every filter', …);
testWidgets('filter sheet changes nothing until Apply', …);
testWidgets('free template says Use This Template and opens photo selection with it chosen', …);
testWidgets('premium template says Unlock Premium; with premium it says Use This Template', …);
testWidgets('no Original/Alternate switch for Sunday Memories', …);
```
Commit: `feat: add explore and template preview`

### Task 9: Photo Selection

**Files:** `features/photo_selection/`, `lib/data/photo_library.dart` (interface and sample version). **Mockup:** `photo_selection`

**Produces:**

```dart
class LibraryPhoto { String id; int width, height; String format; DateTime takenAt; ImageProvider thumbnail; }
enum LibraryAccess { full, limited, denied }   enum PhotoFilter { all, photos, screenshots }
class LibraryAlbum { String id, name; int count; ImageProvider? cover; }
abstract interface class PhotoLibrary {
  Future<LibraryAccess> requestAccess(); Future<void> manageLimited(); Future<void> openSettings();
  Future<List<LibraryAlbum>> albums();
  Future<List<LibraryPhoto>> photos({required String albumId, required PhotoFilter filter, required int page});  // 60 per page
  Future<File> fileOf(LibraryPhoto p);
  Future<XFile?> pickWithSystemPicker(); }
```
- Continue is grey until a photo is chosen; tapping the chosen tile again clears it. With limited access, "Albums" also offers "Choose more photos".

```dart
testWidgets('Continue enables on selection and disables on a second tap', …);
testWidgets('selected bar shows "3024 × 4032 · JPG"; its close button clears', …);
testWidgets('denied access shows "No photos yet." and both buttons still work', …);
testWidgets('Take a Photo opens the camera; Continue opens stamp setup', …);
```
Commit: `feat: add photo selection`

### Task 10: Camera and New Stamp review

**Files:** `features/camera/`, `features/photo_review/`. **Mockups:** `camera`, `photo_review_stamp_setup` (its `screen.jpg` shows grey boxes where images failed to load; use `images/`)

**Produces:** `abstract interface class CameraGateway` with `open() close() setFlash() setZoom() switchCamera() focusAt(Offset) Future<XFile> takePicture()` and `Widget preview()`; Phase 1 fake shows `amalfi_steps`.

- Review sheet sliders use its own ranges: brightness and contrast 60–140, saturation 40–160. Premium styles open `/premium`.

```dart
testWidgets('flash cycles Auto → On → Off; settings sheet and top bar stay in step', …);
testWidgets('3 s timer counts 3-2-1 then captures once, even if the shutter is tapped again', …);
testWidgets('leaving during the countdown cancels the capture', …);
testWidgets('no permission shows "Camera access needed" with Try Again and Use Gallery', …);
testWidgets('review: Landscape + Large reads "Large · 60×46 mm"; Continue opens the editor', …);
```
Commit: `feat: add camera and photo review`

### Task 11: Stamp Setup

**Files:** `features/stamp_format/`, `lib/stamp/custom_size.dart`. **Mockup:** `stamp_format_size`

**Produces:** `enum SizeUnit { mm, cm, inch }`, `double toMm(double v, SizeUnit u)`, `double fromMm(…)`, `String? customSizeError(double wMm, double hMm)`

```dart
test('unit change converts: 45 mm → 4.5 cm → 1.8 in (one decimal)', …);
test('limits: 20–120 wide, 20–150 high', () { expect(customSizeError(19.9, 60), isNotNull); expect(customSizeError(120, 150), isNull); });
testWidgets('locked ratio: width 60 sets height 80', …);          // 3:4
testWidgets('empty or "." input disables Apply and does not crash', …);
testWidgets('Custom size without premium opens Premium', …);
testWidgets('Reset restores the template defaults', …);
```
Commit: `feat: add stamp setup`

### Task 12: Editor screen

**Files:** `features/editor/` (`editor_screen.dart`, `editor_palette.dart`, one file per tool panel, `layers_sheet.dart`). **Mockup:** `stamp_editor`

**Produces:** `EditorPalette.dark/light` with the ten `--ed-*` values; panels take `(StampDesign design, ValueChanged<StampDesign> onChanged, VoidCallback onLocked)`, so Task 22 adds the controller without changing them.

- All eight panels, zoom strip, guides, more menu, layers sheet and light/dark switch work on screen state. Undo/redo buttons stay disabled until Task 22.

```dart
testWidgets('each of the 8 tools shows its own panel', …);
testWidgets('light workspace changes surroundings, not the stamp', …);   // StampView design is identical before and after
testWidgets('B&W (saturation 0) with the 50–150 slider: thumb rests at 50, value stays 0, no crash', …);
testWidgets('zoom stops at 75 and 130; Fit returns to 100', …);
testWidgets('Ornate, Scalloped, B&W, Botanical Pack and Editorial call onLocked when free', …);
```
Commit: `feat: add stamp editor screen`

### Task 13: Save Stamp

**Files:** `features/save_stamp/`. **Mockup:** `save_stamp`

- Date uses the platform date picker (1900 to today + 1 year). New album is created, selected and moved to the front. Tapping the chosen album clears it.

```dart
testWidgets('blank name saves as Untitled Stamp', …);
testWidgets('double tap on Save creates one stamp', …);
testWidgets('new album from the sheet is selected and used', …);
testWidgets('after saving, back does not return to the editor', …);
testWidgets('if saving fails, the form keeps its values and a toast explains', …);
```
Commit: `feat: add save stamp screen`

### Task 14: My Collections and New Collection

**Files:** `features/collections/`, `features/create_collection/`. **Mockups:** `my_collections`, `create_collection`

```dart
testWidgets('summary counts albums and stamps, with singular forms', …);
testWidgets('search "zzz" shows No collections match "zzz".', …);
testWidgets('sort Alphabetical shows A–Z and orders by name', …);
testWidgets('grid/list switch keeps the same items', …);
testWidgets('deleting an album shows how many stamps moved and raises Unsorted', …);
testWidgets('New Collection: button faded until a name is typed; name stops at 32', …);
```
Commit: `feat: add collections screens`

### Task 15: Collection Details and Stamp Details

**Files:** `features/collection_details/`, `features/stamp_details/`. **Mockups:** `collection_details`, `stamp_details`

```dart
testWidgets('sort Newest/Oldest/Name', …);
testWidgets('Remove from collection keeps the stamp in Unsorted', …);
testWidgets('Delete asks first; Cancel keeps it; Delete leaves the screen', …);
testWidgets('Move sheet lists real albums plus Unsorted and updates the pill', …);
testWidgets('no location hides the dot: "19 December 2026"', …);
testWidgets('missing photo file shows "Image file unavailable" and still allows rename and delete', …);
testWidgets('unsorted list hides rename, cover and delete album', …);
testWidgets('Share opens a sheet: Instagram Story, Instagram Post, More apps, and Remove POSTMARK label', …);
testWidgets('premium hides Remove POSTMARK label', …);
```
The share rows only show a toast until Phase 2; "Remove POSTMARK label" opens `/premium`.

Commit: `feat: add collection and stamp details`

### Task 16: Settings, Backup & Restore, Premium

**Files:** `features/settings/`, `features/backup/`, `features/premium/`. **Mockups:** `settings`, `backup_restore`, `premium`

**Produces:** `enum ExportFormat { png, jpeg }`; `enum BackupFrequency { daily, weekly }`; `abstract interface class SettingsStore` (`accent editorDark haptics exportFormat autoSaveDrafts localeCode autoBackup backupFrequency lastBackup onboardingDone favouriteTemplates`, each with a setter; a `ChangeNotifier`); `enum PremiumPlan { yearly, monthly, weekly }` with `productId`; `BackupUiState` (`email, last, history, busy, progress, error`) consumed from a fake controller until Tasks 25 and 27.

- The Settings row "Backup & Restore" opens the full Backup screen; the older two-button sheet in the mockup is dropped because that screen replaces it.

```dart
testWidgets('choosing Teal recolours the nav bar and the logo at once', …);
testWidgets('plans show Yearly, Monthly, Weekly with "— / wk" before prices load', …);
testWidgets('each plan shows its own billing note', …);
testWidgets('Back Up Now while disconnected says "Connect Google Drive first to back up"', …);
testWidgets('frequency row appears only when Automatic Backup is on', …);
testWidgets('restore dialog cannot be dismissed while restoring', …);
```
Commit: `feat: add settings, backup and premium screens`

**Phase 1 gate:** walk the whole spec section 2 map on the emulator, attach all 20 shots beside their mockups, and get Prince's approval of the UI before Phase 2.

---

# Phase 2: Real data, camera and editing

### Task 17: Database and settings

**Files:** Create `lib/data/{database,drift_repositories,settings_store}.dart`; move `fixtures.dart` to `test/support/`; Test: `test/data/{drift_repositories,settings_store}_test.dart`

**Packages:** `drift drift_flutter path_provider path shared_preferences uuid`; dev `drift_dev build_runner`

**Produces:** `class PostmarkDatabase extends _$PostmarkDatabase` (tables in spec section 4, `schemaVersion 1`, foreign keys on); `DriftStampRepository`, `DriftCollectionRepository`; `PrefsSettingsStore`

- [ ] **Step 1: Failing tests:** `runRepositoryContract` on `NativeDatabase.memory()`; "data survives closing and reopening a file database"; "two creates at once get different numbers"; "every setting survives a new store instance"; "defaults: coral, dark editor, haptics on, PNG, auto-save on, backup off, Weekly".
- [ ] **Step 2: Run**; expected FAIL. **Step 3: Implement.** Take the number and insert the stamp in one transaction. Export the schema with `dart run drift_dev schema dump` for future migrations. Generated files are committed. **Step 4: Run**; expected PASS.
- [ ] **Step 5: Emulator check:** first launch is empty; create an album, force-stop, reopen: album, accent and onboarding state remain. **Step 6: Commit and push:** `feat: store albums, stamps and settings on device`

### Task 18: Photo import and storage

**Files:** Create `lib/data/media_store.dart`; Test: `test/data/media_store_test.dart`, `test/assets/` (small EXIF-rotated JPEG, truncated JPEG, text file named `.jpg`)

**Packages:** `crypto image` (move `image` to main dependencies)

**Produces:** `MediaStore(Directory root)` with `Future<StoredPhoto> import(File source)`, `File fileFor(String hash)`, `Future<int> bytesUsed()`, `Future<int> collectGarbage(Set<String> inUse)`; `StoredPhoto { String hash; int width, height, bytes; }`; `class PhotoImportException`

- [ ] **Step 1: Failing tests**

```dart
test('EXIF-rotated photo is stored upright', …);            // 400×300 file with orientation 6 → 300×400
test('longest side is capped at 4096, small photos are not enlarged', …);
test('same photo twice gives the same hash and one file', …);
test('truncated or non-image file throws PhotoImportException and leaves no file', …);
test('garbage collection keeps files in use and files under 24 h old', …);
```
- [ ] **Step 2: Run**; expected FAIL. **Step 3: Implement.** Decode with `ui.instantiateImageCodecWithSize`, which handles HEIC and orientation through Android and lets a 48 MP photo be decoded already reduced; encode JPEG 92 in an isolate; hash the output; write to a temp file and rename. **Step 4: Run**; expected PASS. **Step 5: Commit and push:** `feat: import and store photos`

### Task 19: Device photo library

**Files:** Add `DevicePhotoLibrary` in `lib/data/photo_library.dart`; Modify `AndroidManifest.xml` (`READ_MEDIA_IMAGES`, `READ_MEDIA_VISUAL_USER_SELECTED`, `READ_EXTERNAL_STORAGE` maxSdk 32); Test: `test/data/device_photo_library_test.dart`

**Packages:** `photo_manager image_picker`

- [ ] **Step 1: Failing tests** for the pure mapping: album names (`Camera`, `Download`, `Screenshots`, favourites) to the five mockup albums; screenshot filter by album path; permission states to `LibraryAccess`. **Steps 2–4:** fail, implement, pass. Ask for access when the grid first appears, never at launch.
- [ ] **Step 5: Emulator check:** Allow all, Select photos, and Don't allow each give a usable screen; a photo taken with the emulator camera appears after returning; scrolling 500 photos stays smooth. **Step 6: Commit and push:** `feat: read device photos`

### Task 20: Real camera

**Files:** Create `features/camera/device_camera.dart`; Modify manifest (`CAMERA`, `uses-feature` not required); Test: `test/features/camera_controller_test.dart`

**Packages:** `camera`

- [ ] **Step 1: Failing tests** (fake gateway): backgrounding releases the camera and resuming reopens it; a failed capture returns to ready with a toast; flash button hidden on a lens with no flash; zoom clamps to the lens maximum; the chosen ratio crops the saved photo to 1:1, 3:4 or 9:16. **Steps 2–4:** fail, implement, pass.
- [ ] **Step 5: Emulator check:** capture front and rear, deny permission then Try Again, press Home mid-preview and return. **Step 6: Commit and push:** `feat: capture with the camera`

### Task 21: Create flow and drafts

**Files:** Create `lib/features/create/create_session.dart`, `lib/data/draft_store.dart`; Modify the six `/create/*` screens to use it; Test: `test/features/create_session_test.dart`

**Produces:** `enum CreateStep { photo, review, format, editor, save }`; `createSessionProvider` → `CreateSession { StampDesign design; StoredPhoto? photo; DateTime? photoTakenAt; String? editingStampId; CreateStep step; }` with `start({String? templateId})`, `edit(Stamp)`, `setPhoto(File, {DateTime? takenAt})`, `applyTemplate(String id)`, `updateDesign(StampDesign)`, `finish()`, `discard()`; `DraftStore.load/save/clear`

- [ ] **Step 1: Failing tests**

```dart
test('changing template keeps photo, crop, adjustments and any caption the user typed', …);
test('draft is written 800 ms after the last change, once', …);          // fakeAsync
test('killed app: a new session from the store equals the old one, photo included', …);
test('auto-save off writes only on Save Draft', …);
test('finish clears the draft; discard clears it too', …);
test('editing a saved stamp and discarding leaves the stamp unchanged', …);
test('changing shape re-clamps the photo so Fill has no gap', …);
```
- [ ] **Steps 2–4:** fail, implement, pass. `imageProviderFor` now reads `MediaStore`, falling back to the template sample when `photoHash` is null. At launch, `collectGarbage` runs with every hash used by stamps, album covers and the draft. A failed import keeps the user on the same screen with "This photo can't be opened. Try another one."
- [ ] **Step 5: Emulator check:** edit, `adb shell am kill com.postmark.memory` from the background, reopen, tap Create → "Continue your draft?" restores it. **Step 6: Commit and push:** `feat: connect create flow and drafts`

### Task 22: Editing

**Files:** Create `features/editor/editor_controller.dart`, `lib/stamp/photo_gesture_layer.dart`; Test: `test/features/editor_controller_test.dart`

**Produces:** `EditorController { StampDesign get design; void preview(StampDesign d); void commit(StampDesign d); void undo(); void redo(); bool get canUndo, canRedo; void restorePhoto(); void resetDesign(); }`: `preview` during a drag, `commit` on release

- [ ] **Step 1: Failing tests**

```dart
test('a slider drag of 40 previews and one commit is one undo step', …);
test('a new edit after undo drops the redo branch', …);
test('history stops at 50 steps', …);
test('Restore original resets photo edits only; Reset design returns to the template and keeps the photo', …);
test('rotating a panned photo leaves no gap in Fill', …);
test('Cycle caption: template caption → stamp name → location, skipping blanks', …);
testWidgets('tapping the caption opens the text dialog; 40 characters at most', …);
testWidgets('unsaved changes: close asks, unless auto-save already kept the draft', …);
```
- [ ] **Steps 2–4:** fail, implement, pass. Pinch and drag work on the photo in the editor, in Stamp Setup after "Adjust photo", and in New Stamp after "Crop".
- [ ] **Step 5: Emulator check:** all adjustments and effects on a 12 MP photo with no visible lag; `flutter run --profile` shows slider frames under 16 ms on a physical phone if available. **Step 6: Commit and push:** `feat: add full stamp editing`

### Task 23: Export, share, save to gallery

**Files:** Create `lib/stamp/stamp_exporter.dart`, `lib/data/share_service.dart`; Test: `test/stamp/stamp_exporter_test.dart`

**Packages:** `share_plus gal`

**Produces:** `StampExporter.render(StampDesign d, {required int number, required ExportFormat format, required bool hiRes}) → Future<Uint8List>`

- [ ] **Step 1: Failing tests**

```dart
test('free is 1080 and premium 3000 on the longest side', …);
test('PNG notches are transparent; JPEG notches are white', …);
test('export equals the on-screen painter scaled up', …);    // compare at 1× against StampView golden
test('file name: "Amalfi / Steps?" → "Amalfi Steps.png"', …);
```
- [ ] **Steps 2–4:** fail, implement, pass. Storage full and gallery refusal each show a plain message.
- [ ] **Step 5: Emulator check:** saved stamp appears in Google Photos under POSTMARK; the share sheet shows a preview; template preview Share works. **Step 6: Commit and push:** `feat: export and share stamps`

### Task 31: Instagram sharing and the POSTMARK label

Done right after Task 23, before the Phase 2 gate.

**Files:** Create `lib/stamp/share_card.dart`, `lib/data/instagram_share.dart`, `android/app/src/main/kotlin/.../InstagramShare.kt`, `android/app/src/main/res/xml/share_paths.xml`; Modify `AndroidManifest.xml` (a `FileProvider`, and `<queries>` for `com.instagram.android`), `lib/core/config.dart` (`metaAppId`, empty by default); Test: `test/stamp/share_card_test.dart`, `test/data/instagram_share_test.dart`

**Produces:**

```dart
enum ShareFormat { story, post, plain }
Future<Uint8List> renderShareCard(StampDesign d, {required int number, required ShareFormat format, required bool showLabel});
abstract interface class InstagramShare { Future<bool> isInstalled(); Future<void> shareStory(File image); Future<void> sharePost(File image); }
```

Both intents go to package `com.instagram.android` and grant URI read permission:
- Story: action `com.instagram.share.ADD_TO_STORY`, data = content URI with type `image/jpeg`, extra `source_application` = `metaAppId`.
- Post: `ACTION_SEND`, type `image/jpeg`, `EXTRA_STREAM` = content URI.

- [ ] **Step 1: Failing tests**

```dart
test('card sizes: story 1080×1920, post 1080×1350', …);
test('label present when free, absent when premium', …);
test('story label sits above the bottom 250 px', …);
test('every shape and a 1:2 custom size stay clear of the label', …);
test('gallery save: free is 1080 px with the label; premium is 3000 px without it, in PNG and JPEG', …);
test('after premium ends, new saves carry the label again; files already saved are untouched', …);
testWidgets('Instagram missing hides both rows', …);
testWidgets('no App ID hides Story', …);
testWidgets('a refused intent falls back to the system sheet', …);
testWidgets('buying from Remove POSTMARK label returns to the sheet and shares without it', …);
```
- [ ] **Steps 2–4:** fail, implement, pass. **Step 5: Emulator check:** the sheet, and both cards through More apps. **Step 6: Commit and push:** `feat: share stamps to Instagram`

### Task 32: Collections as books

Done after Task 31, before the Phase 2 gate. Spec: "Collections as books" (D8). No new package.

**Files:** Create `lib/features/collections/album_book.dart` (`bookCover`, `bookSpine`, `AlbumBook`), `lib/features/collection_details/stamp_book.dart` (`StampBook`), `lib/features/collection_details/stamp_tile.dart` (`StampTile`, moved out of the screen); Modify `my_collections_screen.dart`, `collection_details_screen.dart`, `collection_tiles.dart`, `pm_menu.dart` (`PmViewSwitch` takes `PmView { book, grid, list }`); Test: `test/features/stamp_book_test.dart`

- [ ] **Step 1: Failing tests:** 0, 1, 2, 3, 6, 7 and 200 stamps; swipe, half swipe, flick, buttons, both ends; sort, add and delete; tap and options; right to left; animations off; 320 px wide and large text.
- [ ] **Steps 2–4:** fail, implement, pass. **Step 5: Emulator check:** turn both ways, 200 stamps without dropped frames, screenshots of the closed, open and half-turned book. **Step 6: Commit and push:** `feat: show collections as books`

**Phase 2 gate:** in airplane mode on a fresh install, take a photo, make and edit a stamp, file it, force-stop, reopen, re-edit, export. Everything works.

---

# Phase 3: Premium

### Task 24: Play Billing connection

**Files:** Create `lib/premium/store_gateway.dart`, `lib/core/config.dart`; Test: covered by Task 25 fakes

**Packages:** `in_app_purchase in_app_purchase_android`. **Needs from Prince:** Play Console items in spec section 5.

**Produces:**

```dart
class StoreProduct { PremiumPlan plan; String price; }
enum StorePurchaseStatus { pending, purchased, cancelled, failed }
class StorePurchase { PremiumPlan plan; StorePurchaseStatus status; Object raw; }
abstract interface class StoreGateway {
  Stream<List<StorePurchase>> get updates;
  Future<List<StoreProduct>> products();
  Future<List<StorePurchase>> activePurchases();        // throws StoreUnavailable, never returns [] on failure
  Future<void> buy(PremiumPlan plan, {StorePurchase? replacing});
  Future<void> complete(StorePurchase p); }
```
- [ ] **Step 1: Implement** `PlayStoreGateway`: `activePurchases` through `InAppPurchaseAndroidPlatformAddition.queryPastPurchases`; `buy` with `GooglePlayPurchaseParam`, adding `ChangeSubscriptionParam` when `replacing` is set. The base-plan price is the last, non-free pricing phase.
- [ ] **Step 2: Emulator check:** on a Play Store image signed in with the license tester, the Premium screen shows three real prices. If the console items do not exist yet, prices stay `—`: record that and continue with Task 25.
- [ ] **Step 3: Commit and push:** `feat: connect Play Billing`

### Task 25: Premium access

**Files:** Create `lib/premium/{premium_controller,premium_gate}.dart`; Modify `isPremiumProvider`, Premium screen, template dialog, editor panels; Test: `test/premium/premium_controller_test.dart`

**Produces:** `PremiumState { bool isPremium; PremiumPlan? activePlan; Map<PremiumPlan, String> prices; bool busy; bool pending; }`; `Future<bool> ensurePremium(BuildContext c, WidgetRef ref)`: true at once if premium, else opens `/premium` and returns whether it was bought

- [ ] **Step 1: Failing tests**

```dart
test('purchased unlocks and completes the purchase', …);        // uncompleted purchases are refunded after 3 days
test('pending does not unlock; it unlocks when it later turns purchased', …);
test('cancelled shows nothing; failed shows a message', …);
test('store says no active plan → locked', …);
test('store unreachable: still premium at 6 days 23 h, locked after 7 days', …);
test('clock moved backwards does not extend the 7 days', …);
test('choosing the active plan again does not buy; a different plan replaces it', …);
test('Restore with nothing to restore says "No purchases found"', …);
testWidgets('expired: a stamp with an Ornate frame opens, edits and exports at 1080 with the frame kept', …);
testWidgets('buying from a locked item returns there and applies it', …);
```
- [ ] **Steps 2–4:** fail, implement, pass. Listen to `updates` from app start, not from the Premium screen.
- [ ] **Step 5: Emulator check** with the license tester: buy weekly, switch to yearly, cancel in Play, let the test renewal lapse, reinstall and restore. **Step 6: Commit and push:** `feat: unlock premium features`

---

# Phase 4: Google Drive

### Task 26: Connect Drive

**Files:** Create `lib/backup/drive_gateway.dart`; Modify `lib/core/config.dart` (`googleServerClientId`), manifest (`INTERNET`); Test: `test/backup/drive_gateway_test.dart`

**Packages:** `google_sign_in googleapis extension_google_sign_in_as_googleapis_auth http`. **Needs from Prince:** Google Cloud items in spec section 5.

**Produces:**

```dart
enum RemoteKind { media, backup }
class RemoteFile { String id, name; RemoteKind kind; int bytes; DateTime createdAt; Map<String, String> props; }
sealed class DriveFailure implements Exception {}   // DriveOffline, DriveFull, DriveAccessLost, DriveUnknown
abstract interface class DriveGateway {
  Future<String?> connectedEmail(); Future<String?> connect();       // null = user cancelled
  Future<void> disconnect();
  Future<List<RemoteFile>> list(RemoteKind kind);
  Future<void> upload(File file, {required String name, required RemoteKind kind, Map<String, String> props});
  Future<void> download(String id, File to); Future<void> delete(String id); }
```
- [ ] **Step 1: Failing tests** (mock `http.Client`): 403 `storageQuotaExceeded` → `DriveFull`; 401 or refused scope → `DriveAccessLost`; `SocketException` → `DriveOffline`; `list` follows `nextPageToken`; the folder is found by `appProperties`, created once, and created again if the user deleted it.
- [ ] **Steps 2–4:** fail, implement, pass. `GoogleSignIn.instance.initialize(serverClientId: …)` then `authenticate`, then `authorizationClient.authorizeScopes`; at launch use only the silent `authorizationForScopes`. The plugin reports some setup mistakes as "canceled", so log the raw error in debug builds. Uploads are resumable; files stream from disk, never whole in memory.
- [ ] **Step 5: Emulator check:** connect shows the account email; cancelling changes nothing; disconnect returns to "Not connected". **Step 6: Commit and push:** `feat: connect Google Drive`

### Task 27: Back up

**Files:** Create `lib/backup/{backup_manifest,backup_service}.dart`; Test: `test/backup/backup_test.dart` with an in-memory `FakeDrive`

**Produces:** `BackupManifest { int version = 1; String id; DateTime createdAt; int bytes; List<Collection> collections; List<Stamp> stamps; Set<String> favouriteTemplates; Set<String> media; }`; `BackupService.backUp({void Function(double)? onProgress})`, `.history()`, `.deleteBackup(String id)`; `bool isBackupDue(DateTime? last, BackupFrequency f, DateTime now)`

- [ ] **Step 1: Failing tests**

```dart
test('second backup with no changes uploads no photos', …);
test('manifest is uploaded last; failure on photo 3 of 5 leaves history empty', …);
test('retry after that uploads only the missing photos', …);
test('deleting a backup keeps photos another backup uses, and any under 24 h old', …);
test('two backups started together run once', …);
test('due: never backed up → yes; Daily at 23 h → no, at 24 h → yes; clock set back → no crash, not due', …);
test('stamp whose photo file is missing is skipped with a warning, the rest is backed up', …);
```
- [ ] **Steps 2–4:** fail, implement, pass. Each failure type has its own message; Drive full says "Your Google Drive is full." Automatic backup runs on launch and resume when due, silently, and shows failure only as the Status text.
- [ ] **Step 5: Emulator check:** back up; see the folder in Drive on the web; airplane mode mid-backup, then retry; turn on Daily and reopen. **Step 6: Commit and push:** `feat: back up to Google Drive`

### Task 28: Restore

**Files:** Modify `lib/backup/backup_service.dart`, `lib/data/drift_repositories.dart` (`replaceAll`); Test: `test/backup/restore_test.dart`

**Produces:** `BackupService.restore(String id, {void Function(double)? onProgress})`; `Future<void> replaceAll(List<Collection> c, List<Stamp> s)` in one transaction

- [ ] **Step 1: Failing tests**

```dart
test('back up, wipe, restore gives equal albums, stamps, numbers, photos and bookmarks', …);
test('photo with the wrong hash aborts; local data unchanged', …);
test('failure during the database swap rolls back completely', …);
test('next new stamp number is above every restored number', …);
test('manifest version 2 says "Update POSTMARK to restore this backup" and changes nothing', …);
test('photos already on the phone are not downloaded again', …);
```
- [ ] **Steps 2–4:** fail, implement, pass. Check free space before downloading. Clear the draft if it edits a stamp that no longer exists. Collect unused photos after success only.
- [ ] **Step 5: Emulator check:** back up, uninstall, reinstall, connect, restore; then restore in airplane mode and confirm nothing changed. **Step 6: Commit and push:** `feat: restore from Google Drive`

---

# Phase 5: Finish

### Task 29: Languages

**Files:** `lib/l10n/app_{fr,es,de,it,pt,nl,pl,ru,tr,ar,hi,bn,id,vi,th,zh,zh_Hant,ja,ko}.arb`; Modify `app.dart`; Test: `test/l10n_test.dart`

- [ ] **Step 1: Failing tests:**
  - every key, placeholder and plural form in `app_en.arb` exists in the other 19;
  - every screen at 360×640 has no overflow in every language;
  - in Arabic the back arrow is on the right and the stamp's pixels are identical;
  - a zh-TW phone gets Traditional and a zh-CN phone Simplified; an unsupported language falls back to English;
  - Russian, Polish and Arabic plurals for 1, 2, 5 and 21;
  - dates follow the chosen language, including the day-month-year order on Collection Details and Stamp Details;
  - template descriptions, categories, features and specifications, which live in `template_catalog.dart` and not in the arb, are translated in every language; search and filters still work.
- [ ] **Steps 2–4:** fail, translate, pass. Stamp artwork text and template names stay as designed.
- [ ] **Step 5: Emulator check:** switch to every language without restarting; no missing-letter boxes; Hindi and Arabic captions export correctly. **Step 6: Commit and push:** `feat: support 20 languages`

### Task 30: Support links, accessibility, release build

**Files:** Modify Settings, `core/config.dart`, `android/app/build.gradle.kts` (signing from an untracked `key.properties`), `README.md`; Create `integration_test/create_stamp_test.dart`

**Packages:** `url_launcher package_info_plus in_app_review`; dev `integration_test`

- [ ] **Step 1: Failing tests:** version reads from the package; missing mail app shows the address to copy; Local Storage shows bytes used by photos plus the database; every icon-only button has a label (`meetsGuideline(labeledTapTargetGuideline)`) and 48 dp target (`androidTapTargetGuideline`) on all screens. **Steps 2–4:** fail, implement, pass.
- [ ] **Step 5: Integration test:** fresh install → onboarding → template → photo → setup → editor → save → album → details, with fake photo library. Run `flutter test integration_test -d emulator-5554`; expected PASS.
- [ ] **Step 6: Release check:** `flutter build appbundle --release` succeeds signed with the upload key; the release build signs in to Drive (its SHA-1 differs from debug); no key, `key.properties` or keystore in `git ls-files`.
- [ ] **Step 6b: Release folder, one repeatable command.** Create `tool/release.ps1` and `docs/RELEASING.md`; git-ignore `releases/`, `key.properties` and keystores.
  - `tool/release.ps1`, run from the project folder, reads the version only from `pubspec.yaml`, runs tests and analysis, builds the app bundle and copies it to `releases/Postmark-<version>+<build>/Postmark-<version>+<build>.aab`. It ends by printing the full path, the version and whether the bundle is signed with the upload key.
  - It stops with a clear message if that folder exists (never overwrites; reminds to raise the version name *and* the build number), or if tests, analysis or the build fail, and leaves no half-made folder.
  - The upload key comes from `android/key.properties`. Without it the folder's name ends in `-unsigned` and the script says that Google Play will not accept the file. The signature of the finished bundle is checked, not assumed.
  - `docs/RELEASING.md`, short plain steps: create the upload key once (`keytool`, own password), back it up, fill in `key.properties`, raise the version, run the command, upload the `.aab` in Play Console.
  - Try it for real: a normal run, a second run on the same version, a run without the key. A throwaway key stays outside the tracked files and is deleted afterwards with its test release.
  - Leave no production bundle behind: that one waits for the phone test and the upload key.
- [ ] **Step 6c: Test build for a real phone,** after the final review and its fixes. One release-mode APK for arm64 and 32-bit arm, signed with the debug key, at `releases/test/Postmark-<version>+<build>-test.apk` (git-ignored); check its package name, version and signature. `docs/PHONE_TEST_CHECKLIST.md`: a short checklist in the order someone uses the app, with everything the emulator cannot show (flash, 2x zoom, front camera, large photos, refused and limited photo access, saving to the gallery, WhatsApp and Instagram, page turning, languages including Arabic, large text, offline, closing mid-edit, Drive if set up). Premium purchases can only be tested through a Play Console test track.
- [ ] **Step 6d: Production bundle,** only after the phone test, with the upload key in place: run `tool/release.ps1`.
- [ ] **Step 7: Commit and push:** `chore: prepare release build`. Then Prince submits the photo-permission declaration; if refused, switch `PhotoLibrary` to the fallback in spec section 5.
