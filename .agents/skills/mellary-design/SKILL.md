---
name: mellary-design
description: Design and UX guardrails for the Mellary Flutter app. Use when Codex designs, implements, or reviews Mellary screens, widgets, shared Android/iOS presentation, navigation, entry editing, food database and photo UI, charts, settings, onboarding, colors, typography, motion, accessibility, or visual consistency.
---

# Mellary Design

## Load the current sources

1. Read the repository `AGENTS.md` and `DESIGN.md`. For brand decisions
   (wording tone, logo, Melly mascot, brand font, color roles), also follow
   the Mellary Brand Book, starting at
   `/Users/alexwak/Documents/Mellary Brand/Brand Book/00 Брендбук Mellary.md`.
2. Inspect the exact screen or widget and its focused tests.
3. Treat current Flutter code as the source of truth when older notes disagree.
   `DESIGN.md` owns visual details; this skill is the task checklist. Update
   repository skills in `.opencode/skills/`, not another independent rule copy.

Use this skill only for user-facing design and Flutter presentation. Use the
relevant architecture, Dart, persistence, sync, or testing skill for non-UI
work.

## Keep the request in scope

- Treat the user's requested outcome as the acceptance contract.
- Preserve information architecture, copy, density, behavior, and platform
  presentation unless the request requires a change.
- Do not add cards, headings, helper copy, animation, decoration, responsive
  variants, or abstractions as incidental polish.
- Do not repeat a page title, subtitle, helper line, or equivalent context in
  the first content block.
- Inspect compact/wide, light/dark, Ukrainian/English, and Android/iOS variants
  only to the extent affected by the request.

## Use the implementation hierarchy

Use these sources in order:

1. The nearest current feature widget and its tests.
2. Shared Mellary components and tokens.
3. The diary/home screen and active shell navigation as the app-wide visual
   reference.
4. `DESIGN.md` for stable rules.

Key files:

- Theme and routes: `lib/app/theme.dart`, `lib/app/router.dart`
- Adaptive behavior: `lib/core/tracker_adaptive.dart`,
  `lib/core/adaptive_helpers.dart`
- Tokens and motion: `lib/design_system/mellary_*.dart`
- Shared components: `lib/design_system/widgets/`
- Localization: `lib/l10n/app_strings.dart`
- Diary reference: `lib/features/diary/presentation/diary_screen.dart`
- Entry editor: `lib/features/entries/presentation/entry_editor_screen.dart`
- Food UI: `lib/features/food_database/presentation/`
- Photo UI: `lib/features/entries/presentation/photo_focus_screen.dart`

Generated Drift files are not design sources.

## Preserve the product language

- Keep Mellary calm, compact, surface-led, blue-accented, and fast to scan.
- Use Material widgets as implementation primitives, not as the product style.
- Use glucose-zone colors only for glucose meaning.
- Separate surfaces with tone, borders, shape, and spacing; keep elevation at
  zero and avoid gradients, decorative blobs, stock imagery, and shadows.
- Reuse `MellaryColors`, `MellarySpacing`, `MellaryRadii`, `MellaryTypography`, `MellaryMotion`,
  `MellaryCard`, `MellaryButton`, `MellaryTextField`, `MellarySheet`, `MellaryTopBar`,
  `MellaryTabHeader`, `MellaryWordmark`, `MellaryBottomNav`, `MellarySidebar`,
  `MellaryEntryTile`, `FoodThumbnail`, wheel pickers, and `AdaptiveContentBox`.
- The Diary root (Home), Statistics, Graph, and Settings open with
  `MellaryTabHeader`. Statistics, Graph, and Settings keep the 44 px plate,
  `titleLarge` weight-800 title, optional muted `bodySmall` subtitle, and
  trailing controls. Use `spokenSubtitle` for printed units and do not add
  per-tab header variants.
- The Diary root replaces the plate and title text with the blue
  `MellaryWordmark` and has no visible subtitle. Use the bundled brand SVG;
  never retype the logo, recolor its symbol, or pair it with an icon.
- There is no shared `MellaryStatCard`; feature-local analytic cards build on
  `MellaryCard`.
- Use `scheme.mellaryPrimaryContainerAccent` on blue selected backgrounds in dark
  theme. Resolve small text against its composited background with
  `MellaryColors.foregroundOn`; preserve semantic fills/markers separately.
- Every standalone icon plate — entry cards, entry-editor pickers and rows,
  reminders, tab headers, statistics, filters, settings, sync, onboarding —
  uses `MellaryIconPlate`: an opaque `scheme.surface` fill with a 1 px
  full-opacity `scheme.outline` hairline (1.5 px in high contrast), the same
  clearer outline as the compact navigation's selected destination, the wide
  sidebar's selected row, and the statistics metric tiles. The fill gives no edge
  against `surfaceContainer` parents, so the outline carries the plate. Glyphs
  use `MellaryIconPlate.foreground`. Keep `surfaceContainerHighest` for disabled
  and unselected states and `errorContainer` for destructive or error plates;
  never add alpha borders or category tints.
