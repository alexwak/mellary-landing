---
version: 1.8
name: mellary-flutter-design-system
updated_from_code: 2026-10-25
description: >
  Mellary is a multilingual diabetes diary with a calm, compact,
  data-first interface. The Flutter app uses custom Mellary tokens and widgets
  rather than a Material 3 product style. Android and iOS use the same Mellary
  presentation, component geometry, controls, typography, and motion. Compact
  layouts offer one rounded, bottom-docked navigation. Tracker
  Blue anchors interactive UI, glucose zone colors are semantic only, and wide
  layouts use a dense sidebar.
---

# Mellary Design System

Mellary is a medical diary, not a marketing product. The interface must help a
person quickly record and review glucose, carbs, food portions, insulin,
medications, notes, photos, reminders, trends, reports, import/export, and local
sync without visual noise.

The current Flutter code is the source of truth. This document reflects the
active implementation in `lib/app`, `lib/core`, `lib/design_system`, and
`lib/features`.

When this document, an older design note, and the implementation disagree,
inspect the closest current widget and its tokens before changing the UI. Keep
this document focused on stable design rules; record feature-specific behavior
in the relevant feature code and tests.

For brand decisions (wording tone, logo, Melly mascot, brand font, color
roles), also follow the Mellary Brand Book, starting at
`/Users/alexwak/Documents/Mellary Brand/Brand Book/00 Брендбук Mellary.md`.
This document and the Flutter code stay the source of truth for the implemented
interface; when the implementation and the Brand Book disagree, preserve
existing app behavior and record the discrepancy for clarification instead of
redesigning silently.

## Design Principles

- Keep the UI calm, compact, white/surface-led, and blue-accented.
- Make health data easy to scan before adding explanatory copy. Each heading,
  label, or helper line must contribute information absent from its context.
- Compact density yields to readable system-scaled text and reachable actions;
  grow or reflow the layout instead of shrinking essential content.
- Treat every supported language as a first-class product language. Keep visible
  text, units, dates, and times fully localizable.
- Use custom Mellary widgets and tokens before one-off Material styling.
- Use the current diary/home screen and adaptive shell navigation as the
  primary visual baseline for the application. Their density, surface tones,
  asymmetric shapes, icon tiles, borders, typography hierarchy, and selected
  states should make other features feel like parts of the same product.
- Material 3 is an implementation layer, not Mellary's product language. Do not
  make new screens look like a generic Material demo.
- Keep the in-app presentation identical on Android and iOS. Platform-specific
  code is reserved for unavoidable OS integration such as permissions, system
  bars, notifications, file access, and back gestures.
- Keep glucose zone colors semantic. Never use them as decoration.
- Prefer borders, surface tone changes, and spacing over shadows.
- Preserve Android and iOS behavior, especially entry editor performance and
  keyboard handling.
- Do not redesign screens during maintenance, optimization, or bug-fix work.

## Intent Before Design

Design guidance applies only inside the scope of the user's request. A design
skill is not permission to redesign an adjacent surface or to add visual ideas
that were not requested.

- Identify the exact screen, component, state, and platform named by the user.
  Leave neighboring flows unchanged unless they must change for correctness.
- Preserve the current information architecture, density, interaction model,
  copy, and component hierarchy when the request is a bug fix, optimization,
  localization change, or narrow visual adjustment.
- Prefer editing the nearest existing component and tokens over creating a new
  design direction or generalized abstraction.
- Do not add animation, decoration, onboarding, helper copy, cards, sheets,
  controls, responsive modes, or platform divergence unless the request or an
  observed correctness/accessibility issue requires it.
- When a supplied screenshot, mockup, or explicit instruction conflicts with a
  generic recommendation in this document, follow the supplied target while
  preserving medical safety, accessibility, localization, and data integrity.
- Validate the requested state first. Broader visual consistency checks may
  identify follow-up suggestions, but do not silently turn those suggestions
  into code changes.

## Platform Design Direction

Mellary uses one visual and interaction language on Android and iOS.

The current app uses `material_ui` primitives wrapped or styled through Mellary
components and tokens, with `cupertino_ui` where already required. Preserve
nearby import conventions; package choice does not define a separate iOS look.
On iOS and iPadOS, still respect
safe areas, the home indicator, keyboard behavior, Dynamic Type, VoiceOver, and
system back gestures without changing the in-app visual presentation. Preserve
Android keyboard stability, especially in the entry editor.

### Shared Interaction

- Use the existing helpers in `lib/core/adaptive_helpers.dart` for dialogs,
  pickers, and confirmation flows.
- Keep the decision, copy, widget type, geometry, and styling shared across
  Android and iOS.
- Do not introduce feature-local platform presentation branches.

## Source Files

- App/theme: `lib/app/mellary_app.dart`, `lib/app/router.dart`,
  `lib/app/theme.dart`
- Adaptive layout: `lib/core/tracker_adaptive.dart`,
  `lib/core/adaptive_helpers.dart`
- Tokens: `lib/design_system/mellary_colors.dart`,
  `lib/design_system/mellary_typography.dart`,
  `lib/design_system/mellary_spacing.dart`,
  `lib/design_system/mellary_radii.dart`,
  `lib/design_system/mellary_motion.dart`,
  `lib/design_system/mellary_transitions.dart`,
  `lib/design_system/mellary_page_route.dart`
- Shared widgets: `lib/design_system/widgets/`
- Localization and visible copy: `lib/l10n/app_strings.dart`
- Primary visual references: `lib/features/diary/presentation/diary_screen.dart`,
  `lib/design_system/widgets/mellary_bottom_nav.dart`, and
  `lib/design_system/widgets/mellary_sidebar.dart`
- Feature references: the nearest current entry editor, graph, stats, settings,
  food database, sync, or onboarding screen under
  `lib/features/*/presentation/`
- Food/photo references:
  `lib/features/food_database/presentation/food_database_sheet.dart`,
  `lib/features/food_database/presentation/food_thumbnail.dart`,
  `lib/features/food_database/presentation/entry_food_section.dart`, and
  `lib/features/entries/presentation/photo_focus_screen.dart`

Generated files such as Drift output are not design sources.

### Visual Reference Hierarchy

When creating or redesigning a screen, begin with the diary/home screen and the
active adaptive navigation component. Reuse their calm surface-led hierarchy,
compact spacing, asymmetric containers, quiet icon plates, quiet borders, and
clear selected states through existing tokens and widgets. Then use the nearest
feature screen for workflow-specific structure and behavior.

This is a visual reference hierarchy, not a requirement to place diary content
or shell navigation on every route. Pushed/detail screens keep their own top
bars, back behavior, forms, platform conventions, and task-specific hierarchy.

## Colors

Source: `MellaryColors` in `lib/design_system/mellary_colors.dart`.

### Brand And Surface Tokens

| Token | Hex | Use |
|---|---:|---|
| `trackerBlue` | `#5C89C7` | Brand accent and light primary text, filled controls, and non-text artwork |
| `trackerBlueText` | `#3566A3` | Legacy darkened light primary, no longer used |
| `trackerBlueDark` | `#5C89C7` | Dark theme primary |
| `trackerBlueContainer` | `#DCE8F7` | Selected rows, card backdrops, and other `primaryContainer` fills |
| `trackerBlueTint` | `#EEF4FB` | Tertiary container and pale blue fills |
| `trackerSky` | `#8FB1DB` | Secondary blue accent, charts/summaries |
| `trackerSkySoft` | `#D7E4F4` | Soft sky support tone |
| `trackerNavy` | `#243B59` | Secondary/on-primary-container text |
| `trackerInk` | `#1E2733` | Main light theme text |
| `trackerMuted` | `#5F6F85` | Muted labels and secondary text |
| `trackerOutline` | `#D9E1EC` | Light borders and dividers |
| `trackerBackground` | `#FFFFFF` | Light scaffold/splash background |
| `trackerSurface` | `#FFFFFF` | Cards, inputs, sheets |
| `trackerSurfaceRaised` | `#F8FAFD` | Light `surfaceContainer` |
| `trackerSurfaceVariant` | `#F1F5FB` | Light high containers |
| `trackerSurfaceStrong` | `#E7EFF8` | Light secondary container |
| `statsSeriesBlue` through `statsSeriesRose` | - | Distinct categorical series in non-glucose statistics |

### Dark Theme Tokens

| Token | Hex | Use |
|---|---:|---|
| `trackerBackgroundDark` | `#0A0E15` | Reserved dark background tone |
| `trackerSurfaceDark` | `#0E141E` | Dark `surface` |
| `trackerSurfaceRaisedDark` | `#121A26` | Dark `surfaceContainer` |
| `trackerSurfaceVariantDark` | `#18202E` | Dark high containers |
| `trackerOutlineDark` | `#2E3A4E` | Dark borders and dividers |

Dark theme text comes from the `ColorScheme`: `onSurface #F5F7FB` and
`onSurfaceVariant #C4CEDC`.

### Compact Navigation Tokens

| Token | Hex | Use |
|---|---:|---|
| `navIconAccent` | `#4F8BCB` | Selected destination icon in both themes |
| `navAddFill` | `#DAE8F9` | Light Add button fill |
| `navAddFillDark` | `#346190` | Dark Add button fill |
| `navAddIcon` | `#4C8ACC` | Light Add glyph |
| `navAddIconDark` | `#DBE7F9` | Dark Add glyph |

The selected indicator is one `surface` plate with a quiet outline. Every icon
tile uses the same quiet plate, so lifted white content reads as one family
rather than as a separate blue fill. The Add action is the largest control in
the panel and keeps its own `navAddFill` tile, so the main action reads first by
size and tone rather than by being the only tinted block. The wide sidebar's
New entry action carries the same fill and glyph colors.

