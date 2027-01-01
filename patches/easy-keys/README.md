# Easy Keys

Larger keys and letters and high contrast for the Sailfish OS keyboard, for
people who see poorly.

- **Key size:** Normal, Large (keys 15 % taller, larger letters) or Extra
  large (30 % taller). In landscape the keys grow less (8 % and 15 %), so
  there is still room for the text. Letters shrink to fit a key if needed.
  The popup above a pressed key grows too.
- **Bold letters** on the letter keys and the function keys.
- **High contrast:** a solid black keyboard background (white with a light
  ambience), a visible edge on every key instead of the thin separators,
  and stronger function keys (shift, ?123, Enter).
- Applying the Patch turns on Large, bold and high contrast. Change it on
  the settings page in Patches; "Back to the normal keyboard" there turns
  everything off without taking the Patch away.

- **Licence:** GPL-3.0-or-later (see LICENSE). The keyboard files it changes
  are Jolla's, under a BSD licence.
- **Made by:** Frank Paul Silye, written for Patch Catalogue.
- **How it works:** the key height and the letter size come from
  `KeyboardGeometry.qml` in `/usr/share/maliit/plugins/com/jolla/`; the
  Patch scales them there and draws key caps in `CharacterKey.qml`. It also
  changes `KeyboardLayout.qml`, `FunctionKey.qml`, `KeySeparator.qml` and
  `KeyboardBase.qml`. Layouts that set their own letter size (for example
  the small-key layouts) keep it.
- **Settings** (dconf `/sailfish/text_input/easy_keys`): `keySize` (0, 1,
  2), `boldLetters`, `highContrast`.
- **After applying or removing:** restart the keyboard with
  `systemctl --user restart maliit-server` (Patchmanager usually does this).
