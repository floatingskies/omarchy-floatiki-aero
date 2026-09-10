# Experimental branch: `experimental/win7-aero`

A shot at a **real** Windows 7 / Frutiger Aero look instead of the liquid-glass
style on `main`. Justifying the word "real" with one big trick:

## The glossy screen shader

`shaders/glossy.frag` is a Hyprland **screen shader** applied over the whole
desktop (`decoration:screen_shader`). It adds:

- a **glossy sheen** — a bright, deliberately-visible band of light across the
  top of the screen that fades like reflection off glass, plus a narrow "glare"
  hotspot just below the top edge;
- a **saturation boost** for that saturated Frutiger Aero color feel;
- an **Aero-glass blue tint** toward the screen borders (like the classic
  glass frame around the display);
- a **soft vignette** that opens up the center, like Aero panels.

Turn it off instantly for comparison:

```bash
hyprctl keyword decoration:screen_shader ""
hyprctl reload
```

## How it differs from `main`

| Aspect            | `main` (liquid glass)              | `experimental/win7-aero`          |
|-------------------|------------------------------------|-----------------------------------|
| Window bodies     | 80% / 75% translucent, blue edges  | 100% / 97% solid (Win7 was solid) |
| Blur              | heavy (size 6, vibrancy 0.3)       | soft Aero (size 4, vibrancy 0.35) |
| Borders           | 1px flat cyan                      | 2px glossy blue **gradient**, light-to-dark |
| Rounding          | 14px porcelain                     | 4px (Win7 chrome was near-square) |
| Screen sheen      | none                               | glossy.frag over everything       |
| Palette           | dark teal `#081a1a`                | "Harmony" deep sky `#12202f`, bright sky-blue accents |
| Tooltips          | dark glass                         | Win7 bubble-yellow `#fffed4`      |
| Taskbar / menu    | fully transparent                  | translucent dark glass (0.55/0.6) |
| Dim inactive      | —                                  | off (Win7 never dimmed)           |

## Install

Same script as `main`, it now also drops the shader at
`~/.config/hypr/glossy.frag`:

```bash
git clone --depth 1 --branch experimental/win7-aero \
  https://github.com/arikcloss/omarchy-floatiki-aero
cd omarchy-floatiki-aero
./install.sh
```

Backup/restore behavior is unchanged.

## Tuning

The sheen is the most noticeable element. If it's too strong/weak for you,
edit `~/.config/hypr/glossy.frag` and bump the `topSheen` (0.14) or `glare`
(0.10) multipliers, then:

```bash
hyprctl reload
```

## Disclaimer

This is an experiment. The shader is cheap and runs fine on any GPU that
supports GLES3, but the sheen half-fakes reflections that in a real Aero
desktop only appeared on window chrome. It's a vibe, not a recreation.

Switch back to the stable theme:

```bash
git checkout main
./install.sh
```