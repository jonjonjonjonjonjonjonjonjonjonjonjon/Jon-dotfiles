-- ~/.config/hypr/hyprland.lua

------------------
---- MONITORS ----
------------------

hl.monitor({
    output = "DP-3",
    mode = "3440x1440@180",
    position = "0x1080",
    scale = 1,
})

hl.monitor({
    output = "HDMI-A-1",
    mode = "1920x1080@60.00Hz",
    position = "0x0",
    scale = 1,
})
---------------------
---- MY PROGRAMS ----
---------------------

local terminal = "kitty -1"
local fileManager = "nemo"
local menu = "fuzzel"
local mainMod = "SUPER"
local hy3 = hl.plugin.hy3

-------------------
---- AUTOSTART ----
-------------------

hl.workspace_rule({
    workspace = 1,
    monitor = "DP-3",
})

hl.on("hyprland.start", function()
    hl.exec_cmd("kitty -1 --start-as hidden")
    hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")

    hl.exec_cmd("hyprctl setcursor Hackneyed-24px 24")

    hl.exec_cmd("wl-paste --watch cliphist store")

    hl.exec_cmd("qs -c overview")
    hl.exec_cmd("qs")

    hl.exec_cmd("swaybg -o 'DP-3' -i ~/Pictures/Wallpapers/skull.png")
    hl.exec_cmd("swaybg -o 'HDMI-A-1' -i ~/Pictures/Wallpapers/Traveller.jpg")

    hl.exec_cmd("$HOME/.config/eww/scripts/start.sh")

    hl.exec_cmd("blueman-applet & disown")
    hl.exec_cmd("nm-applet & disown")

    hl.exec_cmd("hyprpm reload -n")

    hl.exec_cmd("hyprctl setcursor eldritch-great-old-green-cursors 25")

    hl.exec_cmd([[hyprctl dispatch "hl.dsp.focus({ workspace = 1 })"]])
    hl.exec_cmd([[hyprctl dispatch "hl.dsp.workspace.toggle_special('magic')"]])
    hl.exec_cmd([[hyprctl dispatch "hl.dsp.exec_cmd('kitty -1 -e sudo timeshift --check')"]]) --nedded to spawn in special workspace its stupid but it works
end)

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("LANG", "pt_PT.UTF-8")

-----------------------
---- LOOK AND FEEL ----
-----------------------

hl.config({

    plugin = {

        hy3 = {
            no_gaps_when_only = false,
            node_collapse_policy = 2,
            group_inset = 10,
            tab_first_window = false,
            tabs = {
                radius = 0,
                height = 15,
                padding = 0,
            },
        },
    },
    general = {

        gaps_in = 5,
        gaps_out = 10,

        border_size = 3,

        col = {
            active_border = { colors = { "#89c559", "#7159c5" }, angle = 45 },
            inactive_border = "rgb(000000)",
        },

        resize_on_border = true,

        allow_tearing = false,

        layout = "hy3",
    },

    decoration = {

        rounding = 0,

        active_opacity = 1.0,
        inactive_opacity = 0.8,

        shadow = {
            enabled = true,
            range = 16,
            render_power = 4,
            color = "rgba(00000000)",
        },

        blur = {
            enabled = true,
            new_optimizations = true,
            size = 2,
            passes = 3,
            vibrancy = 0.1696,
        },
    },

    animations = {
        enabled = true,
    },

    dwindle = {
        preserve_split = true,
    },

    master = {
        new_status = "master",
    },

    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo = true,
    },

    cursor = {
        no_hardware_cursors = true,
    },

    input = {

        kb_layout = "us",
        kb_variant = "intl",

        kb_options = "grp:alt_shift_toggle,caps:escape_shifted_capslock",

        follow_mouse = 1,

        sensitivity = 0,

        touchpad = {
            natural_scroll = false,
        },
    },
})

----------------
---- CURVES ----
----------------

hl.curve("myBezier", {
    type = "bezier",
    points = {
        { 0,    1 },
        { 0.18, 1.0 },
    },
})

--------------------
---- ANIMATIONS ----
--------------------

hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 2,
    bezier = "myBezier",
})

hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 2,
    bezier = "myBezier",
    style = "popin 95%",
})

hl.animation({
    leaf = "border",
    enabled = true,
    speed = 12,
    bezier = "myBezier",
})

hl.animation({
    leaf = "fade",
    enabled = false,
    speed = 2,
    bezier = "default",
})

hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 2,
    bezier = "default",
})

---------------------
---- KEYBINDINGS ----
---------------------

hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))

hl.bind(mainMod .. " + ALT + Return", hl.dsp.exec_cmd(terminal .. " -e tmux"))

hl.bind(mainMod .. " + Q", hy3.kill_active())

hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd("hyprshot --mode region --output-folder /tmp"))

hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))

hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))

hl.bind(mainMod .. " + C", hl.dsp.exec_cmd("~/.config/fuzzel/fuzzel-cliphist.sh && pkill fuzzel"))

hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = 0 }))

hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd(menu .. " || pkill " .. menu))

hl.bind(mainMod .. " + TAB", hl.dsp.exec_cmd("qs ipc -c overview call overview toggle"))

hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("librewolf"))

hl.bind(mainMod .. " + SHIFT + E", hl.dsp.exec_cmd("bemoji || pkill fuzzel"))

hl.bind(mainMod .. " + MINUS", hy3.change_group("opposite"))

hl.bind(mainMod .. " + SHIFT + P", hl.dsp.exec_cmd("qs ipc call power toggle"))

hl.bind(mainMod .. " + X", hl.dsp.exec_cmd(terminal .. " -e nvim"))