- Follow nearby `material_ui` imports and shared controls. Package primitives
  do not imply a different product language on iOS.

Read exact token values and component geometry from `DESIGN.md` and current
source instead of duplicating them here.

## Adapt without splitting the product

- Compact widths use the user-selected floating or classic fixed
  `MellaryBottomNav`; wide widths use `MellarySidebar`. Keep system text scaling:
  classic items reflow into two columns when label words do not fit; floating
  labels wrap below the active icon. The sidebar's New entry tile carries the
  compact Add fill and glyph colors. Let previews and content clearance grow
  with the panel. The folded iPhone Duo is compact and keeps its icon-only
  trailing panel, including the stacked Back/Save strip on add/edit; the
  unfolded Duo is just a wide window, so it uses the leading integrated
  sidebar and keeps Back and Save at the top bar edges, reserving only the
  native trailing strip.
- Android and iOS use the same width breakpoints and component presentation.
- Keep system text scaling. Reflow headers, numeric fields, stats, legends,
  schedule rows, and palette controls inside their local constraints; do not
  shrink important labels to fix clipping. Check affected 320 dp / 200% text and
  short landscape states. Constrain whole sheets, including handle and header,
  to the available height and keep actions reachable with the keyboard open.
- Preserve the shell's stable `MediaQuery` protection while pushed routes open
  the keyboard.
- Use the same Mellary controls, sheets, dialogs, typography, and motion on
  Android and iOS.
- For iOS/iPadOS work, preserve safe areas, edge-swipe back, Dynamic Type,
  VoiceOver, and keyboard behavior without changing the in-app presentation.

## Follow the motion contract

- Read the motion section of `DESIGN.md`. Different actions use different
  shared transitions; page/tab motion coordinates short entrances of semantic content groups.
- Use `MellarySurfaceTransition`, `MellaryEntranceGroup`, `MellaryPageTransition`, `MellaryTabView`, `mellaryDialogTransition`,
  `MellaryAnchoredReveal`, `mellaryContentTransition` and
  `MellaryPressable` for their defined roles. Keep layout and font sizes
  fixed while cached groups enter in reading order; cap the sequence and
  suppress nested movement. Do not add perspective, circular masks, waves,
  blur or tap-origin tracking. Navigation icons keep fixed horizontal positions;
  the active icon rises smoothly inside one shared icon-only indicator, while
  labels sit outside its fill. Do not bring back full-screen slides. Keep
  filter reveal wrappers mounted
  while collapsed so their first opening animates, and animate expandable
  local blocks (portion rows, section reveals) in both directions with
  `MellaryAnimatedExpansion` instead of showing or hiding them in one frame.
- Keep content mounted across reduced-motion changes and interrupted tab
  handoffs. Transition ticks must not rebuild or lay out page content.
- Preserve fixed hit targets, localized semantics and outgoing-tab exclusion.
  The reduced preference must remove movement and delays, including pop and
  iOS gesture settling. Anchored overlays reverse before removal.
- Floating navigation retains coordinated localized widths, the `surface`
  selection plate, and the single Add tile. Test rapid retargeting, both nav
  styles, sidebar selection and the zero-ticker idle state.
- Android three-button navigation must show the nav panel's
  `surfaceContainerHigh` fill, not a white system strip, but only while the
  compact panel is actually on screen: keep the Flutter scrim and the
  `mellary/system_navigation` window color on the panel fill for shell tabs,
  and on the neutral theme bar for pushed workspaces, dialogs, onboarding, and
  wide layouts. Gesture navigation stays transparent, and a fullscreen dark
  layer stays black.

## Protect entry-editor performance

- Keep controllers, focus nodes, formatters, scroll controllers, global keys,
  and stable lists out of repeated build paths.
- Update only the affected field or block while typing.
- Avoid page-level keyboard inset animation, autofocus, broad `setState`, and
  repeated heavy work in `build`.
- Preserve the configurable field order and wide two-column assignment.
- Make food and medication rows respond to local column constraints.

## Follow current feature patterns

### Diary and graph

- Diary entries use compact `MellaryEntryTile` cards, swipe actions, semantic
  glucose panels, optional photos, and a food footer behind the card.
- `EntryFoodSection` announces the food count and expands into serving and carb
  rows. Keep the visible tab tappable despite the overlapping render layout.
- Diary text search includes notes and food names. Food filtering uses stable
  sync IDs; quick-food options deduplicate by normalized name.
- Graph entry details show ketones and reuse the expandable food footer.
- Two-finger pinch changes the visible time range within 4–14 hours (10 hours by
  default), keeps the pinched timestamp under the fingers, and adapts time-axis
  labels to the selected range.

