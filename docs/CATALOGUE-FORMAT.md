# catalogue.json, format 1

`tools/build-catalogue` writes this file. It uses the field names of the
Patchmanager Web Catalog (`coderus.openrepos.net/pm2/api`), so an app can
show both with the same pages. Fields marked *new* are not in the Web Catalog.

```json
{
  "catalogue": "Patch Catalogue",
  "format": 1,
  "home": "https://github.com/fsilye/patch-catalogue",
  "projects": [ PROJECT, ... ]
}
```

## PROJECT

| Field | Meaning |
|---|---|
| `name` | The Patch's id, also its folder in `patches/` and on the phone |
| `display_name` | Name to show |
| `description` | Text to show |
| `category` | As in Patchmanager: `homescreen`, `keyboard`, `other`, … |
| `author` | Who looks after this copy |
| `authors` *new* | Everyone who made it |
| `licence` *new* | SPDX id of the Patch's licence |
| `sources` | This Patch's folder on GitHub |
| `upstream` *new* | Where the original lives, or `null` |
| `screenshots` | `[{"screenshot": "screenshots/<id>/<file>"}]`, relative to catalogue.json |
| `files` | The versions, newest first (now always one) |

## files[]

| Field | Meaning |
|---|---|
| `project` | Same as `name` |
| `version` | The Patch's version |
| `compatible` | Sailfish OS versions it was tested on |
| `compatibleRange` *new* | Range as in Patches' patch.json, e.g. `">=5.3 <5.4"` |
| `document` | The zip, relative to catalogue.json |
| `uploaded` | ISO date of the last change |
| `tested` *new* | `{"5.3.0.15": "fits"}`: pm-test-patch's result per version (`fits`, `offsets`, `fails`, `missing`, `not-public`, `error`) |

Links are relative to `catalogue.json` unless `--base-url` is given.

## The zip

All files of the Patch's folder except `README.md`, `ts/` and
`screenshots/`, at the top level, so that unzipping into
`/usr/share/patchmanager/patches/<name>/` gives a Patch folder as
Patchmanager expects. The zip's `patch.json` is the one from the repository.
