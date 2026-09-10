-- Frutiger Aero look and feel — glassy, translucent, skeuomorphic depth.

-- https://wiki.hypr.land/Configuring/Basics/Variables/#general
hl.config({
  general = {
    gaps_in = 5,
    gaps_out = 10,
    border_size = 1,
    layout = "dwindle",
    resize_on_border = true,
  },
})

-- https://wiki.hypr.land/Configuring/Basics/Variables/#decoration
hl.config({
  decoration = {
    rounding = 12,
    dim_inactive = true,
    dim_strength = 0.1,

    shadow = {
      enabled = true,
      range = 16,
      render_power = 5,
      color = "rgba(0,20,20,0.35)",
    },

    blur = {
      enabled = true,
      size = 6,
      passes = 5,
      vibrancy = 0.3,
      noise = 0.02,
      contrast = 0.9,
      brightness = 0.8,
    },
  },
})

-- Frutiger Aero bezier — fast, snappy, like the original aero feel.
hl.curve("aeroBezier", { type = "bezier", points = { { 0, 1 }, { 0.18, 1 } } })

hl.animation({ leaf = "windows", enabled = true, speed = 1.5, bezier = "aeroBezier" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 2, bezier = "aeroBezier", style = "popin 95%" })
hl.animation({ leaf = "border", enabled = true, speed = 12, bezier = "aeroBezier" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 5, bezier = "default" })
hl.animation({ leaf = "fade", enabled = true, speed = 6, bezier = "default" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 6, bezier = "default" })

-- Skeuomorphic glass blur on shell layers — mimics diiki-aero's
-- waybar/wofi/eww blur rules. The bar and menus get a frosted-glass
-- backdrop blur so they look like translucent acrylic panels.
hl.layer_rule({ blur = true, ignore_alpha = 0.15, match = { namespace = "omarchy-bar" } })
hl.layer_rule({ blur = true, ignore_alpha = 0.1, match = { namespace = "^omarchy-menu$" } })
hl.layer_rule({ blur = true, ignore_alpha = 0.1, match = { namespace = "^omarchy-clipboard$" } })
hl.layer_rule({ blur = true, ignore_alpha = 0.1, match = { namespace = "^omarchy-image-selector$" } })

-- Default window opacity — subtle glass translucency like diiki-aero's
-- active_opacity=1.0 / inactive_opacity=1 but with Omarchy's gentle fade.
o.window({ tag = "default-opacity" }, { opacity = "0.8 0.75" })

-- Terminals stay slightly more opaque for readability.
o.window({ class = "^(kitty|foot|alacritty|ghostty)$" }, { opacity = "0.85 0.8" })

-- https://wiki.hypr.land/Configuring/Dwindle-Layout/
hl.config({
  dwindle = {
    preserve_split = true,
  },
})
