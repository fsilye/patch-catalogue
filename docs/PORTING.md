# Porting a Patch to a new Sailfish OS version

1. Try it: `tools/pm-test-patch -v <new version> patches/<id>`.
   If it fits, add the version to `compatible` and you are done.
2. If it does not fit, get the original files of the old version (where the
   Patch fits) and of the new one. Take them from Jolla's public packages
   (the cache of pm-test-patch) or from a phone with no Patch active.
   Keep them outside this repository: they are Jolla's.
3. Apply the Patch to the old files, then merge into the new ones:

   ```sh
   git merge-file patched-old orig-old orig-new   # writes into patched-old
   ```

   Fix each conflict by hand. Keep what Jolla added in the new version.
4. Make the new diff (paths `a/usr/…` and `b/usr/…`, `/dev/null` for new
   files), put it in `unified_diff.patch` and try it again with
   pm-test-patch and `tools/check-stack`.
5. Raise `catalogue.version`, and say what changed in the Patch's README.
   For a GPL Patch, add a line to the changed files that you changed them.

The Sailfish OS versions only Cbeta testers get are not public. Test those
on the phone: Patches tries the Patch before it can be turned on.
