# Colour Filter (experiment)

Draws the whole screen, apps included, through a colour filter, for
people who see better with light text on a dark screen, or without colour.

- **Invert colours:** light and dark swap, and so do the colours.
- **Invert, keep colours:** light and dark swap, but the hue is turned
  back, so red stays reddish and the Sailfish blue stays blue (like
  "smart invert" elsewhere; photos still look odd).
- **Shades of grey.**
- **Try first:** a filter you try in Patches turns itself off after 15
  seconds unless you tap "Keep it". The home screen does the turning off,
  so it works even if Patches is closed, and after a restart.

This is an **experiment**. Every frame is drawn twice, so the phone may
be slower and use more battery while a filter is on. When the filter is
off, nothing extra is drawn.

- **Licence:** GPL-3.0-or-later (see LICENSE).
- **Made by:** Frank Paul Silye, written for Patch Catalogue.
- **How it works:** in `compositor.qml` of lipstick-jolla-home-qt5 it puts
  the layers, the alarm foreground and the notification layer in one item,
  hides it with a ShaderEffectSource and draws it through a ShaderEffect.
  Touch still goes to the hidden items. The dimming when the screen turns
  off, the screenshot button and the debug overlay are not filtered.
- **Settings** (dconf `/desktop/lipstick-jolla-home-qt5/colorFilter`):
  `mode` 0 off, 1 invert, 2 invert keeping colours, 3 grey; `trial` true
  while trying.
- **If the screen is hard to use:** over SSH,
  `dconf write /desktop/lipstick-jolla-home-qt5/colorFilter/mode 0`,
  or remove the Patch with
  `devel-su /usr/sbin/patchmanager --unapply-all` and
  `systemctl --user restart lipstick`.