For selected controls and `primaryContainer` fills (selected rows, tabs, and
banners), do not put `primary` text or icons directly on the container in dark
theme. Use `scheme.mellaryPrimaryContainerAccent` for foreground content on
`primaryContainer`/blue selected backgrounds unless a component has a stronger
semantic foreground token.

### Icon Plates

Every standalone icon plate — entry cards, the entry editor's picker, reminder,
photo, and medication rows, tab headers, statistics headers and medication rows,
diary filters, settings rows, reminders, sync, and onboarding — uses the
same plate as the compact navigation's selected destination: an opaque
`scheme.surface` fill with a 1 px `scheme.outline` hairline (1.5 px in high
contrast). The outline stays at full opacity — the same clearer hairline as the
wide sidebar's selected row and the statistics metric tiles — because a
`surface` plate sits on near-white `surfaceContainer` cards and sheets, where
the fill alone gives no edge. `MellaryIconPlate.decoration` is the shared
implementation; glyphs use `MellaryIconPlate.foreground`, the `navIconAccent`
blue resolved at 3:1 against `surface`.

- Keep the fill opaque `surface`; the plate lifts from tinted cards and panels
  through its outline, not through a colored fill.
- Plate geometry stays local: size (28–72 px), radius, icon size, and optional
  badge follow the host row. The plate treatment is the shared part.
- Neutral states keep `surfaceContainerHighest` with an `onSurfaceVariant`
  glyph, still inside the same outline.
- Destructive or error plates keep `errorContainer` with `error` /
  `onErrorContainer` foregrounds.
- Selected rows may keep their `primaryContainer` fill; a plate on top stays the
  quiet `surface` plate.
- Never tint plates by entry category, glucose zone, or chart series; the
  meaning stays in the glyph and value.

### Glucose Zone Colors

| Token | Hex | Meaning |
|---|---:|---|
| `zoneTarget` | `#2D8A4A` | Target glucose range |
| `zoneHigh` | `#E08B17` | Above target |
| `zoneHyper` | `#D94B55` | Hyperglycemia / light theme error |
| `zoneLow` | `#0072B2` | Below target |
| `zoneHypo` | `#7E57C2` | Hypoglycemia |

Use full opacity for text, icons, and strokes. Use reduced opacity for fills,
for example `withValues(alpha: 0.14)` in glucose pills. `zoneHyper` is also
the light theme `error` color; dark theme error uses `#FFB3B8`.

### Color Rules

- Tracker Blue is the only brand-level "act now" color.
- Use the dedicated stats-series palette for categorical non-glucose breakdowns;
  do not use glucose zone colors or pale container colors for their markers.
- Do not add gradients or decorative color blobs.
- Use `ColorScheme` roles from `buildMellaryTheme()` when possible.
- Add dark equivalents for any new custom semantic color.
- Resolve foregrounds against the actual composited background: at least 4.5:1
  for ordinary text and 3:1 for large text (24 dp regular or 18.66 dp bold).
  Use `MellaryColors.foregroundOn`; blend translucent fills over their parent first.
  Keep status fills/markers separate from readable text so palette meaning and
  stored colors remain stable. `readableColorForScheme` is for markers and large
  values on a plain surface, not small labels on tinted panels.
- Use `scheme.outlineVariant.withValues(alpha: 0.42..0.54)` for quiet
  borders, matching existing cards, settings rows, nav, and sidebar.
- Icon plates, the selected navigation indicator, the wide sidebar's selected
  row, and the statistics metric tiles use the full-opacity `scheme.outline`
  hairline instead: their `surface` fill matches the parent surface, so a
  translucent border would disappear.

## Typography

Source: `MellaryTypography.textTheme`.

The app uses the platform default Material font stack. There are no custom font
assets in the theme.

| Style | Size | Weight | Height | Main use |
|---|---:|---:|---:|---|
| `displaySmall` | 38 | 700 | `44/38` | Large values |
| `headlineLarge` | 32 | 700 | `38/32` | Prominent screen headings |
| `headlineMedium` | 28 | 700 | `34/28` | Main section/screen headings |
| `headlineSmall` | 24 | 600 | `30/24` | Value emphasis, entry glucose |
| `titleLarge` | 22 | 600 | `28/22` | Top bars, sheets, dialogs |
| `titleMedium` | 18 | 600 | `24/18` | Entry/category/list titles |
| `titleSmall` | 15 | 600 | `20/15` | Compact card titles |
| `bodyLarge` | 16 | 400 | `24/16` | Longer copy |
| `bodyMedium` | 14 | 400 | `20/14` | Default body/list detail text |
| `bodySmall` | 12 | 400 | `18/12` | Captions, timestamps |
| `labelLarge` | 14 | 600 | `20/14` | Buttons, sidebar rows, active bottom-nav labels |
| `labelMedium` | 12 | 500 | `18/12` | Stat labels |
| `labelSmall` | 11 | 500 | `16/11` | Small labels and group headers |

Rules:

- Letter spacing is always `0`.
- Weight `800` is allowed only for isolated medical/data emphasis such as
  glucose values, stat values, and a few screen headers.
- Keep text compact at its normal scale. Do not introduce hero-scale typography
  inside operational screens.
- Preserve `MediaQuery.textScalerOf(context)`, including nonlinear scaling.
  Measure localized text where necessary and let rows wrap or stack. Essential
  numbers, units, actions, and the active destination must remain readable at
  200% text on a 320 dp window. Do not use `FittedBox`, forced `TextScaler`, or
  a lower font size to hide an overflow.

## Spacing

Source: `MellarySpacing`.

| Token | Value | Use |
|---|---:|---|
| `xxs` | 2 | Tiny inline gaps |
| `xs` | 4 | Tight text/icon gaps |
| `sm` | 8 | Inner row spacing |
| `md` | 12 | Horizontal element gaps |
| `lg` | 16 | Section/card rhythm |
| `xl` | 18 | Screen vertical padding |
| `xxl` | 20 | Default card padding, phone horizontal padding |
| `xxxl` | 24 | Larger bottom/content spacing |
| `screenHorizontal` | 20 | Default compact screen horizontal padding |
| `screenVertical` | 18 | Default screen top padding |
| `sectionGap` | 16 | Gaps between major blocks |
| `bottomNavHeight` | 70 | Minimum compact bottom navigation height; measured content may grow |
| `bottomNavBottomSpacing` | 8 | Bottom nav gap from safe area |
| `bottomNavClearance` | 16 | Extra scroll clearance behind floating nav |

Use `MellarySpacing.screenHorizontalOf(context)` and
`MellarySpacing.screenPaddingOf(context)` for responsive padding. Use
`MellarySpacing.bottomContentPadding(context, includeFloatingNav: true)` for
scrollable compact screens that can pass behind the bottom nav.

## Radius And Shape

Source: `MellaryRadii`.

| Token | Value | Use |
|---|---:|---|
| `extraSmall` | 14 | Small containers |
| `small` | 18 | Back buttons, small controls |
| `medium` | 24 | Pills and medium blocks |
| `large` | 30 | Larger rounded containers |
| `extraLarge` | 38 | Bottom sheet top corners |
| `pill` | 999 | Drag handles, infinite pills |
| `card` | TL 28 / TR 28 / BL 20 / BR 34 | `MellaryCard` signature shape |
| `mediumShape` | TL 24 / TR 24 / BL 18 / BR 28 | Secondary asymmetric blocks |

Buttons and text fields use uniform `BorderRadius.circular(22)`. Sidebar rows
and nav indicators commonly use `16..32` px based on container size.

## Elevation

Mellary is a zero-elevation system:

- FAB elevation is `0`.
- `CardThemeData.elevation` is `0`.
- Bottom sheets have `elevation: 0`.
- Bottom nav and sidebar separate with borders and placement, not shadows.

Use surface tone changes and hairline borders for depth.

## Motion

Sources: `MellaryMotion`, `mellary_transitions.dart`, `mellary_page_route.dart`,
`MellaryTabView` and `MellaryPressable`.

Shell tabs and pushed pages share the original Mellary transition: the incoming
surface fades, rises 8 dp and scales from 0.94 to its final size.
The reference is the separately timed content reveals in Studio Merge and
short, decelerating local feedback in Plnty (Awwwards animation collection,
reviewed 2026-09-06). Adapt the rhythm to a daily app, not their long website
intros. Android and iOS share the same presentation.

| Action | Movement | Enter / exit |
|---|---|---|
| Detail page | Shared fade, 8 dp rise and 0.94→1 scale | 360 / 240 ms |
| New or existing entry | Shared fade, rise and scale; returning replays the cached shell entrance without locating or scrolling to a diary card | 360 / 240 ms |
| Shell tab | Selected tab switches immediately, then its complete surface fades, rises and scales into place; rapid switches continue the current reveal | 360 ms compact / 200 ms sidebar |
| Dialog or picker | One compact content group settles through its own clip | 200 / 140 ms |
| Anchored menu | Unfold from the source alignment using a growing paint clip; text stays full-size | 180 / 120 ms |
| Local content | In-place fade; expansions reveal layout space | 200 ms; expansion 180 ms |
| Settings column | New column fades in while columns resize to their new widths; on back it fades out in place while the strip glides horizontally to the remaining columns | 200 / 180, widths and glide 200 ms |
| Diary filters | Bottom sheet uses shared modal timing; the tune icon stays upright and highlights without an extra fill | Shared sheet timing |
| Press | Depress by 3 dp, then return with a small overshoot | 70 / 200 ms |
| Navigation icons | Icons keep fixed horizontal slots; the active icon rises inside its icon-only indicator while neighbours keep their horizontal positions | 360 ms |