hl.bind(mainMod .. " +  SHIFT + F", hl.dsp.exec_cmd("~/.config/hypr/files.sh"))

hl.bind(mainMod .. " + S", hy3.make_group("v"))
hl.bind(mainMod .. " + A", hy3.make_group("h"))

hl.bind(mainMod .. " + Z", hy3.change_group("toggletab"))

hl.bind(mainMod .. " + left", hy3.move_focus("l"))
hl.bind(mainMod .. " + down", hy3.move_focus("d"))
hl.bind(mainMod .. " + up", hy3.move_focus("u"))
hl.bind(mainMod .. " + right", hy3.move_focus("r"))

hl.bind(mainMod .. " + SHIFT + left", hy3.move_window("l"))
hl.bind(mainMod .. " + SHIFT + down", hy3.move_window("d"))
hl.bind(mainMod .. " + SHIFT + up", hy3.move_window("u"))
hl.bind(mainMod .. " + SHIFT + right", hy3.move_window("r"))

hl.bind(mainMod .. " + CTRL + up", hy3.change_focus("raise"))
hl.bind(mainMod .. " + CTRL + down", hy3.change_focus("lower"))

hl.bind(mainMod .. " + CTRL + right", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + CTRL + SHIFT + right", hl.dsp.window.move({ workspace = "e+1" }))
hl.bind(mainMod .. " + CTRL + left", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + CTRL + SHIFT + left", hl.dsp.window.move({ workspace = "e-1" }))

hl.bind(mainMod .. " + ALT + left", hl.dsp.window.resize({ x = 100, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + ALT + down", hl.dsp.window.resize({ x = 0, y = 100, relative = true }), { repeating = true })
hl.bind(mainMod .. " + ALT + up", hl.dsp.window.resize({ x = 0, y = -100, relative = true }), { repeating = true })
hl.bind(mainMod .. " + ALT + right", hl.dsp.window.resize({ x = -100, y = 0, relative = true }), { repeating = true })

hl.bind(mainMod .. " + H", hy3.move_focus("l"))
hl.bind(mainMod .. " + J", hy3.move_focus("d"))
hl.bind(mainMod .. " + K", hy3.move_focus("u"))
hl.bind(mainMod .. " + L", hy3.move_focus("r"))

hl.bind(mainMod .. " + SHIFT + H", hy3.move_window("l"))
hl.bind(mainMod .. " + SHIFT + J", hy3.move_window("d"))
hl.bind(mainMod .. " + SHIFT + K", hy3.move_window("u"))
hl.bind(mainMod .. " + SHIFT + L", hy3.move_window("r"))

hl.bind(mainMod .. " + CTRL + K", hy3.change_focus("raise"))
hl.bind(mainMod .. " + CTRL + J", hy3.change_focus("lower"))

hl.bind(mainMod .. " + CTRL + L", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + CTRL + SHIFT + L", hl.dsp.window.move({ workspace = "e+1" }))
hl.bind(mainMod .. " + CTRL + H", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + CTRL + SHIFT + H", hl.dsp.window.move({ workspace = "e-1" }))

hl.bind(mainMod .. " + ALT + H", hl.dsp.window.resize({ x = 100, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + ALT + J", hl.dsp.window.resize({ x = 0, y = 100, relative = true }), { repeating = true })
hl.bind(mainMod .. " + ALT + K", hl.dsp.window.resize({ x = 0, y = -100, relative = true }), { repeating = true })
hl.bind(mainMod .. " + ALT + L", hl.dsp.window.resize({ x = -100, y = 0, relative = true }), { repeating = true })

--------------------------
---- WORKSPACE BINDS ----
--------------------------

for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + CTRL + " .. key, hl.dsp.focus({ workspace = i + 10 }))
    hl.bind(mainMod .. " + CTRL + SHIFT + " .. key, hl.dsp.window.move({ workspace = i + 10 }))
end

------------------------
---- SPECIAL WS ----
------------------------

hl.bind(mainMod .. " + W", hl.dsp.workspace.toggle_special("magic"))

hl.bind(
    mainMod .. " + SHIFT + W",
    hl.dsp.window.move({
        workspace = "special:magic",
    })
)

-------------------------
---- MOUSE BINDS ----
-------------------------

hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })

hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

--------------------------
---- MEDIA KEYS ----
--------------------------

hl.bind(
    "XF86AudioRaiseVolume",
    hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"),
    { locked = true, repeating = true }
)

hl.bind(
    "XF86AudioLowerVolume",
    hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
    { locked = true, repeating = true }
)

hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true })

---------------------------
---- LAYER RULES ----
---------------------------

hl.layer_rule({

    match = {
        namespace = "fuzzel",
    },

    blur = true,
    ignore_alpha = 0.5,
    no_anim = true,
})

hl.layer_rule({

    match = {
        namespace = "waybar",
    },

    blur = true,
    ignore_alpha = 1,
})

----------------------------
---- WINDOW RULES ----
----------------------------

--hl.window_rule({
--
--	match = {
--		class = "foot",
--	},
--
--	opacity = 0.8,
--})
--
--hl.window_rule({
--
--	match = {
--		title = "nvim.*",
--	},
--
--	opacity = 1,
--})
hl.window_rule({
    match = {
        class = "espanso",
    },
    float = true,
})
----------------------------
----- WORKSPACE RULES ------
----------------------------

for i = 1, 10 do
    hl.workspace_rule({
        workspace = i,
        monitor = "DP-3",
    })
end

for i = 11, 20 do
    hl.workspace_rule({
        workspace = i,
        monitor = "HDMI-A-1",
    })
end
