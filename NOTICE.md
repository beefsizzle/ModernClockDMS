# Third-party notices

The plugin's own code is GPL-3.0 (see `LICENSE`), matching the plasmoid it was
ported from. The bundled fonts are covered separately, as recorded here.

## Poppins — `fonts/Poppins.ttf`

- Designers: Indian Type Foundry, Jonny Pinhorn
- License: SIL Open Font License 1.1 — full text in `fonts/OFL.txt`
- Source: <https://fonts.google.com/specimen/Poppins>

The OFL permits redistribution, so this file is tracked in git and ships with the
plugin.

## Anurati — `fonts/Anurati.otf`

- Designer: Emmeran Richard
- Source: <https://www.behance.net/gallery/40672099/ANURATI-Free-Font>
- License: distributed as **free for personal use**. Commercial use requires
  permission from the designer.

**This file is deliberately not tracked in git** (see `.gitignore`). It is
installed locally for personal use only and must not be redistributed as part of
this plugin.

Two things worth recording, because both are easy to misread:

- The font's own `name` table contains **no license fields at all** (no nameID 13
  "License Description", no nameID 14 "License URL"). The personal-use terms come
  from the designer's Behance posting, not from the file.
- Its copyright string reads `Copyright 2016 Adobe Systems Incorporated. All
  rights reserved.` This is a leftover default from the FontLab template it was
  built with. Anurati is **not** an Adobe font; the `Designer` field is the
  accurate one.

The upstream plasmoid (`Prayag2/kde_modernclock`) does ship `Anurati.otf` inside a
GPLv3 package. That does not appear to be a grant of redistribution rights — the
upstream README carries no font credit or license note — so this port does not
rely on it.

### Not "fair use"

Fair use is a US copyright doctrine for *unlicensed* use of a work, decided case
by case by a court. It is not a license and cannot be self-granted by a project.
Nothing here depends on it: personal use of Anurati is covered by the designer's
own terms, and this repository simply does not redistribute the file.

If this plugin is ever published, `fonts/Anurati.otf` must stay untracked and
users should be pointed at the designer's page to obtain it themselves — which is
what `README.md` does.
