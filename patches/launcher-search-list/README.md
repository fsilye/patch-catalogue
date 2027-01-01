# Launcher Search List

The app drawer as a sorted list with a search field, and a row of pinned
apps at the bottom. Long-press an app to pin or unpin it. "Show all apps as
a grid" at the end of the list opens the normal grid.

- **Licence:** GPL-3.0-or-later (see LICENSE).
- **Made by:** Frank Paul Silye, written anew. It has the same idea as
  "Launcher Search List" by SomethingElse, but none of its code: that Patch
  has no licence.
- **How it works:** Sailfish OS 5.3 can show a "home view" in place of the
  app grid, named by the dconf key `/desktop/sailfish/silica/home_view`.
  The Patch adds `SearchListHomeView.qml` and makes it the default of that
  key. If the file does not load, or the Patch is off, Sailfish OS shows the
  grid. Works together with Launcher Combined.
- **Settings** (in Patches, or dconf `/desktop/lipstick-jolla-home-qt5/searchList`):
  - `rowSize`: 0 normal, 1 large, 2 extra large rows, icons and text;
  - `boldText`: app names, search field and last row in bold;
  - `focusSearch`, `clearAfterLaunch`, `showPinned`, `maxPinned`, `pinned`.

## Changes

- **0.3.0:** a new settings page after the Patch Catalogue mockup
  ("Launcher Search List · B: settings"): the pinned apps with icon and
  name, unpin with ×, Move up / Move down in the long-press menu, "+ Pin an
  app" (a list of all apps, read from `/usr/share/applications`), Most
  pinned apps 5 / 6 / 7, the three search switches, the Easy to read
  settings, and a preview of the bottom row. In the home view the pinned
  icons now get smaller when 6 or 7 do not fit at the normal size.
- **0.2.0:** large and extra large rows, bold text, a settings page in
  Patches. Fixes 0.1.0, which did not load on the phone: it used
  `keyNavigationEnabled`, which Qt 5.6 on Sailfish OS does not have, so the
  grid was shown instead.
- **0.1.0:** first version.
