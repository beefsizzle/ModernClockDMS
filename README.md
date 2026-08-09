# Modern Clock — a DankMaterialShell desktop widget

A minimal desktop clock: a large day name over the date and time, on a transparent
background with a drop shadow so it stays readable over any wallpaper.

```
              SUNDAY
           09 AUG 2026
          - 02:35 PM -
```

This is a port of [Prayag2's **Modern Clock**](https://github.com/Prayag2/kde_modernclock)
KDE Plasma plasmoid to DMS / Quickshell. That plasmoid is itself a port of the
Rainmeter **Mond** skin. All the original defaults are preserved: day at 72px with
17px tracking in Anurati, date and time at 19px with 3px tracking in Poppins, 5px
line spacing, white text, `dd MMM yyyy`, and a `-` separator around a 12-hour clock.

## Requirements

- DankMaterialShell **1.5.0** or newer (developed against 1.5.3)
- Quickshell with the `QtQuick.Effects` module (ships with Qt 6)

## Install

Clone or copy this directory to your DMS plugin folder:

```bash
git clone <this-repo> ~/.config/DankMaterialShell/plugins/ModernClock
```

Then enable it in **DMS Settings → Plugins**, and add the widget from
**Settings → Desktop Widgets**.

After any edit to the QML, reload without restarting the shell:

```bash
dms ipc call plugins reload modernClock
```

## Fonts

The **Day Font** and **Date & Time Font** settings are searchable dropdowns listing
every font installed on the system. Leave them on *Bundled default* to use the faces
that ship in this plugin's `fonts/` folder — Anurati for the day line, Poppins for
the date and time.

So there are two ways to get the original look, and the dropdown is the easier one:
install Anurati system-wide (drop it in `~/.local/share/fonts/` and run
`fc-cache -f`) and just pick it as the Day Font.

`fonts/Poppins.ttf` is included (Poppins Regular, SIL Open Font License 1.1 — see
`fonts/OFL.txt`).

**Anurati is not included.** It is licensed for personal use only and cannot be
redistributed. To use it as the *bundled default* rather than picking it from the
dropdown, supply the file yourself:

1. Download Anurati (for example from
   [behance.net/gallery/40672099/ANURATI-Free-Font](https://www.behance.net/gallery/40672099/ANURATI-Free-Font)).
2. Drop the file into this plugin's `fonts/` directory, named exactly `Anurati.otf`:

```bash
cp ~/Downloads/Anurati.otf ~/.config/DankMaterialShell/plugins/ModernClock/fonts/
```

3. Reload the plugin: `dms ipc call plugins reload modernClock`

Without it the day line falls back to the DMS UI font and the shell log shows a
warning — the widget still works, it just doesn't look like the original. Choosing
an explicit Day Font in the settings suppresses that warning.

Anurati has **no lowercase glyphs**, which is why *Uppercase Text* defaults to on.

## Settings

| Setting | Default | Notes |
| --- | --- | --- |
| Day Font | Bundled default | Searchable list of every installed font |
| Date & Time Font | Bundled default | Searchable list of every installed font |
| Show Day / Date / Time | on | Each line toggles independently |
| 24-Hour Format | off | Off matches the original (`hh:mm AP`) |
| Show Seconds | off | Switches the clock to second precision |
| Uppercase Text | on | Required for Anurati |
| Scale With Widget Size | off | See below |
| Use DMS Theme Colors | off | Uses `Theme.surfaceText`, ignoring the pickers |
| Day / Date / Time Color | `#FFFFFF` | Ignored when theme colors are on |
| Separator Character | `-` | Drawn on both sides of the time |
| Date Format | `dd MMM yyyy` | Qt date format string |
| Alignment | center | left / center / right |
| Day Font Size | 72 px | |
| Date & Time Font Size | 19 px | |
| Day / Date / Time Letter Spacing | 17 / 3 / 3 px | |
| Drop Shadow Strength | 60 % | 0 disables the shadow layer entirely |
| Background Opacity | 0 % | 0 is fully transparent, like the original |

### Scale with widget size

Desktop widgets are resizable, so the fixed 72/19/19 sizes only look right at one
size. With **Scale With Widget Size** on, the three font sizes, the letter spacing
and the line spacing are all derived from the widget's current width against a
640px reference, preserving the original 72 / 19 / 19 proportions. The font-size
and letter-spacing sliders are ignored while it is on.

## Credits

- Original plasmoid: [Prayag2/kde_modernclock](https://github.com/Prayag2/kde_modernclock) (GPL-3.0)
- Original design: the [Mond](https://www.deviantart.com/koffiedev/art/Mond-767620271) Rainmeter skin
- Poppins by Indian Type Foundry, Jonny Pinhorn (SIL OFL 1.1)
- Anurati by Emmeran Richard (personal use only, not redistributed here)

## License

The plugin code is GPL-3.0, matching the original plasmoid — see [LICENSE](LICENSE).

The bundled fonts are covered separately: Poppins is redistributed under the SIL
OFL 1.1, and Anurati is personal-use only and deliberately **not** tracked in git.
See [NOTICE.md](NOTICE.md) for the details and sources.
