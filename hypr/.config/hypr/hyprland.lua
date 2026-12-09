-----------------
---- HYPRLAND ----
------------------

-----------------------------
---- AUTOSTART & DAEMONS ----
-----------------------------

-- Make user scripts in ~/.local/bin available to everything launched from Hyprland.
local home = os.getenv("HOME")
local new_path = home .. "/.local/bin:" .. (os.getenv("PATH") or "")

hl.env("PATH", new_path)

-- Autostart.
hl.on("hyprland.start", function()
   hl.exec_cmd("waybar")
   hl.exec_cmd("xfce4-settings-daemon")
   hl.exec_cmd("thunar --daemon")
end)

hl.on("hyprland.start", function()
    hl.exec_cmd("easyeffects --gapplication-service")
end)

hl.on("hyprland.start", function()
    hl.exec_cmd("awww-daemon")
end)

-- Enable transparency and blur on the Waybar layer.
hl.layer_rule({
  match = { namespace = "^waybar$" },
  blur = true,
  blur_popups = true,
  ignore_alpha = 0.05,
})

-- XDG portals autostart.
hl.on("hyprland.start", function ()
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("systemctl --user stop xdg-desktop-portal xdg-desktop-portal-hyprland")
    hl.exec_cmd("systemctl --user start xdg-desktop-portal-hyprland")
end)

--------------------
---- MONITORS ------
--------------------

-- NOTE: output names and modes are specific to my hardware.
-- Run `hyprctl monitors` to find yours and adjust accordingly.

-- Primary monitor.
hl.monitor({
    output = "DP-1",
    mode = "2560x1440@180",
    position = "0x0",
    scale = 1,
})

-- Secondary monitor.
hl.monitor({
    output = "HDMI-A-1",
    mode = "1920x1080@75",
    position = "auto-center-right",
    scale = 1,
})


--------------------
---- PROGRAMS ------
--------------------

-- Default programs. Change them to whatever you prefer.
local terminal    = "kitty"
local fileManager = "thunar"
local menu        = "rofi"

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

-- Cursor.
hl.env("XCURSOR_THEME", "macOS")
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_THEME", "macOS-hypr")
hl.env("HYPRCURSOR_SIZE", "24")

-- Apply the cursor theme when Hyprland starts.
hl.on("hyprland.start", function()
    hl.exec_cmd("hyprctl setcursor macOS-hypr 24")
end)

-- Shake-to-find cursor plugin (dynamic-cursors).
-- Requires the plugin to be built and placed at the path below.
hl.permission(os.getenv("HOME") .. "/.local/share/hyprland/dynamic-cursors.so", "plugin", "allow")
hl.plugin.load(os.getenv("HOME") .. "/.local/share/hyprland/dynamic-cursors.so")

if hl.plugin.dynamic_cursors then
    hl.config {
        plugin = {
            dynamic_cursors = {
                enabled = true,
                mode = "none",
                shake = {
                    enabled = true,
                    threshold = 3.0,
                    base = 2.4,
                    speed = 10.0,
                    limit = 1.8,
                    timeout = 1500,
                },
                hyprcursor = {
                    enabled = true,
                    nearest = false,
                },
            },
        },
    }
end

-----------------------
---- LOOK AND FEEL ----
-----------------------

-- Qt apps fixes.
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "1")

-- Force a dark theme in Qt apps.
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("QT_STYLE_OVERRIDE", "fusion:dark")

-- Window layout.
hl.config({
    general = {
        gaps_in  = 5,
        gaps_out = 20,

        border_size = 2,

        col = {
            active_border   = "rgba(ffffffb3)",
            inactive_border = "rgba(595959aa)",
        },

        resize_on_border = false,

        allow_tearing = false,

        layout = "dwindle",
    },

-- Decorations, visual effects and blur.
    decoration = {
        rounding       = 10,
        rounding_power = 2,

        -- Opacity of active / inactive windows.
        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        -- Shadows.
        shadow = {
            enabled      = true,
            range        = 4,
            render_power = 3,
            color        = "0xee1a1a1a",
        },

        -- Blur.
        blur = {
            enabled           = true,
            size              = 15,
            passes            = 4,
            vibrancy          = 0.20,
            noise             = 0.0,
            new_optimizations = true,
        },
    },

    -- Rendering (same level as decoration).
    render = {
        use_shader_blur_blend = true,
    },

-- Enable / disable animations.
    animations = {
        enabled = true,
    },
})

-- Curves.
hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1}    } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1}    } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}       } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1}    } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}     } })

-- Spring physics (bouncy).
hl.curve("easy",           { type = "spring", mass = 1, stiffness = 238.1191, dampening = 24.21279333 })

