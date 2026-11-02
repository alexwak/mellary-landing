---
name: mellary-app-to-web
description: Reproduce Mellary Flutter app surfaces on the landing website as native HTML/CSS/SVG instead of screenshots. Use when porting or updating feature blocks, settings rows, forms, charts, reminders, or other app fragments on the website, and when a web block must match the current app in Ukrainian/English and light/dark.
---

# Mellary App To Web

Port the current Flutter UI, not a remembered or idealized version of it. The
app is the source of truth; the website is a rebuild in web primitives.

## Scope

Feature demos are key components, not full screens. Show the single control,
list, card, dialog, or small group that explains the feature. Do not reproduce
top bars, bottom navigation, status areas, full editors, full statistics pages,
empty phone edges, or repeated chrome. Keep each fragment at its natural
app-like width (roughly 320–420 px) and let it grow to its real content height.
Do not add a stage, frame, or decorative panel around it. Never place an app
screenshot in the UI, whole or cropped; captures are references only. Images
are reserved for real photographic content such as food, entry photos, and the
mascot.

## Sources

- Landing rules: `/Users/alexwak/Documents/Mellary Landing/AGENTS.md`, `DESIGN.md`.
- App rules: `/Users/alexwak/Flutter Apps/mellary-flutter/AGENTS.md`, `DESIGN.md`,
  `.opencode/skills/mellary-design/SKILL.md`.
- Brand copy, logo, and mascot rules:
  `/Users/alexwak/Documents/Mellary Brand/Brand Book/`.
- Implemented behavior: the nearest widget, its tests, and the running demo.

When the code and a note disagree, follow the running app and the nearest
widget. Record the discrepancy instead of silently picking a side.

## Set the contract

1. Name the exact block, route, state, language, and theme.
2. Check whether the live app shows more, fewer, or different rows than the
   current website. Match counts, titles, subtitles, values, and ordering.
3. Do not add, remove, or "improve" neighboring blocks. Keep the request narrow.
4. Do not present richer invented data as a screenshot. If the live demo lacks
   useful content, seed the isolated review copy, then capture again. Never make
   the website look more complete than the app that exists.

## Review the live app

Use a disposable copy, never the installed app or the user's database.

- Copy only what is needed to a scratch directory outside both repositories:
  `lib`, `android`, `assets`, `tool`, `pubspec.yaml`, `pubspec.lock`.
  Exclude `build`, `.gradle`, `.git`, `key.properties`, and signing files.
- In the copy, change `android/app/build.gradle.kts` to a unique application ID,
  for example `com.example.mellary.landingreview<date>`.
- Copy `demo/main.dart` into the scratch copy as a separate entry point. Keep
  demo photos in the review bundle's private directory, never in the user's app.
- Run from the scratch copy:
  `flutter run -d <device> --debug --host-vmservice-port=8181 -t lib/main_landing_demo.dart --dart-define=DEMO_LANG=uk`.
- Read the VM URI from the run output and verify it:
  `flutter-mcp-toolkit doctor --json --target <ws-uri>`.
- If the review app needs to be reset, clear only the review bundle
  (`pm clear <review.application.id>`), never `com.example.mellary`.

Drive the app with `flutter-mcp-toolkit`:

1. `semantic_snapshot` to find refs.
2. `tap_widget` / `enter_text` / `scroll`.
3. `wait_for` with `{"kind":"stable","stableWindowMs":300}` after navigation.
4. `get_screenshots` with `"mode": "flutter_layer"`.

Capture the matrix:

- Every affected block.
- Ukrainian and English.
- Light and dark.
- Expanded and collapsed states, dialogs, and empty/filled variants that the
  block actually shows.

Read `references/review-harness.md` for the concrete sequence and verification
loop.

## Read exact geometry from source

Use the app tokens instead of eyeballing screenshots:

- Spacing (`MellarySpacing`): `xxs 2`, `xs 4`, `sm 8`, `md 12`, `lg 16`,
  `xl 18`, `xxl 20`, `xxxl 24`.
- Radii (`MellaryRadii`):
  - card: TL 28, TR 28, BL 20, BR 34
  - entry card: 26 / 26 / 22 / 30
  - medium shape: 24 / 24 / 18 / 28
  - small 18, extra small 14
- Type: titleSmall 15/20 w600, bodyLarge 16/24, bodySmall 12/18,
  labelMedium 12/18 w500, labelLarge 14/20 w600.
- Colors: read `MellaryColors` and the active `ColorScheme`. Never invent a
  tint. Use zone colors only for glucose meaning.
- Icon plates: 40 px plate, 1 px `outline`, opaque `surface` fill, glyph
  `navIconAccent`; smaller 28–36 px variants keep the same construction.
