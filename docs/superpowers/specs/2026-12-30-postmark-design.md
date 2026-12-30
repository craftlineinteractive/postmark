# POSTMARK: product and design spec

POSTMARK turns photos into collectible stamps, files them in albums on the phone, and backs them up to the user's own Google Drive. There is no login and no server.

**Source of truth for the UI:** `postmark_mockups/<screen>/code.html` (exact sizes, colours, copy, hidden sheets and states) and `screen.png|jpg` beside it (how it looks at 390 px wide). This document covers only what the mockups do not say: behaviour, data, and the calls made where mockups disagree.

## 1. Decisions where the brief and mockups leave a gap

| # | Question | Decision in this plan |
|---|---|---|
| D1 | Brief says weekly/monthly/yearly; mockup says Yearly/Monthly/Lifetime | **Weekly replaces Lifetime.** Same three cards, order Yearly, Monthly, Weekly. Confirmed by Prince. |
| D2 | Stamp edges: splash, onboarding and home show full perforations; editor, save and details show only four faint notches top and bottom | Real stamps use the full perforations, because the editor offers Classic/Fine/Scalloped/Straight and four notches cannot show the difference. |
| D3 | "Save Draft" exists but no screen lists drafts | One draft is kept. Starting a new stamp while a draft exists shows a dialog in the existing dialog style: "Continue your draft?" / Start new / Continue. |
| D4 | Caption can only be "cycled" through canned text, yet templates advertise "Editable text" | Tapping the caption on the canvas opens a text dialog (existing Rename dialog style). Cycle caption stays. |
| D5 | Hardcoded sample values: prices, `v1.4.2`, "8 styles" (four exist), sample albums, sample email | Replaced by real values: store price (`—` until loaded), real version, real count, the user's data. |
| D6 | Platform: mockup copy names Google Play; development is on Windows | Android first. iOS code is kept compiling but is not verified or released by this plan. |
| D7 | Two setup screens exist | Follow the mockup links. Gallery photo → Stamp Setup (`stamp_format_size`). Camera photo → New Stamp (`photo_review_stamp_setup`). Both → Editor. |
| D8 | Collections as books | Prince asked for it. My Collections shows closed books in the grid, and Collection Details opens as a book with Grid and List still there. A deliberate change from the two collection mockups; everything not named under "Collections as books" stays as the mockup. |

## 2. Navigation

```
Splash → Onboarding 1-2-3 (first launch only; Skip → Home) → Home
Tabs: Home · Explore · (+) Create · Collection · Settings
Explore → Template Preview → Photo Selection
Create (+) / Create Stamp → Photo Selection
Photo Selection ─ gallery photo → Stamp Setup ─┐
                └ Take a Photo → Camera → New Stamp ─┴→ Editor → Save Stamp → Stamp Details
Collection → My Collections → Collection Details → Stamp Details → Editor (edit)
My Collections (+) → New Collection sheet; Home "Create collection" → New Collection screen
Settings → Backup & Restore · Premium;  Any premium-only item → Premium
```

The nav bar shows on Home, Explore, My Collections, Collection Details, Stamp Details and Settings. Back from Save Stamp returns to the Editor with edits intact. After saving, back from Stamp Details goes to the collection, never to the editor.

## 3. Features and rules

### Templates
Catalogue is a constant in the app; nothing is downloaded. Sixteen templates: 10 free, 6 premium. Artwork colours come from the cited mockup.

| id | Name | Category | Format | Style | Access | Sample | Look defined in |
|---|---|---|---|---|---|---|---|
| sunday-memories | Sunday Memories | Vintage | Portrait | Vintage | Free | cafe_table | explore 01, template_preview |
| somewhere-beautiful | Somewhere Beautiful | Travel | Landscape | Decorative | Premium | card: mountain_lake; preview: amalfi_steps | explore 02, template_preview |
| little-blooms | Little Blooms | Floral | Portrait | Decorative | Free | floral_bouquet | explore 03 |
| modern-moments | Modern Moments | Minimal | Portrait | Minimal | Free | pastel_street | explore 04 |
| dear-summer | Dear Summer | Memories | Landscape | Modern | Premium | friends_pier | explore 05 |
| golden-hour | Golden Hour | Artistic | Portrait | Artistic | Premium | coastal_terrace | explore 06, template_preview |
| pressed-linen | Pressed Linen | Nature | Portrait | Minimal | Free | eucalyptus | explore fresh 1 |
| evening-toast | Evening Toast | Special Moments | Portrait | Modern | Premium | garden_dinner | explore fresh 2 |
| wildflower-post | Wildflower Post | Nature | Portrait | Vintage | Free | meadow_trail | explore fresh 3 |
| somewhere-new | Somewhere New | Travel | Portrait | Modern | Free | mountain_lake | template_preview |
| vintage-air | Vintage Air | Vintage | Portrait | Vintage | Free | coastal_terrace | photo_review (`data-border-color`, `data-bg-color`) |
| coastal-post | Coastal Post | Travel | Portrait | Modern | Free | amalfi_steps | photo_review |
| botanical | Botanical | Floral | Portrait | Decorative | Free | floral_bouquet | photo_review |
| clean-frame | Clean Frame | Minimal | Portrait | Minimal | Free | pastel_street | photo_review |
| atelier | Atelier | Artistic | Portrait | Artistic | Premium | mountain_lake | photo_review |
| keepsake | Keepsake | Memories | Portrait | Decorative | Premium | garden_dinner | photo_review |

