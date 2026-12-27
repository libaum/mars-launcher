# CLAUDE.md

Mars Launcher — a distraction-free Android home screen: a text-based app list,
swipe gestures and an optional top row (clock, weather, battery, calendar,
to-do).

Shared conventions and commands: `../CLAUDE.md`, `../DESIGN.md` (this app
predates DESIGN.md in places — see below).

Store screenshots run the real app with `showcase_settings.json`, a fixed app
list and mocked platform channels (installed apps, calendar event).

## Deviations from the Mars standard

- User-configurable accent/search text colours and backgrounds in `ThemeManager`.
- `SharedPrefsManager` (loaded async before GetIt setup) instead of a
  `LocalStorageService`; persisted values use `ValueNotifierWithKey`.
- Debug and showcase switches are constants in `lib/constants/global.dart`; the
  comments there say which must be off for a release.

## Gestures

Home is three vertically stacked views (`HomeView`): swipe down → other Mars
apps (`lib/data/mars_apps.dart`; opens the app or its Play listing), swipe up →
search, left/right → cycle shortcuts. One drag = one transition. Long-press →
Settings, double-tap → theme. The bottom-edge dead zone is covered by
`test/home_gesture_gate_test.dart`.

## Gotchas

- **Double-tap goes through `DoubleTapThemeToggle` / `DoubleTapTracker`**
  (`lib/pages/double_tap.dart`), never `onDoubleTap`: that delays every tap below
  it by 300 ms. Covered by `test/regressions_test.dart`.
- **Timers stand still while the phone sleeps.** Whatever the top row shows is
  refreshed on resume (`AppLifecycleListener`) and pauses in the background.
- **The app list is cached** (`Keys.cachedApps`) so search works right after a
  cold start; the sync that follows corrects it.
- **`CalenderManager`** (typo kept on purpose — grep before renaming) is not in
  GetIt; each `EventView` creates its own. Audit all uses before registering it.
- **Top row:** `spaceBetween` with three groups — Clock · (Battery + Weather as
  one `Row(mainAxisSize: min)`) · Calendar, so both gaps stay equal. Calendar is
  capped at 45 % width. In `EventView` the `LayoutBuilder` stays outside the
  `TextButton`; inside it gets unconstrained width.
- **Focus on Android:** `IconButton` steals focus from a `TextField`. Where the
  field must stay focused (to-do input) use a `GestureDetector` around a plain
  `Icon`, and set `onEditingComplete: () {}` to suppress `nextFocus()`.
- **Permissions are lazy:** calendar only if that widget is on (re-requested
  when enabled), location only on the first weather update. Defaults: clock and
  calendar on, weather and battery off.

## Hidden admin codes (search field)

Exact whole-field matches, handled in `AppSearchManager.updateFilteredApps`, so
they can never fire by accident:

- `#unlockallmarsapps` — reveals private Mars apps and "+ add app" (any package,
  stored in `customMarsApps`; long-press removes). A rename wins; otherwise a
  custom app shows its label minus "Mars ", or the package name.
- `#exportsettings` / `#importsettings` — dump/restore all SharedPreferences as
  JSON; only after unlocking. Move the file with `./settings.sh pull|push`
  (`--debug` for the debug build), restart after import.
