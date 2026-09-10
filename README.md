# omarchy-floatiki-aero

A Frutiger Aero / liquid-glass theme for [Omarchy](https://omarchy.org/) (Hyprland).

Inspired by [diinki/diinki-aero](https://github.com/diinki/diinki-aero) — the same frosted
acrylic, translucent, skeuomorphic aesthetic — rebuilt natively on Omarchy's
config system instead of waybar/eww/wofi.

![aquarium](theme/backgrounds/aquarium.png)

## What's included

- **Hyprland look & feel** (`hypr/looknfeel.lua`):
  - Heavy liquid-glass backdrop blur (`size=6`, `passes=5`, `vibrancy=0.3`)
  - Frosted-glass blur on the bar, menu, clipboard, and image picker layers
  - Windows at 80% active / 75% inactive opacity (terminals slightly more opaque)
  - Teal-tinted shadows, 12px rounding, thin 1px borders, inactive dimming
  - Snappy `aeroBezier` animations with Aero-style popin
- **Theme palette** (`theme/`): dark teal backgrounds with a bright aqua accent `#20d0fc`
- **Liquid-glass shell surfaces**: translucent bar, menus, popups, tooltips, and
  notifications with cyan borders and glassy control states
- **3 Frutiger Aero wallpapers** (`theme/backgrounds/`)

## Prerequisites

- [Omarchy](https://omarchy.org/) (Arch-based, Hyprland + Quickshell shell)
- Hyprland (ships with Omarchy)

## Install

The installer backs up everything it replaces to
`~/.cache/omarchy-floatiki-aero/backup-<timestamp>/` before copying.

1. **Clone & install**

   ```bash
   git clone --depth 1 https://github.com/arikcloss/omarchy-floatiki-aero
   cd omarchy-floatiki-aero
   ./install.sh
   ```

   The bar should instantly become glassy. Log out and back in if any surface
   still looks solid.

   Options:

   | Flag | Effect |
   |------|--------|
   | `--transparent` | Also apply the fully transparent bar (`shell.json`) so blur shows through the whole bar |
   | `--no-reload` | Copy files only; skip activating the theme / reloading Hyprland |

   To restore, copy files back from the printed backup path (e.g.
   `cp -r ~/.cache/omarchy-floatiki-aero/backup-<timestamp>/config/* ~/.config/`).

### Manual install (no script)

```bash
# Back up your current configs first (script does this automatically):
cp ~/.config/hypr/looknfeel.lua ~/.config/hypr/looknfeel.lua.bak
cp ~/.config/omarchy/shell.toml ~/.config/omarchy/shell.toml.bak
mkdir -p ~/.config/omarchy/themes/frutiger-aero
cp -r ~/.config/omarchy/themes/frutiger-aero ~/.config/omarchy/themes/frutiger-aero.bak

# Install:
cp hypr/looknfeel.lua ~/.config/hypr/looknfeel.lua
cp -r theme/* ~/.config/omarchy/themes/frutiger-aero/
cp shell.toml ~/.config/omarchy/shell.toml

# Optional: transparent bar with blur show-through
cp shell.json ~/.config/omarchy/shell.json

# Activate:
omarchy theme set frutiger-aero
hyprctl reload
```

## Customization

All knobs are commented/obvious in the files:

| What | Where | Key values |
|------|-------|------------|
| Blur strength | `hypr/looknfeel.lua` → `decoration.blur` | `size`, `passes`, `vibrancy` |
| Window opacity | `hypr/looknfeel.lua` → `o.window(...)` | `opacity = "0.8 0.75"` |
| Surface transparency | `shell.toml` → `*-alpha` | lower = more see-through |
| Accent / borders | `theme/colors.toml` | `accent = "#20d0fc"` |
| Wallpapers | `theme/backgrounds/` | swap your own `.png` files |

## Revert

```bash
omarchy theme set catppuccin          # or any stock theme
# Restore the look & feel and surfaces from your install backup, e.g.:
cp -r ~/.cache/omarchy-floatiki-aero/backup-<timestamp>/config/* ~/.config/

# Or reset Omarchy stock configs entirely:
omarchy refresh hyprland              # restores stock looknfeel.lua
rm -rf ~/.config/omarchy/themes/frutiger-aero
```

## Credits

- Visual direction: [diinki-aero](https://github.com/diinki/diinki-aero)
- Wallpapers: from the diinki-aero repo
- Built for [Omarchy](https://omarchy.org/)

## License

MIT — see [license](license).