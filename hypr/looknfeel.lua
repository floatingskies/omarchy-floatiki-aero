-- Windows 7 / real Frutiger Aero glossy look.
-- Chrome-style glass borders, soft Aero backdrop blur, solid window bodies,
-- and a glossy screen shader for the reflective sheen.

local home = os.getenv("HOME") or ""

-- https://wiki.hypr.land/Configuring/Basics/Variables/#general
hl.config({
  general = {
    gaps_in = 2,
    gaps_out = 4,
    -- Win7 glass frame: a subtle 2px border reads like the old chrome.
    border_size = 2,
    layout = "dwindle",
    resize_on_border = true,

    col = {
      -- Active window: glossy blue "glass frame" gradient, light at the top.
      active_border = {
        colors = { "rgb(9ee8ff)", "rgb(2a7ad4)" },
        angle = 90,
      },
      inactive_border = {
        colors = { "rgb(2a3442)", "rgb(12161e)" },
        angle = 90,
      },
    },
  },
})

-- https://wiki.hypr.land/Configuring/Basics/Variables/#decoration
hl.config({
  decoration = {
    -- Windows 7 window bodies were essentially square with a hair of rounding.
    rounding = 4,
    dim_inactive = false,

    -- Soft Aero shadow under windows.
    shadow = {
      enabled = true,
      range = 20,
      render_power = 4,
      color = "rgba(0,0,0,0.30)",
    },

    -- Glass blur: soft, wide, with a strong frutiger saturation bleed.
    blur = {
      enabled = true,
      size = 4,
      passes = 3,
      vibrancy = 0.35,
      noise = 0.02,
      contrast = 1.0,
      brightness = 1.0,
    },

    -- Glossy screen-wide sheen (see shaders/glossy.frag).
    screen_shader = home .. "/.config/hypr/glossy.frag",
  },
})

-- Win7 animation feel: quick ~200ms ease-out sweeps.
hl.curve("win7Ease", { type = "bezier", points = { { 0.33, 1 }, { 0.68, 1 } } })

hl.animation({ leaf = "windows", enabled = true, speed = 5, bezier = "win7Ease" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 4, bezier = "win7Ease", style = "popin 85%" })
hl.animation({ leaf = "border", enabled = true, speed = 6, bezier = "win7Ease" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 4, bezier = "default" })
hl.animation({ leaf = "fade", enabled = true, speed = 5, bezier = "default" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 5, bezier = "default" })

-- Glass blur on shell layers (taskbar / start-menu style surfaces).
-- xray makes the backdrop blur sample the background directly instead of
-- double-frosting the layer's own paint, so menus read as clear glossy glass
-- rather than milky frosted plastic.
hl.layer_rule({ blur = true, ignore_alpha = 0.1, match = { namespace = "omarchy-bar" } })
hl.layer_rule({ blur = true, xray = true, ignore_alpha = 0.08, match = { namespace = "^omarchy-menu$" } })
hl.layer_rule({ blur = true, xray = true, ignore_alpha = 0.08, match = { namespace = "^omarchy-clipboard$" } })
hl.layer_rule({ blur = true, xray = true, ignore_alpha = 0.08, match = { namespace = "^omarchy-image-selector$" } })

-- Windows 7 window bodies were solid; only give a whisper of inactive fade.
o.window({ tag = "default-opacity" }, { opacity = "1.0 0.97" })

-- https://wiki.hypr.land/Configuring/Dwindle-Layout/
hl.config({
  dwindle = {
    preserve_split = true,
  },
})