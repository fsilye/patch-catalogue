# Cover shape (experiment)

App covers in another shape than the tall one Sailfish OS uses:

- **Standard:** the tall covers of today (the Patch changes nothing then).
- **Square:** as wide as today, as high as they are wide: twice as many
  covers per screen.
- **Wide:** one cover across the screen, as high as a standard cover is wide.
- **One big:** the first cover in the app switcher as a square across the
  screen, the others standard below it. The big cover is laid out at the
  normal square size and drawn twice as large, so its text grows with it.

Choose the shape on the Patch's page in Patches. **Turn off Force Cover
size first**: both change the app switcher, and they can't be on together.

This is an **experiment**:

- Apps draw their cover when they start: close and open an app again to
  see its new shape, or restart the phone.
- Covers made for the tall shape can be cut off or look cramped. Android
  apps and other apps without a Silica cover may keep their old look.
- Whether an app redraws its cover when the switcher asks for another size
  (for the big cover, or after you change the shape) has not been tried on
  a phone yet. If it doesn't, the cover is cropped to the new shape until
  the app is started again.
- Big covers use more memory, about twice a standard cover each.
- With every shape, the covers on a tablet get the same space between rows
  as between columns.

- **Licence:** BSD-3-Clause (see LICENSE), like Silica's own QML.
- **Made by:** Frank Paul Silye, written for Patch Catalogue.
- **How it works:**
  - `Sailfish/Silica/private/CoverWindow.qml` gives every app's cover window
    the size of the shape and follows the size the switcher asks for;
  - `Sailfish/Silica/CoverBackground.qml` fills the cover window, and in the
    big square lays the cover out at half size and draws it twice as large;
  - `Sailfish/Lipstick/SwitcherGrid.qml` is a Flow in place of a Grid, so one
    cover can be wider than the others;
  - `switcher/Switcher.qml` in lipstick-jolla-home-qt5 sizes the covers for
    the shape, the first one big for One big, and uses one column for Wide.
    Only Standard turns to small covers when many apps are open.
- **Settings** (dconf): `/desktop/lipstick-jolla-home-qt5/coverShape/shape`,
  one of `standard`, `square`, `wide`, `big`.
- **Back to normal:** choose Standard, or turn the Patch off in Patches and
  restart the apps.