### Entry editor

- Food selection adjusts the existing carb field in the active regional unit.
  Replacement and removal subtract the previous food contribution before
  applying the new one.
- Quick/simple food capture supports carbs per portion or per 100 g, with a
  value-preserving basis switch, consumed amount, and optional photo. Use
  `implement-food-entry` for portion validation and canonical carbohydrate math.
- Medication choices are compact selectable cards with form icon, summary,
  editable enabled quantity, and the shared switch.
- Entry photos support camera/gallery selection, focal crop, full-screen
  viewing, replacement, and removal. Draft removal must retain the stored file
  until successful save and reference-aware cleanup.

### Food database and photos

- Reuse `FoodDatabaseContent` for the standalone settings screen and entry
  selection sheet.
- Keep the standalone two-column list breakpoint at 720 px of local content
  width; keep selection mode single-column.
- Simple food editing covers name, carb unit, serving unit/weight, amount,
  extra familiar servings, and photo. Detailed mode adds per-100 g nutrition.
  Switching modes must preserve values.
- `FoodThumbnail` decodes at rendered width only. Do not add `cacheHeight`,
  which distorts non-square sources.
- Food image picking uses 70% quality and 1280 px maximum width.
- Keep entry and food images in their app-owned directories. Backup and sync
  must materialize sender images into receiver-local paths.

### Settings and reports

- The settings root keeps language and theme as header actions and presents four
  compact hubs: entries/reminders, food/treatment, data/reports, and
  display/accessibility. Local sync is a row in the data/reports hub.
- Diary setup is split between entry setup (regional settings, thresholds,
  schedule, custom categories) and reminders. Food/treatment contains food
  database and insulin/medication types. Data/reports contains PDF,
  backup/restore, and local sync.
- Hubs use `MellaryTopBar`, `AdaptiveContentBox`, `MellarySettingsSection`, and the
  shared `SettingsNavigationRow`; leaf paths remain stable for direct links.
- The PDF journal combines selected food with notes and omits the ketones
  column when the selected period has no ketone readings. Diary/stats/PDF
  presets share the calendar contract.
- Sync pairing displays the complete comparison code before import consent.
  Preserve distinct cancellation, committed, and unknown-remote outcomes.

## Follow modal action patterns

- Build modal footers only from `MellaryDialogActions`/`MellaryDialogAction`; never
  hand-build `Row`/`Wrap` footers or stack short pairs as full-width buttons.
- The standard pair spreads edge-to-edge: quiet Cancel at the left edge,
  commit action at the right edge. Wrapped rows group right-aligned with a
  4 px gap; a lone action stays right-aligned. No left-edge strays.
- Center action rows only for explicitly centered consent sheets (incoming
  sync request). Do not center regular dialog pairs.
- Use `stack: true` only for decisions with distinct risk levels: order is
  recommended safe (`primary`), destructive, then quiet Cancel last. Short
  equal peers never stack. Import preview is the reference implementation.
- The recommended safe scenario (merge/add/apply) takes the `primary` role;
  a quiet outlined `alternate` next to a destructive action misreads as
  disabled or secondary.
- Keep one dismissal path per modal: header close or footer Cancel, not both.
- Before handoff, verify modal footers in Ukrainian/English, narrow width and
  large text scale (wrap, no lone left button), light/dark, and focused
  semantic order.

## Localize and expose semantics

- For tap-target fixes, follow the shared 48×48 dp minimum in `DESIGN.md`;
  preserve icon sizes and keep sibling targets from overlapping.
- Put visible copy and semantics in `AppStrings` with Ukrainian and English
  variants.
- Respect glucose, carb, food serving, insulin, date, and time preferences.
- Keep compact visual medical units but provide expanded localized spoken
  units.
- Expose each composite medical value once. Prevent duplicate descendant
  announcements.
- Give custom controls roles, values, selected/toggled/expanded states, actions,
  focus containment, and a dismissal path.
- The food expansion tab exposes button role, food count, expanded state, and
  expand/collapse hint. Photo semantics appear only when a valid image action
  exists.

## Validate

For documentation-only edits, validate links, paths, and skill structure; do not
run the Flutter suite.

For UI code changes:

1. Run `dart analyze <changed paths>`.
2. Run the nearest widget test only when structure or semantics changed; a copy,
   icon, color, or spacing edit needs no test run.
3. Run `flutter analyze` and the affected test subtree only when the change
   touches shared design-system primitives, router, theme, or l10n formatting;
   the full suite only for Tier 2 work per `mellary-validation`.
4. Test the affected compact/wide, Android/iOS, light/dark, localization, and
   semantics states.
5. For entry-editor changes, verify add/edit/copy, keyboard show/hide, field
   order, save/delete/back, and any affected food or photo flows.