Use semantic tokens from `MellaryMotion`; the short/medium duration scale remains
available for small feature-local changes. Page and tab motion uses
`smoothEase`; menu and data motion uses monotonic `standardDecelerate` curves.
Layout and font sizes stay fixed; content groups settle to an identity transform. `springReturn` is reserved
for press and filter-icon feedback; never apply overshoot to medical values, opacity or layout
sizes. Bottom navigation keeps every icon in a fixed horizontal slot. One
selection timeline animates the active icon's vertical rise, the fixed icon
indicator's paint, the active-label reveal and its opacity; every destination
uses the same indicator size. The panel width and height stay fixed while
changing tabs, and only the active label remains visible at rest. Icons never
hop or move sideways; inactive destinations stay centred and neighbours keep
their horizontal positions. The original right-side Duo sidebar indicator
translates in paint over 180 ms while its rows stay fixed. The integrated lead
panel instead changes the selected row fill in place without movement; reduced
motion settles both immediately.

### Rendering budget

- `MellarySurfaceTransition` fades the stationary frame and distributes a shared
  timeline to `MellaryEntranceGroup` without rebuilding descendants on ticks.
  Groups move at most 14 dp through a rectangular paint clip, with opacity.
  Three starts at 0%, 12%, 24% finish at 76%, 88%, 100% of the same timeline.
  Cap the order at two; do not cascade every row in a long list. Nested groups
  suppress additional motion so transformations never accumulate.
- Explicit groups remain available for late asynchronous content through
  `MellaryReadyEntrance` and for local feature transitions. Shell tab and pushed
  route handoffs move the complete cached surface, so their nested groups stay
  settled instead of replaying a second animation.
- No perspective, full-screen slides, circular masks, wave painters, blur,
  animated shadows or container Hero flights. The shared navigation transition
  is the only route-level scale and is capped at 0.94→1. Keep hit regions fixed
  while paint moves. No timers or scroll-driven replay.
- Pushed routes and entry workspaces use `MellaryNavigationTransition` over one
  cached subtree. Back gestures scrub the same fade/rise/scale; button back and
  a successful entry save reverse it from the current value. Do not add rounded
  clips, geometry lookup, or automatic diary scrolling. Entry returns also
  drive the cached shell through the shared entrance on the same route timeline;
  other pushed pages and overlays leave the shell stationary.
- Cache stable page subtrees behind repaint boundaries. Transition ticks must
  not rebuild or lay out page content. Only local expansion is allowed to change
  surrounding layout; keyboard insets never drive a page animation.
- `MellaryTabView` retains page state in one `IndexedStack`. A destination switch
  replaces the visible child immediately. Settled tabs start a new entrance;
  rapid handoffs continue the current progress without fading back to zero.
  Outgoing tabs never paint or receive input during the handoff.
- Previously visited hidden tabs mute their tickers; Riverpod also pauses their
  subscriptions. Keep initial pre-warming active so the first graph visit has
  ready data.
- Press feedback reuses the actual button/InkWell state controller, including
  cancellation, keyboard focus and disabled behavior. Keep its hit region and
  layout stationary. No decorative animation repeats while idle.
- Diary rows mount in place with no per-row entrance: replaying every row on
  tab returns is visible jank in long lists. A new entry finishes the diary's
  sliver and statistics rebuild behind the fully visible editor before the
  shared route transition reverses. Do not animate medical readings numerically.

### Accessibility and integration

- `MellaryMotionScope` resolves the native system preference or persisted “Reduced”
  override above the navigator and overlays. The override stays device-local.
  Refresh native iOS Reduce Motion / Android animator scale on resume and
  accessibility events; transient Flutter flags do not replace that preference.
- Reduced mode removes spatial motion and transition delays using the same
  widget structure, preserving fields, focus, scroll positions and tab state.
  Pops and cancelled/vetoed iOS back gestures must finish without delay.
- The custom iOS back gesture remains interactive and respects `PopScope`.
  While dragging, it drives the shared navigation transition.
- All dialogs use the shared compact group entrance and retain captured themes, safe
  areas, localized barriers and closed-loop focus traversal. A dialog or menu
  must not animate its underlying page.
- Opening diary filters does not activate or replace the search field; an
  already-active search retains its controller and focus state. The sheet uses
  shared modal timing. `MellaryAnimatedExpansion` hides the diary overview
  behind search or filters and releases collapsed content after its exit.
- Statistics and the entry editor use `MellaryReadyEntrance` so asynchronously arriving content gets
  its own complete entrance after layout, even if the route timeline advanced
  while charts were being prepared. The route fades the page frame;
  ordinary data/period updates do not replay the content entrance.
- Framework bottom sheets and menus receive explicit shared animation timing
  through `animationStyleOf`. Loaders and local data switchers use
  `mellaryContentTransition`; anchored overlays use `MellaryAnchoredReveal`. Onboarding
  steps use a sequential in-place fade with no spatial motion: the outgoing
  step fades out (120 ms) and only then the incoming step fades in (200 ms),
  so headings never overlap.

## Adaptive Layout

Source: `TrackerAdaptiveState` in `lib/core/tracker_adaptive.dart`.

| Width class | Width | Shell | Content max | Horizontal padding |
|---|---:|---|---:|---:|
| Compact | `< 600` dp | Bottom nav + body | infinite | 16 / 20 |
| Medium | `600–840` dp | Leading integrated 64 dp sidebar + content | 960 | 32 |
| Expanded | `> 840` and `<= 1200` dp | Leading integrated 200 dp sidebar + content | 960 | 32 |
| Large | `> 1200` dp | Leading integrated 200 dp sidebar + content | 840 | 32 |

Compact horizontal padding:

- `< 360`: 16 px
- `< 600`: 20 px
- otherwise: 32 px

Form max width is `760` on medium/expanded/large and `980` on compact.
Supporting pane width is `360` on medium/expanded and `420` on large. Width
classes are identical across platforms; no 480 dp iPhone landscape promotion.

Use local `LayoutBuilder` constraints inside forms, sheets, columns, and cards.
Headers and short-window content take their height from content. Scrolling must
keep primary actions reachable after text reflow and keyboard insets. Food
sheets constrain the whole `MellarySheet`, including its handle/header, to the
available modal height rather than bounding only the inner form.

### Compact Shell

- Folded iPhone Duo with a vertical right system strip uses the existing
  icon-only `MellarySidebar` in that strip, below the native reserved status
  region (including its interaction margins), instead of bottom navigation.
  The panel hugs its buttons with the existing 12 dp inner vertical padding;
  it does not stretch to the bottom of the screen.
  Detect the strip synchronously from the window's own insets — iOS, no top
  safe area, a trailing inset of at least 64 dp — so the shell chooses Duo
  chrome on its first frame and never renders phone bottom navigation while
  the native read is in flight or unavailable. UIKit's reserved region sets
  the vertical offset once it describes the strip; a legacy top-strip frame is
  rejected and the measured 160 dp region is used instead, so the panel keeps
  clearing the indicators without waiting on the channel.
  Read the region from UIKit rather than guessing the Wi-Fi indicator height;
  preserve the body's right safe area and the home-indicator inset. Left
  content starts at the hole-punch camera top (37x37, 29pt inset; 466x678
  folded outer and 951x669 unfolded inner landscape both carry right 84,
  top 0, bottom 34) instead of the screen edge; the folded sidebar stays
  below the full 160pt status region. The strip rule has no portrait gate:
  any compact Duo window with the strip — portrait or landscape — keeps this
  chrome instead of bottom navigation. Unfolded windows leave this compact
  panel and use the leading tablet navigation of the Wide Shell instead,
  reserving only the native trailing strip. Other compact windows retain
  their selected bottom navigation.
- Both surface styles use `Scaffold(extendBody: false,
  resizeToAvoidBottomInset: false)` so content ends above the measured panel.
- Body retains Diary, Graph, Settings and Statistics through `MellaryTabView`,
  stable MediaQuery and the shared transition. Statistics is a primary tab at
  every width and keeps navigation visible, with no detail-page Back action.
  Custom periods, charts, and scroll state remain mounted between tabs.
- Navigation has one rounded, horizontally inset, bottom-docked panel; there is
  no style selector in onboarding or accessibility settings. The stored
  `bottomNavStyle` preference and its backup field stay readable for
  compatibility with older backups, but they no longer change the visible
  chrome.
- The panel uses a solid `surfaceContainerHigh` fill; the centered Add action
  is the panel's only tinted tile and its largest control.
- It has 26 dp top corners, a quiet outline, and no bottom gap beyond the
  actual system safe area. Content needs no floating-nav clearance.
- The order is Home, Statistics, Add entry, Graph, Settings. Add is a centered,
  56 dp accent-tinted rounded-square button with a 24 px accent plus, a
  localized tooltip and semantic label, and no visible label.
  Only the selected destination displays a label; inactive destinations remain
  icon-only with full localized semantics. Equal group extents, not mirrored
  item widths, keep Add at the exact viewport center. Labels appear beside the
  active icon when every localized destination fits its half, otherwise below
  it with full wrapping. Very large text reflows each group vertically only
  when measuring proves that arrangement is shorter or needed for 48 dp targets.
  The logical traversal order stays unchanged in every arrangement.

### Wide Shell

- `Row` with a full-height, leading integrated `MellarySidebar` and an
  `Expanded` content area. Widths 600–840 dp inclusive use 64 dp icon navigation;
  widths above 840 dp use 200 dp labeled navigation. These are the pre-Duo
  width boundaries, identical on Android/iOS and in both orientations.