- Explore lists the whole catalogue in this order (the first six match the mockup) and counts it. "Freshly added" shows the three `fresh` ones.
- A category chip matches the category **or** a tag, ignoring case, so "Cute" finds Little Blooms. Filters combine with AND. Search matches name, category or tags.
- Sort: Popular = table order; Newest and Recently Added = reverse.
- Bookmarking a template is saved and included in backups. The Original/Alternate switch shows only for templates with an alternate (Somewhere Beautiful, Golden Hour).
- If nobody picked a template, Photo Selection starts on `sunday-memories`, the first free one.

### Photo sources
- Photo Selection shows the device library (Recent, Camera, Favourites, Downloads, Screenshots albums; All/Photos/Screenshots chips), newest first, paged by 60.
- "Choose from Gallery" opens the system photo picker, which needs no permission. With library permission denied, the grid area shows the mockup's empty state and everything else still works.
- Camera: flash Auto/On/Off, grid, timer Off/3/10 s, ratio Original/1:1/4:3/16:9, zoom 1×/1.4×/2×, front/rear, tap to focus. PHOTO/PORTRAIT is a label toggle; PORTRAIT starts at 1.4× zoom. Blur is out of scope.
- An imported photo is copied into the app: oriented upright, longest side at most 4096 px, JPEG quality 92. Deleting the original from the gallery never harms a stamp.

### Stamp setup
- Shapes: Portrait 3:4, Landscape 4:3, Square 1:1, Circle 1:1.
- Sizes: Small 28×36, Medium 36×48, Large 46×60 mm (portrait). Landscape swaps the two numbers; Square and Circle use the smaller number for both.
- Custom size (premium): 20–120 mm wide, 20–150 mm high; mm/cm/in; ratio lock on by default. Changing unit converts the current value. Out-of-range values disable Apply.
- Framing: Fill (cover) or Fit (contain). "Adjust photo" and "Crop" turn on pinch and drag of the photo inside its window (1×–4×). The photo can never be dragged so far that Fill leaves a gap.