-- Window animations.
hl.animation({ leaf = "global",        enabled = true,  speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",        enabled = true,  speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",       enabled = true,  speed = 4.79, spring = "easy" })
hl.animation({ leaf = "windowsIn",     enabled = true,  speed = 4.1,  spring = "easy",         style = "popin 87%" })
hl.animation({ leaf = "windowsOut",    enabled = true,  speed = 1.49, bezier = "linear",       style = "popin 87%" })

-- More animations.
hl.animation({ leaf = "fadeIn",        enabled = true,  speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true,  speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade",          enabled = true,  speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers",        enabled = true,  speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",      enabled = true,  speed = 4,    bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true,  speed = 1.5,  bezier = "linear",       style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true,  speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true,  speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces",    enabled = true,  speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn",  enabled = true,  speed = 1.21, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesOut", enabled = true,  speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "zoomFactor",    enabled = true,  speed = 7,    bezier = "quick" })

-- Rofi animation.
hl.layer_rule({
   match = { namespace = "^rofi$" },
   blur = true,
   ignore_alpha = 0.5,
   animation = "popin 80%",
})

-- Layout rules · DWINDLE
hl.config({
    dwindle = {
        preserve_split = true, -- You probably want this
    },
})

-- Layout rules · Master
hl.config({
    master = {
        new_status = "master",
    },
})

-- Layout rules · Scrolling
hl.config({
    scrolling = {
        fullscreen_on_one_column = true,
    },
})

--------------------
----    MISC    ----
--------------------

hl.config({
    misc = {
        force_default_wallpaper = 1,    -- -1 = random · 0 / 1 = disable the default wallpapers.
        disable_hyprland_logo   = true, -- Enable / disable the random Hyprland logo.
    },
    cursor = {
        no_hardware_cursors = 1,
    },
})

-- Anti-aliasing / blur settings for Waybar.
hl.layer_rule({
    match = { namespace = "^waybar$" },
    blur = true,
    blur_popups = true,
    xray = true,
    ignore_alpha = 0.5,
})

hl.layer_rule({
    match = { namespace = "^rofi$" },
    blur = true,
    ignore_alpha = 0.5,
})

-- Fix for tiling artifacts with Electron apps.
hl.config({
    render = {
        expand_undersized_textures = false
    }
})

------------------
----  INPUT   ----
------------------

-- Keyboard.
hl.config({
    input = {
        kb_layout  = "es",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

-- Focus follows the mouse.
        follow_mouse = 1,

-- Mouse sensitivity · -1.0 to 1.0 · 0 = unchanged.
        sensitivity = 0,

-- Touchpad.
        touchpad = {
            natural_scroll = false,
        },
    },
})

-- Touchpad gestures.
hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace"
})

-- Per-device rules. Example (use `hyprctl devices` to find the device name):
-- hl.device({
--     name        = "your-mouse-name",
--     sensitivity = -0.5,
-- })

------------------
---- KEYBINDS ----
------------------

-- Feel free to change them. More info: https://wiki.hypr.land/Configuring/Basics/Binds/

local mainMod = "SUPER"

-- Main applications and scripts.
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu .. " -show drun"))

-- Exit the compositor.
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))

-- Window management and states.
local closeWindowBind = hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))    -- dwindle only

-- Screenshots.
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd('sh -c "HYPRSHOT_DIR=$HOME/Screenshots hyprshot -m region"'))

-- Move focus with the arrow keys.
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Workspaces · mainMod + [1 - 10] = switch to workspace · mainMod + SHIFT + [1 - 10] = move window to workspace.
for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i}))
    hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
end

-- Hide (minimize) a window.
hl.bind(mainMod .. " + SHIFT + S", function ()
    local win = hl.get_active_window()
    if win then
        hl.dispatch(hl.dsp.window.tag({ tag = "minimized", window = win }))
        hl.dispatch(hl.dsp.window.move({ workspace = "special:minimized", follow = false }))
    end
end)

-- Show (restore) minimized windows.
hl.bind(mainMod .. " + S", function ()
    local current_ws = hl.get_active_workspace()
    -- Find the windows with the tag and pull them to the current workspace.
    hl.dispatch(hl.dsp.window.move({ workspace = current_ws, window = "tag:minimized" }))
    hl.dispatch(hl.dsp.window.clear_tags({ window = "tag:minimized" }))
end)

-- Workspaces · with the mouse wheel.
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move / resize windows · with the mouse.
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop / keyboard media keys · volume, microphone and brightness.
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })

-- Laptop / keyboard media keys · playback · via playerctl.
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

-----------------------------
---- WINDOWS & WORKSPACES ----
-----------------------------

-- Ignore maximize requests sent by apps · avoids distortion issues.
local suppressMaximizeRule = hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

-- Fix for visual glitches and dragging issues in XWayland.
hl.window_rule({
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})
