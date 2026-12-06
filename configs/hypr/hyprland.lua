------------------
---- MONITORS ----
------------------

hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = "auto",
})


---------------------
---- MY PROGRAMS ----
---------------------

local terminal    = "kitty"
local fileManager = "dolphin"
local menu        = "hyprlauncher"
local browser     = "thorium-browser-avx2"

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

-- Essential cursor variables

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- Essential Wayland and desktop session variables
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")

-- Toolkit backend variables (forces apps to use Wayland natively)
hl.env("GDK_BACKEND", "wayland,x11,*")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("SDL_VIDEODRIVER", "wayland")
hl.env("CLUTTER_BACKEND", "wayland")

-- Essential Fcitx variables
hl.env("GTK_IM_MODULE", "fcitx")
hl.env("QT_IM_MODULE", "fcitx")
hl.env("XMODIFIERS", "@im=fcitx")
hl.env("SDL_IM_MODULE", "fcitx")

-- Waybar variables
hl.env("GTK_THEME", "Adwaita:dark")

-------------------
---- AUTOSTART ----
-------------------

-- Autostart essential background daemons and utilities
hl.on("hyprland.start", function ()
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP") -- Sync Wayland env with D-Bus/systemd
    hl.exec_cmd("waybar") -- Status bar
    hl.exec_cmd("command -v swaybg >/dev/null && swaybg -i /home/khang/wallpaper.jpg -m fill || hyprpaper") -- Static wallpaper (swaybg is much lighter; hyprpaper fallback)
    hl.exec_cmd("hypridle") -- Idle daemon (dim, lock, dpms, suspend)
    hl.exec_cmd("wl-paste --type text --watch cliphist store") -- Clipboard history recorder
    hl.exec_cmd("wl-paste --type image --watch cliphist store") -- Clipboard image history
    hl.exec_cmd("systemctl --user start hyprpolkitagent") -- Authentication agent for GUI admin prompts
    hl.exec_cmd("fcitx5 -d") -- Start fcitx5 input method daemon
    hl.exec_cmd("systemctl --user stop plasma-xdg-desktop-portal-kde") -- KDE portal is not routed to under Hyprland; free its RAM
    hl.exec_cmd("swaync") -- Notification
    hl.exec_cmd("/home/khang/.config/hypr/power-profile-watch.sh") -- OSD notifications for power profile changes

end)

-----------------------
----- PERMISSIONS -----
-----------------------

hl.config({
  ecosystem = {
    enforce_permissions = true,
  },
})

hl.permission("/usr/(bin|local/bin)/grim", "screencopy", "allow")
hl.permission("/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland", "screencopy", "allow")
hl.permission("/usr/(bin|local/bin)/hyprpm", "plugin", "allow")

-----------------------
---- LOOK AND FEEL ----
-----------------------

hl.config({
    general = {
        gaps_in  = 4,
        gaps_out = 10,

        border_size = 2,

        col = {
            active_border   = "rgba(7aa2f7ee)",
            inactive_border = "rgba(595959aa)",
        },

        -- Set to true to enable resizing windows by clicking and dragging on borders and gaps
        resize_on_border = false,

        allow_tearing = false,

        layout = "dwindle",
    },

    decoration = {
        rounding       = 12,
        rounding_power = 2,

        -- Change transparency of focused and unfocused windows
        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled      = false, -- Disabled for better performance on Intel HD Graphics
        },

        blur = {
            enabled   = false,
            size      = 3,
          passes    = 1,
          vibrancy  = 0.1696,
        },
    },

    animations = {
        enabled = true,
    },
})

-- Default curves and animations, see https://wiki.hypr.land/configuring/core/animations/
hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1}    } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1}    } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}       } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1}    } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}     } })

-- Default springs
hl.curve("easy",           { type = "spring", mass = 1, stiffness = 238.1191, damping = 24.21279333 })

hl.animation({ leaf = "global",        enabled = true,  speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",        enabled = true,  speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",       enabled = true,  speed = 4.79, spring = "easy" })
hl.animation({ leaf = "windowsIn",     enabled = true,  speed = 4.1,  spring = "easy",         style = "popin 87%" })
hl.animation({ leaf = "windowsOut",    enabled = true,  speed = 1.49, bezier = "linear",       style = "popin 87%" })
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

-- See https://wiki.hypr.land/configuring/layouts/dwindle-layout/ for more
hl.config({
    dwindle = {
        preserve_split = true,
    },
})

-- See https://wiki.hypr.land/configuring/layouts/master-layout/ for more
hl.config({
    master = {
        new_status = "master",
    },
})

-- See https://wiki.hypr.land/configuring/layouts/scrolling-layout/ for more
hl.config({
    scrolling = {
        fullscreen_on_one_column = true,
    },
})

----------------
----  MISC  ----
----------------

hl.config({
    misc = {
        force_default_wallpaper = 1,    -- Disables the anime mascot wallpapers
            disable_hyprland_logo   = false, -- Disables the random Hyprland logo background
    },
})

