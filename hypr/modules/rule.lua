--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- and https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

-- Ref https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/
-- "Smart gaps" / "No gaps when only"
-- uncomment all if you wish to use that.
-- hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
-- hl.workspace_rule({ workspace = "f[1]",   gaps_out = 0, gaps_in = 0 })
-- hl.window_rule({
--     name  = "no-gaps-wtv1",
--     match = { float = false, workspace = "w[tv1]" },
--     border_size = 0,
--     rounding    = 0,
-- })
-- hl.window_rule({
--     name  = "no-gaps-f1",
--     match = { float = false, workspace = "f[1]" },
--     border_size = 0,
--     rounding    = 0,
-- })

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

-- Apps that are best kept floating by default
local floatClasses = {
    "pavucontrol",             -- volume mixer
    "blueman-manager",         -- bluetooth manager
    "nm-connection-editor",    -- network connection editor
    "gnome-system-monitor",    -- system monitor
    "gparted",                 -- partition editor
    "qalculate-gtk",           -- calculator
    "org.gnome.Calculator",    -- GNOME calculator
}

for _, class in ipairs(floatClasses) do
    hl.window_rule({
        name   = "float-" .. class,
        match  = { class = class },
        float  = true,
        center = true,
    })
end

-- Waydroid apps float at their natural size
-- hl.window_rule({
    -- name   = "waydroid-float",
    -- match  = { class = "waydroid\\..*" },
    -- float  = true,
    -- center = true,
    -- size   = "1200 100",
-- })

-- Music apps open directly in the special music workspace
local musicClasses = {
    "spotify",
    "Spotify",
    "vlc",
    "mpv",
    "audacious",
    "rhythmbox",
}

for _, class in ipairs(musicClasses) do
    hl.window_rule({
        name      = "music-" .. class,
        match     = { class = class },
        workspace = "special:music",
    })
end