- An unfolded iPhone Duo is a wide window like any other: it keeps this
  leading integrated sidebar and does not put navigation in its native
  vertical right strip (84 dp, no top inset, 29 pt hole-punch camera top).
  The strip stays reserved as an empty trailing gap while its status
  indicators paint there, and the sidebar starts its rows at the camera edge
  so navigation never sits under the hole punch.
- The sidebar uses a softly toned `surfaceContainer` background, a quiet
  trailing border and no outer capsule or floating margins. New entry and
  Home/Statistics/Graph sit at the top in that order; Settings sits at the
  bottom when height permits. All actions remain reachable by scrolling in
  short windows.
- Home has one chronological scroll stream containing search, active reminders,
  fired notification highlights, and entries, in that order, with no statistics
  card. Full analytics lives at `/stats`, a retained destination shared across
  all widths. Diary width follows `AdaptiveContentBox`; do not fill the released
  space with another pane.
- Settings keeps a single-column hub list. On tablet, an opened hub or leaf
  appears in an adjacent column to the right (420 dp columns, 8 dp gutters,
  compact 16 dp column insets; two columns shrink to share the viewport so
  the new one is never clipped, three or more scroll horizontally) while
  parent columns stay visible; header language/theme actions remain.
- Graph content stays unchanged and retains `AdaptiveContentBox` constraints.
- Statistics retains custom period and scroll state across tablet destination
  switches and width changes. Narrowing an open Statistics page keeps `/stats`
  visible with the compact Statistics tab selected instead of redirecting Home.
- Pushed ordinary tablet pages use their normal top-bar Back and system safe
  areas; they do not reserve an empty Duo action strip.
- The add/edit entry page keeps Back at the leading edge and the compact Save
  tile at the trailing edge of its top bar on tablets, the unfolded Duo, and
  phones. Only the folded Duo moves both actions into a stacked panel inside
  its native trailing strip, and wide windows never reserve that strip for
  page actions.
- A genuine iOS trailing system strip remains a native integration exception
  for compact windows: preserve the folded Duo's compact right-hand panel,
  camera/status-region offsets and side Back on compact detail pages. Unfolded
  Duo windows keep the leading tablet navigation and the ordinary top-bar Back
  on pushed pages, and ordinary tablet windows never inherit this exception.

### Keyboard Stability

The shell wraps tab content in `_StableMediaQuery`. While the keyboard is open
on a pushed route, shell tabs continue receiving cached hidden-keyboard
`MediaQueryData`, preventing expensive rebuilds of the diary/graph/settings
body.

Do not remove this wrapper without replacing the performance protection.

## Navigation

Source: `lib/app/router.dart`.

Routes:

| Path | Screen |
|---|---|
| `/onboarding` | `OnboardingScreen` |
| `/` | `DiaryScreen` in shell |
| `/graph` | `GraphScreen` in shell |
| `/settings` | `SettingsScreen` in shell; four thematic hub entries |
| `/settings/diary` | `DiarySettingsScreen` |
| `/settings/food-treatment` | `FoodAndTreatmentSettingsScreen` |
| `/settings/data` | `DataSettingsScreen` |
| `/settings/accessibility` | `AccessibilitySettingsScreen` |
| `/settings/regional` | `RegionalSettingsScreen` |
| `/settings/thresholds` | `ThresholdSettingsScreen` |
| `/settings/schedule` | `ScheduleSettingsScreen` |
| `/settings/custom-categories` | `CustomCategoriesSettingsScreen` |
| `/settings/food-database` | `FoodDatabaseScreen` |
| `/settings/insulin-types` | `InsulinTypesSettingsScreen` |
| `/settings/import-export` | `ImportExportScreen` |
| `/settings/pdf-report` | `DoctorReportSettingsScreen` |
| `/settings/sync` | `SyncScreen` |
| `/settings/reminders` | `RecurringRemindersScreen` |
| `/stats` | retained Statistics destination on all screen sizes |
| `/entry/new` | new `EntryEditorScreen` |
| `/entry/:entryId` | edit `EntryEditorScreen` |

Router rules:

- Onboarding redirects protect all app routes until setup is completed.
- Once setup is completed, `/onboarding` redirects to `/`.
- Route constants live in `abstract final class` route holders.
- Re-tapping the selected Diary destination scrolls the diary to top.
- Compact action order is Home, Statistics, New entry, Graph, Settings;
  New entry stays centered and icon-only.
- `/entry/:entryId?copied=1` keeps copied-entry behavior.

## Core Components

### `MellaryLoadingIndicator`

Indeterminate waits use the seven morphing Material 3 shapes in the theme's
primary color: 48 dp on screens, constrained to the existing inline slot in
buttons. Each shape step lasts 650 ms; only the indicator repaints. Reduced
motion holds the current shape with no ticker, and hidden tabs pause it.
Expose one localized loading announcement, using the operation's label when
already provided by its parent. Measured transfer progress keeps its percentage
bar.

### `MellaryCard`

Primary container.

- Default padding: `MellarySpacing.xxl`.
- Background: `scheme.surface` unless overridden.
- Border: `scheme.outlineVariant.withValues(alpha: 0.5)`.
- Radius: `MellaryRadii.card`.
- Tappable cards wrap `Material` + `InkWell` with matching radius.

### `MellaryButton`

Wrapper over `FilledButton`, `FilledButton.tonal`, `OutlinedButton`, and
`TextButton`.

- Variants: `filled`, `tonal`, `outlined`, `text`.
- Default minimum height: 56 px.
- Compact minimum height: 40 px; preserve a 48 dp interaction target.
- Radius: 22 px.
- Horizontal padding: 24 px default, 14 px compact.
- `expand: true` makes width `double.infinity`.
- Elevation is always `0`.
- Used for page, form, toolbar, and content actions. Modal dialogs and pickers
  use `MellaryDialogActions` instead.

### `MellaryDialogActions` and `MellaryDialogAction`

The single standard for modal window actions: confirm dialogs, wheel pickers,
schedule/reminder dialogs, entry editor popups, settings edit dialogs, sync and
onboarding sheets, informational dialogs, and decision dialogs such as the
import preview all use this row.

- One `MellaryDialogAction` geometry everywhere: 48 px minimum height, 22 px radius,
  96 px minimum width, 20 px horizontal padding, `labelLarge` w700. The diary
  filter footer may tighten horizontal padding and wrap long labels into two
  lines so Reset and Show entries share a narrow row without shrinking text.
- Roles drive colors only:
  - `secondary` — quiet text action, `onSurfaceVariant` (cancel/dismiss).
  - `primary` — soft `primaryContainer` 0.72 capsule with
    `mellaryPrimaryContainerAccent` text (commit: Done/Apply/Save/Add/merge).
  - `destructive` — filled `error` capsule with `onError` text (delete/replace).
  - `alternate` — quiet outlined action with a 0.54 `outlineVariant` border
    (a genuine third-level alternative, never the recommended safe scenario).
- Disabled actions keep the same shape with muted background and text: a
  `primary` action drops the blue capsule for a 0.12 `onSurface` grey fill with
  0.38 `onSurface` text, so an unavailable commit action never reads as active.
- `MellaryDialogActions` fills the available width and spreads action pairs
  edge-to-edge by default (`spaceBetween` with 8 px minimum spacing): a quiet
  Cancel sits at the left edge and the commit action at the right edge. When
  the row does not fit, actions wrap into right-aligned rows with a 4 px gap
  instead of collapsing into one left-aligned column or leaving a lone action
  stranded at the start; a single action stays right-aligned.
- Keep short peer actions (Cancel/Apply, Reset/Apply, Cancel/Accept) in the
  adaptive row; do not stack full-width buttons for them.
- Center action rows only where the sheet itself presents centered content,
  such as the incoming sync request (`alignment: MainAxisAlignment.center`);
  do not center regular dialog pairs.
- `stack: true` renders full-width vertical actions for decisions whose
  options carry distinct risk levels and cannot read as equal peers. Stack
  order is fixed: recommended safe action first (`primary`), then the
  destructive action, then the quiet Cancel last. The import preview dialog
  is the reference implementation; do not widen the exception to short
  equal pairs.
- In replace/import/sync decisions, the recommended safe scenario (merge/add)
  takes the `primary` role; a quiet outlined `alternate` beside a destructive
  action misreads as disabled or secondary.
- Keep one clear dismissal path per modal: either the sheet header close
  affordance or a footer Cancel action, not both.
- No divider above the actions; modal footers belong to the same surface.
- Do not stretch modal actions 50/50 and do not build one-off footer rows in
  features.
- Widget tests for multi-action modals assert geometry, not just labels:
  pair edges for the standard row, no lone left action on narrow widths, the
  centered block for consent sheets, and the stack order with full-width
  rows for risk decisions. Import preview tests cover empty and non-empty
  databases.

### `MellaryTextField`

Consistent text input wrapper.

- One shared Material field implementation on iOS and Android, with identical
  label placement, geometry, and field states.
- Quiet `surfaceContainerHigh` fill that remains distinct on surface-led pages.
- 22 px radius.
- `compact: true` is the quiet nested-input surface for fields inside a row
  block: plain surface fill, 16 px radius, dense tight padding. The outer row
  block supplies the frame and reserves room for the floating label overhang.
- Enabled border uses `borderColor` or a quiet `scheme.outlineVariant`.
- Focused border always uses `scheme.primary`, width `1.5`, so focus remains
  visually distinct from medical status colors.
- Leading icons are compact and neutral by default. A supplied semantic icon
  color indicates glucose or ketone status without affecting the field border.
- Supports optional leading icon, leading color dot, suffix unit, error text,
  focus node, text action, custom scroll padding, and `selectAllOnTap` for short
  value inputs.