### Editor
- Photo: Replace, Rotate 90°, Flip H, Flip V, Brightness/Contrast/Saturation 50–150 (default 100), Warmth 0–80 (default 0), Restore original.
- Effects set those four values (brightness, contrast, saturation, warmth): Natural 100/100/100/0, Warm Film 104/105/112/18, Soft Vintage 98/92/85/32, Matte 105/88/92/6, B&W 102/115/0/0 (Premium).
- Six more filters follow in the same row (added at Prince's request; not in the mockup). Each also has a tint, applied after the four values: every channel times its gain, plus its offset (0–255).

  | Filter | Values | Gain R, G, B | Offset R, G, B | Access |
  |---|---|---|---|---|
  | Vivid | 102/114/142/0 | none | none | Free |
  | Cinema | 98/108/105/0 | 1.10, 1.00, 0.86 | -14, 2, 24 | Premium |
  | Cool Mist | 106/88/78/0 | 0.93, 1.00, 1.08 | 0, 4, 14 | Free |
  | Rose | 103/94/94/0 | 1.02, 0.95, 0.98 | 9, 2, 6 | Free |
  | Sepia | 98/98/0/0 | 1.03, 0.94, 0.80 | 10, 4, 0 | Premium |
  | Dusk | 94/104/98/0 | 1.00, 0.92, 1.00 | 4, 0, 18 | Premium |

- A filter replaces the one before it. Sliders keep the tint. Natural and Reset clear it. The tint is saved with the design; designs saved without one have none.
- Photo edits (the tools above, effects and crop) change only the captured or chosen photo. The stamp's paper, frame, edge, text, seal and stickers never take a filter, rotation or flip.
- Frame: Classic, Minimal, Double, Ornate. Border: Classic Perf, Fine Perf, Scalloped, Straight. Paper: `#FFFFFF #FCFBF8 #FFF0EB #F5C3A8 #A8B99D #F0D995`.
- Text: Instrument Serif, Manrope, Editorial Italic. Elements: Postmark Seal, Destination Badge (uses the location's first word, else the caption's), Botanical Pack. Layout: Classic Postage, Full Photo, Editorial.
- Canvas zoom 75–130 % in steps of 10; Fit = 100 %. Zoom never affects the exported stamp.
- Undo/redo covers every design change, up to 50 steps. A slider drag is one step. Layers sheet toggles Postmark, Title & Date, Inner Frame, Main Photo; Paper is locked.
- Light/dark workspace changes the editor's surroundings only, never the stamp, and stays in step with Settings.
- With Auto-Save Drafts on, the draft is written 800 ms after the last change and when the app goes to the background.

### Saving, albums, stamps
- Name: up to 60 characters, blank becomes "Untitled Stamp". Date defaults to the photo's taken date, else today. Location is free text. Album optional; none means Unsorted.
- A stamp gets the next number once (NO. 001, 002…). Numbers are not reused after deletion and do not change on edit.
- Deleting an album moves its stamps to Unsorted. "Remove from collection" does the same for one stamp. Deleting a stamp asks first and is permanent. Duplicate adds " (Copy)" and gets a new number.
- Album name up to 32 characters, description up to 120. Cover: a style (Classic, Travel, Minimal, Floral, Artistic, Vintage), the user's own photo, or the album's latest two stamps once it has any.
- Collection Details shows the description under the name, at most two lines, and nothing when it is empty. No mockup shows it.
- Album tag: first word of the latest stamp's location (else of the album name), capitals, max 8 characters, then ` · ` and the two-digit year; empty album shows `NEW · yy`.
- "Organize" opens Unsorted as a collection-style list, where the existing Move sheet files stamps.
- Home: with no albums or stamps it matches the mockup, except that the Floral tile has no Premium crown, because Little Blooms is free. Afterwards the same card shows the latest stamp and "N albums · M stamps". Both there and on My Collections, M counts stamps in albums; Unsorted has its own count.

### Collections as books
- **Closed book (My Collections, grid):** a strong form of the album's colour, a 15 px spine at the start in a darker shade with a soft inner shadow, corners 3 at the spine and 9 at the other side, three thin cream page edges 3 px apart at the end and bottom. Photos, heart, menu, tag, title and count are as before. The list, search, sort and Unsorted card do not change.
- **Open book (Collection Details, the default of Book, Grid and List):** two cream pages (#FFFEFA) with a shadow at the fold, edged in the spine colour. The first opening is a title page (name, accent line, description, "6 STAMPS · 2026" or a range of years) and two stamps; later ones hold four, two to a page, in the chosen order. Free places stay blank. An empty album keeps the empty state; Unsorted has no description.
- **Turning:** a swipe turns the page around the fold and follows the finger; let go, it settles to the nearer side, and a flick is enough. Previous, "1 / 2" and next are below the book. With system animations off, pages change without the turn.
- After sorting, adding, moving or deleting, the book shows an opening that exists; back from a stamp returns to the same one. Right to left the title page is on the right and pages turn the other way; stamps are never mirrored. Only the current opening and its neighbours are built.
- Where a phone is too low for the book and its buttons above Add Stamp, the page scrolls and the buttons move to the start, so Add Stamp never covers them.

### Export
- Share opens a sheet in the existing sheet style: Instagram Story, Instagram Post, More apps (the system share sheet). Free users see a fourth row, "Remove POSTMARK label", which opens Premium.
- Every image that leaves the app, shared or saved to the gallery, carries the "Made with POSTMARK" label (logo plus text) below the stamp for free users and none for premium.
- Instagram Story: 1080×1920 JPEG, the stamp centred on its paper colour, the label above the bottom 250 px. Instagram Post: 1080×1350 JPEG, same layout.
- Both Instagram rows are hidden when Instagram is not installed. Story is also hidden until a Meta App ID is configured.
- Save writes to the gallery album "POSTMARK". Format follows Settings (PNG default; JPEG gets a white background behind the perforations).
- Longest side of the stamp: 1080 px free, 3000 px premium. PNG is lossless; JPEG quality is 90 free, 95 premium.

### Premium

| Plan | Play product id | Price shown |
|---|---|---|
| Yearly (preselected, "Best Value") | `postmark_premium_yearly` | `<store price> / yr` |
| Monthly | `postmark_premium_monthly` | `<store price> / mo` |
| Weekly | `postmark_premium_weekly` | `<store price> / wk` |

- Weekly copy: "Weekly recurring access"; note "Recurring weekly billing via Google Play. Cancel anytime."
- Premium unlocks: six premium templates, Ornate frame, Scalloped border, Botanical Pack, B&W, Editorial layout, custom size, 3000 px export, sharing and saving without the POSTMARK label. Everything else, including backup, is free.
- Tapping a locked item opens Premium; on purchase the user returns to where they were and the item is applied.
- With no server, the store is asked on launch, on resume and after a purchase. The last good answer is trusted offline for 7 days.
- When a plan ends, existing stamps still open, export (1080 px) and keep their premium parts. New premium parts cannot be added.
- Pending payments do not unlock. Switching plans replaces the old one instead of charging twice.
- Limit to know about: without a server a determined person with a modified app can bypass this.

### Backup to Google Drive
- Scope `drive.file` only: the app sees nothing but the files it created. Files sit in a visible "POSTMARK Backups" folder in the user's Drive. The hidden app-data folder was rejected because Google deletes it when the user disconnects the app.
- One-way snapshots, not live two-way sync. Each photo uploads once (named by its content hash); each backup is a small index file. Ten backups of the same 200 photos cost one copy of the photos.
- The index is uploaded last, so an interrupted backup never appears in the list and the next run continues.
- Contents: albums, stamps, photos, bookmarked templates. Not settings, drafts or premium status.
- Restore replaces the local collection after the mockup's warning. Everything is downloaded and checked first; only then is local data swapped, in one step. Any failure leaves the phone as it was.
- Deleting a backup also deletes photos no other backup uses, except any uploaded in the last 24 h.
- Automatic Backup: Daily or Weekly, run when the app is opened or resumed and one is due. Android cannot promise background time, and the mockup promises none.

### Settings
Six accents (Warm Coral, Lavender, Sage, Butter, Rose, Teal: hex values in `settings/code.html`) recolour the app, not saved stamps. Haptics, export format, auto-save, language, used storage, privacy, terms, support email, store rating, version.

### Languages
- Twenty: English, Français, Español, Deutsch, Italiano, Português (Brasil), Nederlands, Polski, Русский, Türkçe, العربية, हिन्दी, বাংলা, Bahasa Indonesia, Tiếng Việt, ไทย, 简体中文, 繁體中文, 日本語, 한국어.
- First launch follows the phone; a language not in the list gets English. Dates, plurals and numbers follow the language.
- Arabic mirrors the layout, but never the stamp artwork.
- Letters missing from Manrope or Instrument Serif use the phone's Noto fonts, in the app and in exports.
- Template names and designed captions stay as drawn.

## 4. Data

```
collections(id TEXT PK, name, description, coverStyle, coverPhoto?, tint, favourite, createdAt, updatedAt)
stamps(id TEXT PK, number INT UNIQUE, name, date, location, collectionId? → collections ON DELETE SET NULL,
       favourite, designJson, createdAt, updatedAt)
drafts(id = 'active', designJson, step, editingStampId?, takenAt, updatedAt)
counters(name PK, value)              -- next stamp number
photos: <app support>/media/<sha256>.jpg
settings: shared_preferences
```

A stamp is stored as its design plus the photo, never as a flat image, so it can always be edited again and exported at any size.

## 5. Only Prince can supply

| Needed for | Item |
|---|---|
| Drive (Phase 4) | Google Cloud project with Drive API on; OAuth consent screen; Android client (package `com.postmark.memory.postmark` + debug, upload and Play signing SHA-1); Web client id |
| Premium (Phase 3) | Play Console account and app; the three subscriptions above with prices; license-tester email |
| Instagram Story (Phase 2) | A free Meta developer App ID. Instagram Post works without it. |
| Release (Phase 5) | Privacy policy and terms web pages, support email, upload keystore |
| Release (Phase 5) | Play's photo-permission declaration. The in-app photo grid needs `READ_MEDIA_IMAGES`, and Google allows that only where its own picker is not enough. **It may be refused.** Fallback: the grid lists photos already used in POSTMARK and "Choose from Gallery" does the rest, with no layout change. |
| Any time | The repo's LICENSE is GPL v3, which lets anyone who gets the app ask for its source and redistribute it. Check that is intended for a paid app. |

## 6. Out of scope
Accounts, server, live multi-device sync, printing or ordering, GPS lookup, depth blur, downloadable templates, tablets, landscape orientation, iOS release.
