# Review Harness

Concrete commands for comparing a web block with the running Mellary app.
Replace `<scratch>`, `<device>`, `<ws-uri>`, and the review application ID with
the values for the current task.

## 1. Create a disposable copy

```sh
mkdir -p "<scratch>"
rsync -a \
  --exclude '.git' --exclude '.gradle' --exclude 'build' \
  --exclude 'key.properties' --exclude '*.jks' --exclude '*.keystore' \
  "/Users/alexwak/Flutter Apps/mellary-flutter/lib" \
  "/Users/alexwak/Flutter Apps/mellary-flutter/android" \
  "/Users/alexwak/Flutter Apps/mellary-flutter/assets" \
  "/Users/alexwak/Flutter Apps/mellary-flutter/tool" \
  "/Users/alexwak/Flutter Apps/mellary-flutter/pubspec.yaml" \
  "/Users/alexwak/Flutter Apps/mellary-flutter/pubspec.lock" \
  "<scratch>/"
cp "/Users/alexwak/Documents/Mellary Landing/demo/main.dart" \
  "<scratch>/lib/main_landing_demo.dart"
```

Change `applicationId` in `<scratch>/android/app/build.gradle.kts` to a unique
ID. Never reuse `com.example.mellary`.

If the block needs photos or seeded food data, put those fixtures only in the
scratch entry point and the review bundle's private directory:

```sh
adb -s <device> push assets/food-eggs-candidate-v02.png /data/local/tmp/
adb -s <device> shell 'run-as <review.application.id> cp \
  /data/local/tmp/food-eggs-candidate-v02.png files/food-eggs-candidate-v02.png'
```

Resetting the review app is allowed:

```sh
adb -s <device> shell pm clear <review.application.id>
```

## 2. Run and connect

```sh
cd "<scratch>"
flutter run -d <device> --debug --host-vmservice-port=8181 \
  -t lib/main_landing_demo.dart \
  --dart-define=DEMO_LANG=uk --dart-define=DEMO_THEME=light
```

`demo/main.dart` reads `DEMO_THEME` (`light` or `dark`) and writes the app's
`theme_mode` preference on every launch, so a theme variant only needs a new
run, not a settings tap. Language changes still reseed the demo database:
`pm clear <review.application.id>` before switching `DEMO_LANG`.

The demo also seeds one custom entry category (`Після прогулянки` / `After a
walk`) into the `custom_categories` preference and uses it on weekend
after-lunch entries. If that card falls back to the generic custom-category
title, the preferences were not seeded in the active language: clear the app
and run again.

Read the VM URI from the output, then:

```sh
flutter-mcp-toolkit doctor --json --target '<ws-uri>'
```

All ten checks must pass. If `vm_target_reachable` fails, the run console has
the current URI; do not guess an old token.

## 3. Capture the matrix

Recommended minimum for a feature block:

| Variant | Ukrainian | English |
|---|---|---|
| Light | collapsed + expanded | collapsed + expanded |
| Dark | collapsed + expanded | collapsed + expanded |

Useful states: empty, filled, dialog, reminder set, long translation, disabled
action.

Capture sequence:

```sh
flutter-mcp-toolkit exec --name semantic_snapshot \
  --args '{"connection":{"targetId":"<ws-uri>"}}'
```

Find the refs, then call `tap_widget`, `enter_text`, `scroll`, and `wait_for`
through the same command. Save PNGs from `get_screenshots` with
`"mode":"flutter_layer"`; decode the base64 payload outside the repository.

When a label is dynamic (for example `Reminders\nNo reminder set`), match the
whole label instead of a prefix. After every navigation, wait for a stable tree
before taking the next snapshot.

## 4. Assert content parity

Before looking at pixels, extract the facts:

- number of rows and their order;
- badge counts;
- titles and subtitles;
- icon family (insulin, tablet, capsule);
- units and decimal separators;
- expanded/collapsed state.

Compare those facts with the web DOM. A visual match cannot compensate for a
wrong count or an invented dose.

## 5. Browser checks

Serve the landing over HTTP and use a real browser at 320, 390, and 1440 px:

```sh
python3 -m http.server 4175
```

Check, for both languages and themes:

```js
({
  lang: document.documentElement.lang,
  theme: document.documentElement.dataset.theme,
  overflow: document.documentElement.scrollWidth > innerWidth,
  missing: [...document.images]
    .filter((image) => image.complete && !image.naturalWidth)
    .map((image) => image.src),
  unresolved: [...document.querySelectorAll('[data-i18n]')]
    .filter((element) => element.textContent.includes('undefined')).length,
  clipped: [...document.querySelectorAll('.check-this-block')]
    .filter((element) => element.scrollWidth > element.clientWidth + 1).length,
})
```

Repeat at 200% zoom (`document.body.style.zoom = '2'`) on a 320 px viewport.

For a chart, assert the SVG viewBox equals the plot width and that the number of
visible points equals the number of value chips.

## 6. Side by side

Build a contact sheet with the Flutter capture above or beside the web block for
each variant. Crop to the same component, keep labels outside the image, and
inspect:

- width and height proportions;
- text hierarchy and weight;
- icon plate outline and fill;
- dividers and chevrons;
- action heights and colors;
- dark field fills;
- row spacing.

## 7. Report

State:

- which blocks and states were captured live;
- which checks passed;
- which files changed;
- what remains unverified (for example iOS rendering, large text, or a state the
  demo does not expose).
