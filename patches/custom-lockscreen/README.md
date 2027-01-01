# Custom Lockscreen

Change the lock screen clock, date, weather and emergency text: size,
opacity, colour, font and position. Settings are in Patches, on the
Patch's page.

- **Licence:** GPL-3.0-only (see LICENSE; the upstream README says
  "Licensed under GPLv3" with no "or later").
- **Made by:** staple. Upstream: https://codeberg.org/staple/sfos-patch-custom-lockscreen (0.2.0).
- **Changes:** the lock screen diff is upstream 0.2.0 unchanged; it fits
  Sailfish OS 5.3.0.15 as it is. Patch Catalogue changed only the settings
  page (`main.qml`), marked at the top of the file:
  - **0.2.1:** "Easy to read" presets with white, black or yellow text:
    everything fully visible (100 %), clock 130 % and bold, day and date
    150 %, weather 130 %, all in the chosen colour. The settings from
    before the first preset are saved in
    `/apps/patchmanager/lockscreen_customization/easy/saved`; pull down and
    choose "Undo easy to read" to bring them back. "Reset All" also forgets
    them.
