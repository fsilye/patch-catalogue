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
- **Settings** (dconf, `/desktop/lipstick-jolla-home-qt5/searchList`):
  `clearAfterLaunch`, `focusSearch`, `showPinned`, `maxPinned`, `pinned`.
  A settings page in Patches is planned.