Entry editor text fields are performance-sensitive. Keep controllers,
focus nodes, formatters, and stable input lists outside repeated rebuild paths.

### `MellaryTopBar`

Top bar for pushed/detail screens.

- Uses surface background.
- Horizontal padding follows `screenHorizontalOf(context)`.
- Optional 48 x 48 back button with 18 px radius and
  `surfaceContainerHighest` fill; it dims instead of disappearing while its
  action is disabled.
- Title uses `titleMedium` w600 with up to two lines; subtitle uses muted text
  from the current component styles.
- Optional text action or trailing widget.

### `MellaryTabHeader`

Root header shared by the Diary root, Statistics, Graph, and Settings.

- One single-line composition everywhere: a 44 x 44 `MellaryIconPlate` for the
  destination glyph, a `titleLarge` weight-800 title or a brand `titleGraphic`,
  and optional trailing controls. Do not add a subtitle line; headers stay one
  44 px row in every root. The plate is omitted when the title is the brand
  wordmark.
- The header fills the width its page gives it. The heading anchors to the
  content's leading edge and trailing controls to its trailing edge, so the
  four roots share one title grid even when their body columns differ. Never
  let a shrink-wrapped header center itself in a `Column`.
- The Diary root uses `MellaryWordmark` as its `titleGraphic`; the heading still
  speaks Mellary. Render the approved wordmark SVG in the brand accent
  (`primary`); never retype the logo or pair it with an icon. Its trailing
  controls are the search, date-jump, and filter icon plates; search mode swaps
  the whole header for the search field instead of stacking a second toolbar
  below it.
- Root pages use `MellarySpacing.screenHorizontalOf(context)` for the header's
  horizontal inset and `MellarySpacing.md` between the safe-area edge and the
  header, including compact layouts. Pages own the scroll placement: Diary and
  Statistics scroll the header with their content, Graph keeps it above the
  chart, and Settings keeps it at the top of its content.
- The title group is one heading semantic named for its route. Trailing controls
  stay outside that group so their labels and 48 dp targets survive.
- Trailing controls move below the title when the localized row no longer fits;
  the title wraps to two lines before it is clipped. Never shrink type to keep
  the row single-line.

### `MellaryBottomNav`

Compact shell navigation with one rounded, docked panel.

- Minimum control height: 48 px. Panel proportions use 10 px padding plus the
  outline; one-line labels produce an 80 px panel, and measured label height
  adds space instead of compressing targets.
- The panel deliberately fills the viewport width and the bottom safe area, like
  the tablet navigation surface. Only the top corners use the 26 px radius; the
  bottom corners are square because the surface meets the screen edge.
- Content inside the full-bleed panel keeps the system side insets, up to a
  12 px horizontal margin and 10 px panel padding. Margins and the 12 px gaps
  around Add shrink before 48 px slots do.
- Panel fill is `surfaceContainerHigh`; the Add button is the
  panel's only tinted tile.
- Android three-button navigation continues that same `surfaceContainerHigh`
  surface below the panel only while the compact panel is the visible chrome:
  both the scrim Mellary paints and the window color sent to the OS use the
  panel fill, so the bar never reads as a separate strip. Pushed workspaces,
  dialogs, onboarding, and wide layouts keep the neutral theme bar. Gesture
  navigation stays transparent; a fullscreen dark layer keeps the bar black.
- Add action: centered 56 x 56 `navAddFill` button, radius 18 and a 24 px
  `navAddIcon` plus. Size and tint — not saturation or elevation — make it
  outrank the selected destination. Its localized tooltip and semantics remain
  available without a visible text label. It is vertically centred in the panel
  so it aligns with inactive icons.
- Each side splits into fixed, equal icon slots around Add. Icons never move
  horizontally or scale when the selection changes.
- Selected destination: one 48 x 32 `surface` indicator with the shared 1 px
  `scheme.outline` hairline (1.5 px in high contrast), radius 16, sits behind the
  icon only. It is the same plate as every icon tile, and is identical for every
  destination and never grows with the label. The active icon rises smoothly
  inside it while inactive icons stay centred. Only the active label remains
  visible; the label has no background of its own.
- Active labels use `labelLarge` w600 (w700 for Bold Text), 20 px icons, and sit
  below the indicator with a 4 px gap. Labels retain system scaling and wrap
  without ellipsis or line limits, extending sideways without a fill when
  needed. A single fit decision from every localized label keeps the panel
  height stable across tabs.
- At supported 320 dp and wider windows targets are at least 48 dp. When system
  side insets or extreme narrow windows would shrink horizontal slots below
  48 dp, stack each half vertically so every destination keeps an independent
  target while icons and Add stay horizontally fixed. Keep semantic traversal
  ordered Home, Statistics, Add, Graph, Settings regardless of visual reflow.
- The selected icon is `navIconAccent` in both themes, resolved at 3:1
  against its pill; the active label starts from the same accent, sits on the
  panel below the pill, and is resolved with `MellaryColors.foregroundOn` at
  4.5:1, so it darkens in the light theme.
- Foregrounds use `MellaryColors.foregroundOn` against their actual surface.
- The panel background continues under the bottom safe area without extra
  spacing, while actions stay above it. On iOS the panel reserves at most
  20 px of that inset — the home-indicator strip — so the 34 px Face ID area
  does not read as empty space below the labels. Inline previews omit system
  insets.
- Both styles reserve their actual height through `Scaffold.bottomNavigationBar`
  with `extendBody: false`; scrollable content never passes behind the panel.

### `MellarySidebar`

Wide shell navigation.

- Integrated shell width: 64 px on medium windows and 200 px on expanded/large
  windows, plus the consumed leading system inset. No outer padding or radius.
- Integrated fill: `surfaceContainer`; trailing border: `outlineVariant` at
  52% alpha (stronger in high contrast). Safe areas apply to controls, not the
  full-height background.
- New entry and primary destinations lead; the final Settings destination is
  bottom-aligned. A single scroll viewport keeps every action reachable when
  content is taller than the available height.
- Add and destination hit regions are at least 48 px tall. Labels wrap and
  grow with system text; the Add icon moves above the label when an inline
  layout would split whole words. Compact horizontal padding stays 8 px for
  48 px wide targets.
- The original right-aligned Duo variant remains a 64 px content-height
  capsule with 14 px outer spacing, 26 px radius, `surfaceContainerHigh` at
  68% alpha and the existing quiet border. It serves only the folded compact
  window's trailing strip, never wide windows.
- On a Duo window the integrated variant starts its rows at the 29 pt
  hole-punch camera edge instead of the 12 px inner top padding.
- Add button label: `Новий запис`. Its fill and glyph match the compact Add
  tile: `navAddFill` / `navAddFillDark` with `navAddIcon` / `navAddIconDark`;
  the label uses the same accent resolved at 4.5:1 against that fill.
- Selected destination reuses the compact navigation's quiet `surface` plate,
  but adds a clearer `scheme.outline` hairline (1 px; 1.5 px in high contrast)
  so the selection reads against the low-contrast panel. Radius stays 16. The
  integrated row fills in place; the floating capsule animates one indicator
  behind the row. Icons use `navIconAccent` resolved at 3:1 against the plate;
  labels start from the same accent and resolve at 4.5:1 against their actual
  surface.

### `MellaryDayAverageBadge`

Compact one-line day-average capsule used only in diary day headers.

- A single-line `Wrap` pairs a localized uppercase `AVG` / `СЕР.`
  caption in `labelSmall` weight 700 with the `titleSmall` weight-800 value,
  separated by 6 px and vertically centred.
- The capsule shares the entry glucose panel recipe so the day aggregate reads
  as the same glucose language as the readings below it: an opaque fill that
  composites the zone color at 22% over `surface`, a zone-color hairline at 38%
  (1 px), a `MellaryRadii.extraSmall` (14) border radius, 10 px horizontal and
  5 px vertical padding, and a minimum 32 px height. It stays about 32-34 px
  tall at normal text scale and wraps instead of clipping.
- High contrast keeps the same tint, raises the border to full zone-color
  opacity, and thickens it to 1.5 px.
- Only the value carries the semantic glucose-zone color; the label stays
  `onSurfaceVariant`. Both are resolved with `MellaryColors.foregroundOn` at
  4.5:1 against the tinted fill.
- A day without readings keeps the neutral tint by passing `onSurfaceVariant`
  as the zone color.
- The visible unit is omitted; the day header semantics still speak it.
- Do not add a status dot and do not reuse it for entry readings; entry cards
  keep their own 72 x 52 scan target.

### `MellaryEntryTile`

Diary entry card.

The diary uses one chronological timeline at every width. On wide windows the
content is centered and capped; each day header is followed by its records
before the next day begins. Cards retain their natural height, including when
food is expanded.

- Uses an opaque, softly toned `surfaceContainer` `MellaryCard` with 10 px padding and a
  tighter asymmetric 16..24 px radius.
- Glucose is the right-aligned scan target: an asymmetric 72 x 52 semantic-color
  panel with a 22% tint, a 38% semantic border, and value weight 800. It displays only the formatted value;
  do not repeat the glucose unit in every card.
- The category icon sits in a compact asymmetric `surface` icon plate beside
  the `titleSmall` label. Time appears directly below in muted `labelLarge` text.
- Below 200 px of available card width, category moves above the glucose and
  time row to prevent horizontal overflow.
- Details use the full card width beneath the title area without a divider or
  separate footer. They flow into compact plain rows with 18 px icon boxes and
  15 px icons, never chips.
- Active reminders appear as a compact inline `primary` bell right after the
  timestamp, with the count beside it when several reminders are active. The
  localized count is exposed through semantics only; exact times live in the
  reminders overview above the list.
