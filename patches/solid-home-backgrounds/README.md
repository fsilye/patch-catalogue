# Solid Home Backgrounds

Takes away the see-through, blurred wallpaper behind text on the home
screen. Text on a solid background is easier to read, above all for people
who see poorly.

- **Menus and app grid:** the top menu, the app grid, folders and system
  dialogs get a solid layer in the colour Sailfish OS already uses there.
- **Events and app switcher:** while they are shown, the wallpaper is
  covered by a dark colour of the ambience (a light one with a light
  ambience). The home screen itself keeps its wallpaper.
- **How solid:** 50 % to 100 % (default 100 %).

- **Licence:** GPL-3.0-or-later (see LICENSE).
- **Made by:** Frank Paul Silye, written for Patch Catalogue.
- **How it works:** it changes `backgrounds/BlurredBackground.qml` and
  `backgrounds/HomeBackground.qml` in lipstick-jolla-home-qt5. It adds a
  Rectangle over the blur instead of changing the blur shader, so it does
  not depend on how Silica draws the blur.
- **Settings** (dconf, `/desktop/lipstick-jolla-home-qt5/solidBackgrounds`):
  `menus`, `home`, `strength`. The settings page is in Patches.
- **Together with Launcher Combined:** Launcher Combined has its own
  setting for the app grid background ("background opacity", 90 % by
  default). For a fully solid app grid, set it to 100 % there as well.
