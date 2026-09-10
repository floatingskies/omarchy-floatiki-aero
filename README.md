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

> Back up your current configs first:
> `cp ~/.config/omarchy/themes ~/.config/omarchy/themes.backup` (if present)

1. **Clone the repo**

   ```bash
   git clone --depth 1 https://github.com/arikcloss/omarchy-floatiki-aero
   cd omarchy-floatiki-aero
   ```

2. **Copy the Hyprland look & feel**

   ```bash
   cp hypr/looknfeel.lua ~/.config/hypr/looknfeel.lua
   ```

3. **Install the theme**

   ```bash
   mkdir -p ~/.config/omarchy/themes/frutiger-aero
   cp -r theme/* ~/.config/omarchy/themes/frutiger-aero/
   ```

4. **Apply the user-level shell overrides** (liquid-glass surfaces)

   ```bash
   cp shell.toml ~/.config/omarchy/shell.toml
   ```

5. **(Optional) Enable the transparent bar with blur show-through**

   ```bash
   cp shell.json ~/.config/omarchy/shell.json
   ```

6. **Activate**

   ```bash
   omarchy theme set frutiger-aero
   hyprctl reload
   ```

   The bar should instantly become glassy. Log out and back in if any surface
   still looks solid.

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
omarchy refresh hyprland              # restores stock looknfeel.lua
rm ~/.config/omarchy/shell.toml ~/.config/omarchy/shell.json   # (your copies if desired)
```

## Credits

- Visual direction: [diinki-aero](https://github.com/diinki/diinki-aero)
- Wallpapers: from the diinki-aero repo
- Built for [Omarchy](https://omarchy.org/)

## License

MIT — see [license](license) if you keep it in this repo.