- An optional footer is painted behind the card with a 30 px overlap. The
  current footer is `EntryFoodSection`: a `primaryContainer` tab announces the
  food count and expands into compact thumbnail, serving, gram, and carb rows.
  Keep the visible tab independently tappable even though the footer paints
  behind the card.

### Feature Stat Cards

Small analytic cards stay feature-local and build on `MellaryCard`; there is no
shared `MellaryStatCard` primitive.

- Built on `MellaryCard`.
- Padding: 16 px.
- Label: `labelMedium` muted.
- Value: `headlineSmall`, weight 800.
- Optional unit: `bodySmall` muted.

### `FoodThumbnail`

Shared square thumbnail for food database, picker, filters, selected food, and
entry detail rows.

- Uses the saved focal alignment with `BoxFit.cover`.
- Passes `cacheWidth` based on rendered size and device pixel ratio; do not add
  `cacheHeight`, which can distort non-square source photos.
- Shows the rounded Tracker Blue restaurant fallback when no readable image is
  available.
- Adds a localized photo-view semantics action only when it is tappable.

### `MellarySheet`

Bottom sheet surface.

- Surface background.
- Top radius: `MellaryRadii.extraLarge` (38 px).
- Drag handle: 42 x 4, pill radius.
- Horizontal padding follows responsive screen padding.
- Title uses `titleLarge`.

### Wheel Pickers

Use custom Mellary wheel picker dialogs rather than default time/date pickers
when the surrounding flow already uses these components.

- `MellaryTimeWheelPickerDialog`: localized hours/minutes columns that respect the
  user's 24-hour or 12-hour preference.
- `MellaryDateWheelPickerDialog`: localized day/month/year wheels and month names.
  When it carries an optional secondary action (for example the graph's
  "Show latest entry"), that action spans the full content width with centered
  content above a single row with Cancel and Done.
- Dialogs are constrained (`360..420` px max width) and use rounded 28..30 px
  shapes.

## Screen Patterns

### Diary

- Opens with the shared `MellaryTabHeader` showing the blue Mellary wordmark,
  with search, date jump, and filters as three separate 40 px
  `MellaryIconPlate` actions trailing it, the same trailing-control pattern as
  Settings. The header scrolls with the stream; the empty diary omits the
  actions until filters or search are active. The empty state begins with its
  title instead of repeating the page name.
- Uses `CustomScrollView`. Day headers stick while scrolling a day with several
  records; a row of one-record days keeps each heading above its card.
- A header insight uses a compact `surfaceContainer` banner with the standard
  asymmetric medium shape and a 48 px dismiss hit region positioned in its upper
  right outer corner. Keep the surface neutral; reserve the insight color for
  its icon tile.
- Do not show the header insight when the diary has no entries. The empty diary
  uses a centered, cardless call to action with a branded asymmetric icon tile.
- Activating search replaces the whole header, wordmark included, with a
  full-width search field in one crossfade-and-slide transition with a measured
  height change. The field keeps the date jump and filter actions inline;
  closing it restores the wordmark header and clears the search and filters.
  Reduced motion swaps the modes without animation.
  Text search matches notes and saved food names. Food filters use stable
  `foodSyncId` values; entry-local quick foods are deduplicated by normalized
  name.
- Filters open in a bottom sheet (`MellarySheet`, same pattern as the food
  picker) with live-apply: the diary list updates behind the sheet, and
  dismissing it keeps the applied filters and any active search. The tune icon
  highlights without rotating or gaining a separate fill. An active filter
  carries a primary count badge on the plate's outer corner: a 20 px pill with
  the number of narrowing filter groups in `onPrimary` w800 `labelSmall`, a
  1.5 px (2 px in high contrast) `surface` ring, and no extra plate fill. Each
  filter section counts once — a From/To glucose range is one group, blank
  medication or food names count zero — so applying or resetting filters
  updates the number in place, and the search header's filter action shows the
  same badge. Photo-only filtering, entry categories, glucose ranges, food,
  insulin, and medications each use the same full-width summary row (icon tile,
  title, hint, chevron; primary border while active) plus a separate sheet with
  full-size icon rows; Apply updates the live filters. Glucose status rows keep
  their zone color inside the sheet. Insulin and medication sheets replace only
  their own kind, so one selection never clears the other. The glucose From/To
  bounds are literal inputs and apply while typing: a numeric range must not
  cost an extra tap. Their block shares the sibling rows' surface, radius,
  border, height, and icon tile, with two compact visible fields whose floating
  labels overhang stays inside the block. The section label stays compact; each
  bound speaks the active glucose unit. Reset sits beside the fixed `Show
  entries` action. Without options a section shows plain copy instead of a row,
  and the food filter is hidden.
- Active reminders and fired notification highlights precede entries when not
  searching, in that order. Statistics lives only in its dedicated navigation
  destination.
- Keep the last delivered highlights visible while their refresh is pending;
  remove them when a completed refresh reports they are no longer active.
- Fired highlights share one `primaryContainer` `MellaryCard` with the standard
  asymmetric medium shape, a `primary` hairline at 24% (full opacity in high
  contrast), and 8 px padding. Every delivered notification is a row in that
  card: no pager, dots, or reserved height, so the block grows with one or
  several notifications. A row pairs a 36 px `MellaryIconPlate` with the type
  as a muted `labelMedium` line (entry reminders only), the subject as
  `titleSmall` weight 700, and the message as `bodySmall`. Muted foregrounds
  are resolved against the composited card fill with
  `MellaryColors.foregroundOn`. Rows are separated by a hairline starting at
  the 44 px text column. The whole row opens the linked entry editor as one
  composite semantics target with an add-entry hint; the trailing `×` stays a
  separate 48 px dismissal for that notification only. Do not add a second
  open action or repeat the notification type for recurring reminders.
- The last overview card stops 8 px above the day header, whose own 8 px top
  padding keeps the same 16 px rhythm as the gaps between the header and
  overview cards.
- Entries are grouped by day. Consecutive one-record days share a responsive
  row of day columns instead of leaving the rest of the row empty: one column
  below 696 px of usable width, two from 696 and never a third, so wide windows
  keep two centred columns instead of adding more or stretching the cards. A
  day with two or more records keeps the full width and flows its records down
  the same number of independent columns, so cards keep their natural height
  and unfolding food grows only its own card. Columns cap at 450 px, so spare
  width becomes gutters instead of wider cards, and a short final row keeps its
  column width. The diary overrides the width-class content cap with the two
  day columns, gap, and insets so the header, day headers, and records share one
  centred column.
- The day header carries a compact one-line average capsule,
  `MellaryDayAverageBadge`. A localized uppercase `AVG` / `СЕР.`
  caption in `labelSmall` sits beside the `titleSmall` weight-800 value in a
  zone-tinted capsule — 22% semantic fill and a 38% semantic hairline, the same
  recipe as the entry glucose panel. Only the value carries the semantic zone
  color, so the average stays scannable without competing with entry values.
  The unit is spoken by the header semantics, not drawn in the tag.
- In the multi-column diary the average tag sits beside the date, vertically
  centred against the date and count block; above 1.25x text scale it moves
  below the title.
- Entry rows support swipe reveal actions, delete confirmation, tap-to-edit,
  active reminder display, medication/insulin detail icons, entry photos, and
  an expandable food footer.
- Date jump uses instant `Scrollable.ensureVisible` to avoid slow animated
  scrolling across many records.

### Entry Editor

- Uses persistent `TextEditingController`, `FocusNode`, and `ValueNotifier`
  instances in state.
- Splits form presentation into smaller widgets so text input does not force
  unnecessary page-wide rebuilds.
- Supports date, time, meal/custom categories, glucose, carbs, insulin,
  medications, reminders, notes, photos, database/quick food selections, save,
  delete, and validation.
- Food selection updates the existing carbohydrate field in the active regional
  unit. Replacing or removing food subtracts the prior food contribution before
  adding the new value; never count selected-food carbs twice. The carbs-field
  add action opens the saved-food picker directly; the picker keeps a compact
  quick-food action beside its add button, staged foods lead the catalog above
  the folders, and quick food created there still arrives together with the
  already staged saved-food selection.
- Quick food and simple food editing offer carbohydrate per portion or per
  100 g in the chosen carb unit. Preserve values when switching the basis;
  per-100-g input needs a positive portion weight. The consumed amount multiplies
  one portion's carbs. Quick food may remain entry-local or seed a database item;
  a saved portion without a weight defaults to 100 g. Detailed nutrition remains
  stored per 100 g. See `implement-food-entry` for the calculation contract.
- Saved foods support multiple familiar non-gram serving options. Selection
  stores the chosen amount, unit, resolved grams, carb grams, display name, and
  photo metadata as an entry snapshot.
- The photo field supports camera/gallery input, focal-point crop, full-screen
  pan/zoom, replacement, and deletion. Entry photos use app-owned files.
- The tablet editor uses a bounded workspace with two configurable columns
  from `EntryEditorFieldLayout.leftColumnFields`. At intermediate widths, a
  wider input column can place insulin fields side by side, while ketones and
  field-order controls use the other column. Wider columns also pair compact
  inputs and medication rows. Large text and selected food reflow to full
  width; custom assignments and per-column order remain unchanged.
  Align the visible top borders of the first fields across both columns,
  accounting for the floating-label clearance of text inputs.
- The field-order dialog uses outlined surface rows with shared icon plates.
  Compact layouts reorder one list; wide layouts preserve two independently
  assigned columns. Drag feedback retains the source column width and the
  original touch point; its insertion indicator follows the pointer.
