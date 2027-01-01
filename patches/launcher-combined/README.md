# Launcher Combined

Changes the size of the app grid (columns, rows, icon and text size) and adds
folder icons that show the apps inside. Settings are in Patches, on the
Patch's page, and in Settings > Look and feel > Icon and Cover > App grid when the package
[Sailfish OS - Settings - Icon and Cover size](https://github.com/fsilye/sailfishos-settings-icon-and-cover-size)
is installed (the same settings).

- **Licence:** WTFPL (see LICENSE), as in the spec of the fork this is based on.
- **Made by:** Carmen Fdez. B. (carmenfdezb), from the first version by CODeRUS.
  Upstream: https://github.com/carmenfdezb/patch_launcher_combined (1.7.3).
  CODeRUS's first version had no licence; this port is based only on the
  WTFPL fork.
- **Port to 5.3:** the 1.7.3 changes merged into the Sailfish OS 5.3.0.15
  files. Jolla added key navigation and a "home view" to the launcher in 5.3;
  both are kept. Folder icons are unchanged from 1.7.3.

## Changes in Patch Catalogue

- **1.9.0:** a new settings page after the Patch Catalogue mockup
  ("Launcher Combined · B: settings"): a preview of the grid, Columns
  4/5/6, Rows 5/6/7, Icon size S/M/L, App names on or off, Apps in folder
  icons, Apply and Reset. Every earlier setting is still there, under
  "More settings" in the pull-down menu (with its translations). Two new
  settings in the home screen:
  - `labelsVisible` (dconf `/apps/lipstick-jolla-home-qt5/launcherGrid`):
    hide the app names; icons move to the middle of their cell;
  - `folderPreviews`: every folder with apps shows its first four apps;
    folders that use one of the extra folder icons keep their own style.
  Icon size S/M/L means 85 %, normal and 115 % ("Change icons size" and
  "Zoom value" in More settings). Norwegian translations added for the new
  texts; other languages show them in English.
- **1.8.0:** ported to Sailfish OS 5.3.
