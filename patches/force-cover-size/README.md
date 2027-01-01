# Force Cover size

Choose large, small or automatic cover size in the app switcher, and keep
the status bar on top. Settings: on the Patch's page in Patches, or in
Settings > Look and feel > Icon and Cover > Application switcher when the package
[Sailfish OS - Settings - Icon and Cover size](https://github.com/fsilye/sailfishos-settings-icon-and-cover-size)
is installed (the same settings).

- **Licence:** GPL-2.0-or-later (see LICENSE).
- **Made by:** Eugenio Paolantonio (g7).
  Upstream: https://github.com/g7/sailfishos-patch-force-largecovers
- **Port to 5.3** (2026, Frank Paul Silye): the changes fitted to the
  Sailfish OS 5.3.0.15 files. The Settings entry, which the upstream RPM
  installed, was created by the diff up to 1.5.0 and is in the package
  sailfishos-settings-icon-and-cover-size from 1.6.0.

## Changes in Patch Catalogue

- **1.6.0:** the diff no longer creates the Settings > Look and feel >
  Application switcher entry. It is now a permanent entry in the package
  sailfishos-settings-icon-and-cover-size, which does not depend on the Sailfish OS
  version and says when this patch is missing or off. Without the package
  the settings are on the Patch's page in Patches. Older versions and the
  package together give two entries: update to 1.6.0.
- **1.5.0:** a settings page in Patches (`main.qml`), after the mockup
  "Force Cover size · B: settings": a preview of the switcher with a
  slider for the number of open apps (so "Automatic" can be seen turning
  small), Small / Large / Automatic, "Keep the status bar on top in Events
  too", Apply and Reset. The home screen diff is unchanged. The mockup's
  proposed "Some apps always large" is not built: the switcher is a grid
  in which every cover has the same size.
- **1.4.0:** ported to Sailfish OS 5.3.