- Medication rows are compact selectable cards: form icon, name and configured
  dose summary, editable quantity summary when enabled, and the shared switch.
- Tapping a value field that already holds a value (glucose, ketones, carbs,
  insulin dose, medication quantity) selects the whole value so typing replaces
  it, as in the food portion editor. The notes body keeps normal caret editing.
- Uses custom Mellary top bar, cards, fields, buttons, and adaptive helpers.
- Avoid page-level keyboard inset animation, broad `setState` on every
  character, autofocus, and repeated heavy logic in `build`.

### Graph

- Starts on recent glucose data and retains access to older entries through
  date navigation and chart panning; history is not limited to three months.
- Two-finger pinch changes the visible time range within 4–14 hours (10 hours by
  default), keeps the pinched timestamp under the fingers, and adapts time-axis
  labels to the selected range.
- High readings up to canonical 30 mmol/L fit the graph range; values above it
  remain reachable through vertical scrolling and selection. Respect the active
  display unit, including for thresholds and selected-entry details.
- The shared `MellaryTabHeader` carries only the title and the date control; the
  active glucose unit is not repeated in the header. Header/date controls size
  to content and move the date below the title before clipping; preserve chart
  space and scrolling on short landscape windows and at large text scales.
- Uses `MellaryGlucoseChart` as the primary work surface.
- Recorded insulin, medication, and consumed-carbohydrate amounts draw only for
  entries that carry no glucose reading. An entry with a reading keeps only its
  glucose value pill, so the plot stays quiet.
- A treatment pill reuses the glucose value pill geometry (same height, radius,
  padding, border and background weight) and holds the entry's glyphs instead
  of a value: no time text, and a layers glyph plus a count when several nearby
  entries merge into one chooser. It is painted on the chart canvas, not as a
  widget.
- A treatment pill sits on the plotted line at its own timestamp whenever the
  line covers that moment, and otherwise falls back to the time rail, with a
  short tick to the axis. The newest record is the exception: with no reading
  left to sit on it reads in the middle of the plot, at its own timestamp, so
  the current state of the day is not pinned under the data band. A pill
  follows the same timestamp transform, so it stays aligned while the chart
  pans, pinches and scrolls vertically. The time axis stays outside the plot
  below it and contains hour labels only.
- Match the entry-card glyphs and ordering through `medicationFormGlyph`:
  carbohydrates use `Icons.lunch_dining_rounded`, insulin uses
  `Icons.vaccines_rounded`, and medication uses its saved form. Do not
  substitute generic pills for drops or other medication forms.
- Every pill keeps an independent target of at least 48 dp. A pill that sits on
  the line owns its own pixels on tap; the nearby reading keeps the wider
  radius. Do not add a legend, persistent text list, effect curve, or
  decorative glucose/medication rail.
- Header changes between empty state and visible date header.
- With no glucose or treatment data, the graph uses a scrollable empty-page
  illustration and an entry action, matching the diary and statistics states.
- Date jump uses adaptive date picker.
- Selected entries appear as dismissible overlays near the chart.
- The selected-entry sheet reuses `MellaryEntryTile` and shows ketones plus the
  expandable food footer. Its edit action opens the same shared editor route
  transition used from the diary.
- The screen disables keyboard inset resizing because it has no text fields.

### Stats

- A primary destination with the shared `MellaryTabHeader` and no Back action.
  Compact widths keep the retained screen at `/stats` with the normal period and
  chart state; the bottom navigation remains visible and unchanged. Its diary
  summary still opens detailed Statistics. The header is title-only and shares
  the period card's grid: same horizontal inset, same readable content cap, and
  a full-width row, so side navigation and landscape windows never center it.
- When the diary has no entries, Stats shows a centered, cardless first-entry
  action with an illustration matching the diary's layered card and icon
  badges. If entries exist outside the selected period, show a compact message
  card beneath the period selector instead of the first-entry illustration.
- Supports preset periods plus custom date range. Diary, stats, and PDF use
  the same calendar-period boundaries from `core/calendar_period.dart`; see
  `AGENTS.md` for the shared date contract.
- Stat cards and legends reflow at large text scales. Readable labels and
  values determine height rather than a fixed card aspect ratio.
- Shows glucose analytics, glucose distribution, category distribution, carbs,
  insulin, and medication summaries when data exists.
- Uses compact sections and charts; avoid decorative analytics cards.
- Weekly glucose averages follow the daily chart's zone-tinted pills, with
  readable date ranges and counts underneath. When more weeks are available, a
  partially visible next week indicates horizontal scrolling. Units are spoken
  in the composite semantics rather than repeated visually.
- Metric tiles that sit on the card `surface` take a `scheme.outline`
  hairline (1 px; 1.5 px in high contrast), the same treatment as the sidebar's
  selected destination. The card fill and tile fill match, so the outline is
  what makes minimum, maximum, HbA1c, GMI, CV, SD, per-day averages, maximums,
  and insulin blocks read as separate values. The per-day insulin distribution
  cards use the same hairline so each day reads against the section card.
- Hero count capsules (readings, active days, medication count) pair a
  `titleSmall` weight-800 accent number with a `labelLarge` weight-600
  `onSurfaceVariant` noun. The capsule composites a 14% accent tint over the
  section card, adds a 34% accent hairline (1 px; full opacity and 1.5 px in
  high contrast), uses the 14 px small radius, and keeps a 32 px minimum
  height. Both texts resolve at 4.5:1 against the tinted fill.
- A lone count capsule anchors to the card's trailing content edge and
  bottom-aligns with the hero value. Two or more capsules stack beneath the
  value instead of sharing the hero row.

### Settings

- The root is a single flat `MellaryCard` list inside `AdaptiveContentBox` with four
  rows and no grouping headers: diary entries/reminders, food/treatment,
  data management, and display/accessibility.
- The root opens with the shared `MellaryTabHeader`; its header exposes
  language and theme choices. Local sync is a row in the data/reports hub, not a
  header action.
- Diary setup is split into entry setup (regional settings, thresholds,
  schedule, and custom categories) and reminders. Food/treatment contains the
  food database and insulin/medication types. Data/reports contains PDF report,
  backup/restore, and local sync.
- Hub screens use `MellaryTopBar`, `AdaptiveContentBox`, `MellarySettingsSection`, and
  the shared `SettingsNavigationRow`. Hub titles are not repeated as the first
  content heading.
- The single list reflows on compact and wide windows without splitting into
  columns. Rows retain 48 dp minimum hit targets and reflow at 200% text scale
  without clipping. Existing leaf routes remain direct-link compatible.
- Hub screens keep their group labels above their cards, following the diary's
  day-group hierarchy; do not place section headings inside the bordered list
  surface. The root has no group labels because each row navigates to a hub.
- Group containers use the same quiet `surfaceContainer`, asymmetric `MellaryCard`
  shape, low-alpha border, and compact rhythm as the diary's summary and entry
  surfaces.
- Rows use asymmetric quiet `surface` icon plates, title/subtitle, and dividers indented
  after the icon. Header actions use the same icon-tile geometry instead of
  generic circular Material buttons.
- Exact alarm warning uses `errorContainer` and is actionable.
- Settings child screens use Mellary top bars and forms.
- Accessibility groups motion, navigation, and color perception as compact value
  rows. Navigation combines style and add-button position in one scrollable sheet
  with two direct choice controls, one live draft preview, and Save/Cancel actions;
  its row summarizes both values. Choice controls stack when scaled labels do not fit.
  Palette comparisons open in a separate scrollable selection sheet.
  Palette choices form a single full-width list with a persistent selection
  indicator and five separate color swatches below each name.
- Use concise, localized labels for report and backup actions. Prefer the
  product term `PDF report` / `PDF-звіт` for the report entry point.
- PDF report settings put period and output options before patient details, with
  the save action after the form. Wide layouts place options and details in
  adjacent columns; compact and large-text layouts stack them. Each option uses
  a surface card and icon plate; selectable options retain 48 dp targets.
- The PDF journal combines selected food with notes and omits the ketones column
  when the selected period has no ketone readings.

### Food Database

- The settings route uses `FoodDatabaseScreen`; the entry editor opens the same
  `FoodDatabaseContent` in selection mode.
- Keep name search and add action visible above the list. The standalone screen
  uses two columns at 720 px of local content width; the selection sheet stays
  single-column.
- Food cards show a 56 px `FoodThumbnail`, name, carbs per 100 g when present,
  calories only when nonzero, and the familiar serving options. Long text must
  wrap or ellipsize without displacing actions. A card with a selected portion
  replaces those supporting lines with one wrapping selected-portion line that
  carries the chosen amount and unit plus, in bread units, the portion result.
  Staging a portion while the catalog is scrolled returns the list to the top
  without animation, so the chosen card stays in view.
- Simple editing asks for name, carbs in the selected carb unit, primary serving
  unit/weight, amount, optional extra familiar servings, and optional photo.
  Detailed mode adds calories, protein, fat, carbs per 100 g, and the complete
  serving list. Switching modes must preserve entered values.
- Portion selection always offers grams plus the food's saved serving units and
  resolves the chosen amount to grams before calculating carbs.
- Food photos use square focal-point selection, 70% picker quality, and a
  1280 px maximum width. Lists decode thumbnails at rendered width only.
- Editing a food name propagates the new name to linked selections by stable
  sync ID. Deleting a database item removes its app-owned image only after
  confirmation; existing entry snapshots remain readable.

### Photos

- Focal crop uses two panes on wide windows when local space fits both: the
  selector is on the left; movement controls, previews, and confirmation are on
  the right. Narrow windows retain the scrollable single column. Food selectors
  stay square and bounded on tablets; resizing preserves the selected focus.
