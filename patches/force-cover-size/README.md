# Force Cover size

Choose large, small or automatic cover size in the app switcher, and keep
the status bar on top. Settings: on the Patch's page in Patches, or in
Settings > Look and feel > Application switcher (the same settings).

- **Licence:** GPL-2.0-or-later (see LICENSE).
- **Made by:** Eugenio Paolantonio (g7).
  Upstream: https://github.com/g7/sailfishos-patch-force-largecovers
- **Port to 5.3** (2026, Frank Paul Silye): the changes fitted to the
  Sailfish OS 5.3.0.15 files. The settings page, which the upstream RPM
  installed, is now created by the diff, and uses `Nemo.Configuration`
  instead of the old `org.nemomobile.configuration`.

## Changes in Patch Catalogue

- **1.6.1:** Settings > Look and feel > Application switcher is back in the
  diff. 1.6.0 had moved it to a settings package, which no longer has it.
- **1.5.0:** a settings page in Patches (`main.qml`), after the mockup
  "Force Cover size · B: settings": a preview of the switcher with a
  slider for the number of open apps (so "Automatic" can be seen turning
  small), Small / Large / Automatic, "Keep the status bar on top in Events
  too", Apply and Reset. The home screen diff is unchanged. The mockup's
  proposed "Some apps always large" is not built: the switcher is a grid
  in which every cover has the same size.
- **1.4.0:** ported to Sailfish OS 5.3.
