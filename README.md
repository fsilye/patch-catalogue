# Patch Catalogue

A small set of Patches for Sailfish OS, kept working on the newest version.
The [Patches](https://github.com/fsilye/Patches) app shows them next to the
Patchmanager Web Catalog on OpenRepos.

| Patch | Version | Licence | Made by |
|---|---|---|---|
| [Launcher Combined](patches/launcher-combined) | 1.9.0 | WTFPL | carmenfdezb, CODeRUS; port to 5.3 |
| [Force Cover size](patches/force-cover-size) | 1.6.1 | GPL-2.0-or-later | g7; port to 5.3 |
| [Launcher Search List](patches/launcher-search-list) | 0.3.0 | GPL-3.0-or-later | written for this catalogue |
| [Custom Lockscreen](patches/custom-lockscreen) | 0.2.1 | GPL-3.0-only | staple; easy to read presets added |
| [Solid Home Backgrounds](patches/solid-home-backgrounds) | 0.1.0 | GPL-3.0-or-later | written for this catalogue |
| [Easy Keys](patches/easy-keys) | 0.1.0 | GPL-3.0-or-later | written for this catalogue |
| [Colour Filter (experiment)](patches/colour-filter) | 0.1.0 | GPL-3.0-or-later | written for this catalogue |
| [Cover shape (experiment)](patches/cover-shape) | 0.1.0 | BSD-3-Clause | written for this catalogue; not together with Force Cover size |

Each Patch keeps the licence it has upstream: see the LICENSE and README in
its folder. The tools and documents of this repository are BSD-3-Clause.

## How it works

1. Each Patch is a folder in `patches/` with `patch.json`,
   `unified_diff.patch`, its LICENSE and any files it needs on the phone
   (settings page, translations).
2. On every push, GitHub Actions ([publish.yml](.github/workflows/publish.yml)):
   - tries each Patch on the public Sailfish OS packages with
     `tools/pm-test-patch`,
   - checks that the home screen Patches fit one after the other
     (`tools/check-stack`),
   - builds a zip per Patch and `catalogue.json` (`tools/build-catalogue`),
   - puts them on GitHub Pages.
3. Patches reads `catalogue.json` from GitHub Pages, merges it with the
   OpenRepos catalogue and tries each Patch on the phone before it is
   installed.

The format of `catalogue.json` is in [docs/CATALOGUE-FORMAT.md](docs/CATALOGUE-FORMAT.md).

## Sailfish OS versions

The newest public packages from Jolla are 5.3.0.15, so GitHub Actions tests
on 5.3.0.15. Versions given only to Cbeta testers, such as 5.3.0.28, are not
public: there the phone tries the Patch itself before it can be turned on.

## Changing a Patch

```sh
tools/pm-test-patch -v 5.3.0.15 patches/<id>     # does it fit?
tools/check-stack -v 5.3.0.15 launcher-combined force-cover-size launcher-search-list solid-home-backgrounds colour-filter
tools/build-catalogue /tmp/site                  # what will be published
```

Raise `catalogue.version` in `patch.json` with every change (the build also
writes it as the top-level `"version"` in the zip, so Patches can see which
version is installed). Never commit
files taken from Jolla's packages or from a phone; the diffs are enough.
See [docs/PORTING.md](docs/PORTING.md).