- Entry photos and food photos use separate app-owned directories. Entry-photo
  deletion assumes the editor first copied the image into `entry_photos`; do
  not assign an external path directly. Food-image deletion verifies the
  `food_images` directory before removing a file.
- Full-screen viewers use `mellaryPage(fullscreenDark: true)` and the root
  `FullscreenDarkLayerObserver`. Keep gesture navigation transparent and the
  Android three-button scrim dark only while that route is topmost; ordinary
  routes return to theme-aware system bars through the observer.
- Photo removal/replacement is a draft edit. The controller removes an old
  app-owned entry photo only after save succeeds and no entry still references
  it. Discarding an edit or failing to save must retain the original image.
- Backup and local sync materialize entry, database-food, and quick-food images
  into receiving-device paths. UI models must not assume a sender's local path
  exists on the receiver.

### Sync

- Local sync belongs under `/settings/sync`.
- The sync screen groups the editable local identity and nearby devices, with
  manual IP discovery and refresh beside the device heading. Peer cards expose
  synchronization as the primary action and keep replacement separately confirmed.
  Show connection guidance in the empty state instead of repeating hints.
- Keep device discovery, incoming request dialogs, receive progress, and
  destructive/replace flows clear and conservative.
- Pairing shows the full comparison code on both devices and requires explicit
  confirmation for every transfer. Keep identity verification separate from the
  subsequent decision to import/replace data; aliases are display names.
- Use shared Mellary modal actions for pairing, incoming consent, and destructive
  decisions. Keep cancellation pending until its actual outcome is known.
- Distinguish rejected/pre-commit failures, saved-data finalization failures,
  and unknown remote outcomes. Do not label already saved data as rolled back
  or offer an automatic retry of the same upload.

### Onboarding

- Onboarding is outside the shell.
- On the wide layout, the step rail keeps the original floating
  `MellarySidebar` panel variant: same outer padding, panel fill/border and
  radius, 46 px rows, and 64 px icon-only / 228 px labeled widths so onboarding
  step labels retain room. It stays outside the shell and is not the integrated
  navigation. Its contents scroll when the available height is too short.
- The labeled step rail opens with the Mellary wordmark; the compact rail
  retains its icon and uses Mellary as its tooltip.
- It asks for regional units before unit-sensitive values, confirms glucose
  thresholds, and offers schedule and insulin/medication setup without making
  optional personalization a blocker.
- The welcome screen offers Accessibility for motion, color-vision palettes,
  navigation style and add-action position. These optional controls share the
  settings components; navigation is no longer a separate step. Glucose zone
  colors stay with threshold editing.
- The six steps are welcome, regional units, thresholds, schedule, therapy and
  completion. Keep the primary action anchored at the bottom across steps;
  stacked Back appears above it. Active-destination labels remain fixed.
- On short windows, scale down the step illustrations so the content below
  the banner remains visible; keep banner sizing consistent across steps.
- Backup restore is available before manual setup and requires a clear replace
  confirmation. Notification permissions and custom categories stay deferred
  until they are relevant in normal use.
- Keep copy concise, idiomatic, and complete in every supported language.

## Charts And Data Visualization

- Use glucose zone colors consistently in charts, stats, pills, and threshold
  configuration.
- The graph uses translucent glucose zones, a dashed target line, and a
  monotone curve. Statistics uses a simpler daily-average trend with a neutral
  grid, colored glucose markers, and aligned value pills and dates below the
  line; value text uses the corresponding zone color, contrast-adjusted
  against its tinted background, without obscuring the trend.
- Keep axes, labels, gridlines, and selected-entry details legible.
- Use blue accents for non-glucose summaries such as carbs/insulin when no
  stronger semantic color exists.
- Draw charts with the shared monotone-curve painter
  (`lib/core/chart_curve.dart`); do not add a charting dependency.

## Copy And Accessibility

- Tap-target fixes use a shared 48×48 dp minimum on Android and iOS. Keep
  visual icons compact and sibling hit regions separate; chart readings whose
  targets intersect use the existing measurement picker.

- User-facing app copy, including semantics, is localized. Ukrainian and English receive equal support,
  and new UI must remain extensible to other locales.
- Keep user-facing strings in `AppStrings` (or the feature's established
  localization layer), including sidebar labels, settings rows, errors,
  confirmations, tooltips, empty states, and report/export copy. Do not add
  literal visible strings to shared widgets or feature screens.
- When adding or renaming a string, provide Ukrainian and English variants and
  check that the resulting label still fits compact navigation and dense
  settings rows.
- Respect the user's 24-hour or 12-hour time preference where time is visible.
- Use localized units consistently: `ммоль/л`/`mmol/L`, `mg/dL`, carbohydrate
  units such as `ХО` where enabled, familiar food serving labels, grams, and
  insulin units such as `од.` or `units`.
- Keep compact visual unit labels separate from speech. TalkBack and VoiceOver
  receive localized full names such as millimoles per liter, milligrams per
  deciliter, bread units, grams of carbohydrates, insulin units, and medication
  dose units; never rely on a screen reader to expand `mmol/L`, `mg/dL`, `ХО`,
  `од.`, or similar abbreviations correctly.
- Expose a composite medical value as one concise semantics node: metric name,
  localized value, spoken unit, and any status conveyed by color. Exclude its
  duplicate visual descendants. Group a card or row only when it represents one
  concept; keep separate records and actions as separate focus targets.
- Charts expose meaningful data-point navigation rather than one announcement
  containing the full series. Each accessible point includes its date or time,
  measurement context, value, spoken unit, status, and position when useful.
  Interactive points expose a tap action, and custom chart panning exposes
  semantic scroll actions.
- Custom controls expose their native role, current value, selected, expanded,
  checked, and disabled states as applicable. Every visual-only gesture has an
  equivalent semantics action, and modal pickers retain the task-specific title,
  localized actions, focus containment, and a clear dismissal path.
- Expandable food tabs expose a localized food count, button role, expanded
  state, tap action, and expand/collapse hint. Food photo actions announce
  themselves only when a valid image can be opened.
- Do not communicate glucose status, selection, ordering, or icon meaning only
  through color, shape, position, or a storage identifier. Icon pickers use
  localized human names rather than enum names or ordinal placeholders.
- Use the existing text-contrast and tap-target helpers under `test/support/`
  for focused regressions. Bounds checks should verify independent 48 dp hit
  regions; text checks use the composited surface and actual font weight/size.
- Verify semantics in Ukrainian and English with both regional glucose units.
  Widget tests validate labels, roles, states, actions, and duplicate-node
  prevention; real TalkBack and VoiceOver checks remain necessary for
  pronunciation, focus order, chart navigation, and modal focus restoration.
- Tooltips/content descriptions should be actionable and localized.
- Destructive actions need confirmation where current flows use one.
- Avoid alarmist medical language unless a real safety, permission, deletion,
  import/export, or sync risk is involved.

## Implementation Rules

- Reuse `MellaryColors`, `MellarySpacing`, `MellaryRadii`, `MellaryTypography`, `MellaryMotion`,
  `mellaryPage`, `MellaryBottomNav`, `MellarySidebar`, `MellaryButton`, `MellaryCard`,
  `MellaryTextField`, `MellarySheet`, `MellaryTopBar`, `MellaryTabHeader`,
  `MellaryWordmark`, `MellaryEntryTile`, `FoodThumbnail`, and `AdaptiveContentBox`.
- Keep business logic out of widgets when adding behavior.
- Keep database, reminder, import/export, PDF, and sync behavior in their
  existing feature boundaries.
- Preserve GoRouter route constants and Mellary transitions.
- Avoid one-off padding, radius, typography, and shadow values.
- Start with a flat, task-ordered content flow. Do not introduce section labels,
  wrapper cards, or grouped panels solely to make a layout look structured.
  Group only when it communicates a real conceptual boundary, repeated record
  set, distinct state, or safety decision more clearly than spacing and order.
- Treat every visible label as information, not decoration. Do not repeat a
  screen title or its helper copy as the first section heading; begin with the
  first distinct task or use a narrower heading that adds new context.
- Keep related controls adjacent and place infrequent customization actions
  outside the main capture path so they do not create empty bands or interrupt
  fast data entry.
- Do not put cards inside cards unless the nested item is a genuine repeated
  record or modal/content item that already follows the local pattern.
- Keep the selected compact navigation style consistent across mobile screens
  and keep the sidebar dense on wide screens.
- Do not add production dependencies for visual changes without a clear local
  reason.

## Avoid

- Gradients, decorative blobs, stock imagery, marketing heroes, oversized
  editorial layouts, and one-note blue screens.
- Unlocalized visible copy in any language.
- New color palettes for medical states.
- Shadows as the primary separation mechanism.
- Keyboard-inset animations around entry editor text input.
- Heavy computations in `build`.
- Debug UI, stale commented code, and temporary visual experiments.

## Validation

For documentation-only changes, check source paths, links, and consistency
with `AGENTS.md` and the repository skills. The Flutter suite is unnecessary
unless executable examples or commands change.

For UI/code changes, run:

```bash
flutter analyze
flutter test
```

For Android release confidence, also run:

```bash
flutter build apk --debug
```

For affected layouts, cover 320 dp / 200% text, short landscape, Ukrainian and
English, light/dark/high-contrast themes, and both navigation styles where
relevant. A widget test does not establish physical TalkBack/VoiceOver or OS
behavior; state which runtime checks were actually performed.

For entry editor changes, additionally verify add/edit/copy flows, keyboard show
and hide, wide two-column field placement, save, delete, and back navigation on
Android. When relevant, cover database and quick food selection with carb
recalculation plus entry photo add/crop/view/remove.