- Rows: take minimum height, padding, gaps, chevron opacity, divider indent, and
  font weights from the widget, not from the previous website rendering.

CSS border-radius order is TL TR BR BL. Dart's `BorderRadius.only` is
TL TR BL BR, so translate deliberately. Example: `MellaryRadii.card` becomes
`border-radius: 28px 28px 34px 20px`.

## Rebuild, don't embed

- Build the block from semantic HTML and CSS. Use inline SVG only for data
  graphics such as the daily-average chart.
- Use images only for real photographic content: food thumbnails, entry photos,
  mascot artwork. Never use an app screenshot as a UI fragment. Keep legacy
  `ui-*.webp` files out of the DOM; they are references, not content.
- Use the Flutter app's Roboto TTFs copied into `assets/`; do not substitute a
  system sans.
- Use exact Material Icons glyphs from the app. Find the codepoint in
  `flutter/packages/flutter/lib/src/material/icons.dart` and the bundled
  `assets/material-icons.otf`. Do not approximate a glyph with CSS shapes or a
  different icon font.
- Reuse app component geometry:
  - fields: 22 px field radius, floating 12 px label, 48 px icon slot, 16 px
    value/unit text;
  - food rows: 56 px thumbnail, 48 px more-action slot, 12 px padding, radius
    from `MellaryRadii.card`;
  - medication rows: 36 px icon plate, 12 px padding, 48 px action slot;
  - settings rows: 40 px icon plate, min-height 58, 12/8/8 padding, 64 px divider
    indent;
  - reminder: title 22/28, 44 px wheel items, 16 px-radius selection band,
    48 px action height.
- Keep dark values literal where the app uses literal literals, for example a
  field fill of `#131A26`; do not derive them with opacity unless the widget
  does.
- Respect the app's ordering. Food lists sort by favorite then localized name;
  preserve the actual row order instead of a fixed narrative order.

For language and semantics:

- Every visible string uses `data-i18n` with both Ukrainian and English copy.
- Localize every `aria-label` and `data-scene-label`.
- Expose a composite value once; do not duplicate the same reading inside
  nested labels.
- Keep decorative fragments `aria-hidden` when the section copy already
  explains them.

For layout:

- Cap fragments at a sensible app-like width. Do not stretch a 360 px field
  across a desktop column.
- Use container queries for card internals so long translations and 200% zoom
  reflow without clipping.
- Recompute chart columns and the SVG viewBox on resize with a `ResizeObserver`;
  never stretch circles with `preserveAspectRatio="none"`.
- When a block grows vertically, let the section grow. Do not hide content to
  preserve an old aspect ratio.
- Keep motion limited to the existing block entrance. Never invent motion.

## Verify before handoff

Run all of these:

1. `node --check app.js`.
2. Compare `data-i18n` keys with both `copy.uk` and `copy.en`; report missing
   keys.
3. Search for leftover screenshot hooks: `data-ui-shot`, `data-feature-shot`,
   `<img>` used for an interface fragment.
4. In a browser, check 320, 390, and 1440 px in both languages and themes:
   document overflow, clipped rows, missing images, unresolved keys.
5. Check 200% zoom at 320 px.
6. Assert content against the live capture: row count, badge counts, titles,
   subtitles, icon variants, and ordering.
7. Compare a side-by-side canvas of the Flutter capture and the web block. Look
   for stretched fields, wrong row heights, wrong font weights, missing
   dividers, and wrong corner radii.
8. Bump the `styles.css` / `app.js` cache version in `index.html`.
9. State what was compared in the live app and what was not.

Do not claim pixel-perfect fidelity when only the source code or an old render
was checked. Say "web mockup based on the current widgets" unless the live
comparison actually happened.

## Common failures

- Live has three insulin rows; the website still shows two or keeps stale
  badges.
- Live shows plain `Tablet`; the website invents `500 mg`, `25 mcg`, or a
  capsule form.
- The ketones field sits outside its expandable block.
- A field stretches to the column width; the reference fragment is 360 px.
- Chart points are stretched because the SVG uses `preserveAspectRatio="none"`.
- Food order is hand-picked while the catalog sorts alphabetically.
- Reminder label weights and action heights are guessed.
- Old `ui-*.webp` assets remain in the DOM.
- CSS versions do not change, so the browser keeps the previous stylesheet.

## Definition of done

- A live Flutter capture exists for every affected state.
- Counts, labels, subtitles, values, and order come from that state.
- The block is HTML/CSS/SVG, not an image.
- Both languages and themes render without overflow or clipping.
- The 320 px / 200% state reflows.
- Screenshot hooks and unused translation keys are gone.
- The final answer lists the checks that ran, the files changed, and any
  remaining limitation.