----------------
---- LAYERS ----
----------------

hl.config({
    layers = {
        allow_new_top_layers_over_existing_fullscreen = true, -- Set to false to make newly mapped top layers render below existing covering fullscreen window
    },
})

----------------
---- INPUT ----
----------------

hl.config({
    input = {
        kb_layout  = "us",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        follow_mouse = 1,

        sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

        touchpad = {
            natural_scroll = true, -- Set to true if you prefer natural/inverted scrolling on your touchpad
        },
    },
})

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace"
})


---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "META" -- Sets "Windows" key as main modifier

-- Core applications & utilities
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd("wofi --show drun"))

-- Toggle input method (English <-> Vietnamese) globally, like Windows' Win+Space
hl.bind(mainMod .. " + space", hl.dsp.exec_cmd("fcitx5-remote -t"))

-- Task manager (Ctrl+Shift+Esc, like Windows)
hl.bind("CTRL + SHIFT + Escape", hl.dsp.exec_cmd("resources"))

-- Window management
hl.bind(mainMod .. " + W", hl.dsp.window.close())
hl.bind(mainMod .. " + M", hl.dsp.window.float()) -- Toggle floating (draggable & resizable)
hl.bind(mainMod .. " + F11", hl.dsp.window.fullscreen(0)) -- True fullscreen
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.exec_cmd("wlogout")) -- Power / Logout menu
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("cliphist list | wofi --dmenu | cliphist decode | wl-copy"))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))    -- dwindle only

-- Emoji picker
hl.bind(mainMod .. " + period", hl.dsp.exec_cmd("wofi-emoji"))

-- Screenshots (grim + slurp)
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd("/home/khang/.config/hypr/screenshot.sh"))

-- Show Desktop (toggles all current windows to a special desktop workspace)
local peeking = false

hl.bind(mainMod .. " + D", function()
peeking = not peeking
hl.config({
    decoration = {
        active_opacity = peeking and 0 or 1.0,
        inactive_opacity = peeking and 0 or 1.0,
        blur = { enabled = not peeking },
    },
})
end)

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i}))
    hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
    end

-- Move to next/previous workspace with mainMod + CTRL + Left/Right
    hl.bind(mainMod .. " + CTRL + left",  hl.dsp.focus({ workspace = "r-1" }))
    hl.bind(mainMod .. " + CTRL + right", hl.dsp.focus({ workspace = "r+1" }))

-- Move active window to a workspace with mainMod + SHIFT + CTRL + Left/Right
    hl.bind(mainMod .. " + SHIFT + CTRL + left",   hl.dsp.window.move({ workspace = "r-1" }))
    hl.bind(mainMod .. " + SHIFT + CTRL + right",  hl.dsp.window.move({ workspace = "r+1" }))
    -- Scroll through existing workspaces with mainMod + scroll
    hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
    hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

    -- Move/resize windows with mainMod + LMB/RMB and dragging
    hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
    hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

    -- Laptop multimedia keys for volume and LCD brightness (with OSD notifications)
    hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("/home/khang/.config/hypr/osd.sh volume-up"),        { locked = true, repeating = true })
    hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("/home/khang/.config/hypr/osd.sh volume-down"),      { locked = true, repeating = true })
    hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("/home/khang/.config/hypr/osd.sh volume-mute"),      { locked = true, repeating = true })
    hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("/home/khang/.config/hypr/osd.sh mic-mute"),         { locked = true, repeating = true })
    hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("/home/khang/.config/hypr/osd.sh brightness-up"),   { locked = true, repeating = true })
    hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("/home/khang/.config/hypr/osd.sh brightness-down"), { locked = true, repeating = true })

    -- Requires playerctl
    hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
    hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
    hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
    hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

    --------------------------------
    ---- WINDOWS AND WORKSPACES ----
    --------------------------------

    -- See https://wiki.hypr.land/configuring/core/rules/

    -- Example window rules that are useful

    local suppressMaximizeRule = hl.window_rule({
        -- Ignore maximize requests from all apps. You'll probably like this.
        name  = "suppress-maximize-events",
        match = { class = ".*" },

        suppress_event = "maximize",
    })
    -- suppressMaximizeRule:set_enabled(false)

    hl.window_rule({
        -- Fix some dragging issues with XWayland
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

    -- Layer rules also return a handle.
    -- local overlayLayerRule = hl.layer_rule({
    --     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)

-- Hyprland-run windowrule
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})

-- Keep satty (screenshot annotator) floating, centered and a sane size
hl.window_rule({
    name  = "float-satty",
    match = { class = "com.gabm.satty" },

    float  = true,
    center = true,
    size   = "900 600",
})

-- Floating scratchpad terminal for TUIs (nmtui, bluetui)
hl.window_rule({
    name  = "float-scratchpad",
    match = { class = "scratchpad" },

    float  = true,
    center = true,
    size   = "900 600",
})
