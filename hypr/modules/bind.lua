---------------------
---- KEYBINDINGS ----
---------------------

local terminal    = "foot"
local fileManager = "thunar"


-- Ukuran window floating saat toggle dari tiled -> floating (px)
local floatWidth  = 1300
local floatHeight = 1000

local mainMod = "SUPER" -- Sets "Windows" key as main modifier

-- Example binds, see https://wiki.hypr.land/Configuring/Basics/Binds/ for more
hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd(terminal))
local closeWindowBind = hl.bind(mainMod .. " + Q", hl.dsp.window.close())

-- closeWindowBind:set_enabled(false)
-- hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))

-- Toggle float; when switching to floating, resize to ~55% and center so it stays tidy
hl.bind(mainMod .. " + V", function()
    local w = hl.get_active_window()
    if not w then return end
    local wasFloating = w.floating  -- snapshot dulu sebelum toggle
    hl.dispatch(hl.dsp.window.float({ action = "toggle" }))
    if not wasFloating then
        hl.dispatch(hl.dsp.window.resize({ x = floatWidth, y = floatHeight }))
        hl.dispatch(hl.dsp.window.center())
    end
end)


hl.bind(mainMod .. " + G", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))    -- dwindle only
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("google-chrome-stable"))
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd("brave"))

-- keybind global quickshell
hl.bind(mainMod .. " + A", hl.dsp.global("quickshell:menu"))                -- menu / launcher
hl.bind(mainMod .. " + D", hl.dsp.global("quickshell:dashboard"))           -- dashboard 
hl.bind(mainMod .. " + C", hl.dsp.global("quickshell:calendar"))            -- calender 
hl.bind("ALT + W", hl.dsp.global("quickshell:wallpaper-toggle"))            -- wallpaper picker
hl.bind("ALT + SHIFT + W", hl.dsp.global("quickshell:wallpaper-random"))            -- wallpaper random 
hl.bind(mainMod .. " + L", hl.dsp.global("quickshell:lock"))                -- lock screen 
hl.bind(mainMod .. " + P", hl.dsp.global("quickshell:powermenu"))           -- power menu 
hl.bind("Print",           hl.dsp.global("quickshell:screenshot-full"))     -- screenshot full 
hl.bind("SHIFT + Print",   hl.dsp.global("quickshell:screenshot-select"))   -- screenshot select
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.global("quickshell:welcome"))     -- wellcome 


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

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Special workspace for music
hl.bind(mainMod .. " + M",         hl.dsp.workspace.toggle_special("music"))
hl.bind(mainMod .. " + SHIFT + M", hl.dsp.window.move({ workspace = "special:music" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + Z", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + X", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 10%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 10%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.global("quickshell:brightness:up"))
hl.bind("XF86MonBrightnessDown" , hl.dsp.global("quickshell:brightness:down"))

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

-- quickshell overview add 
hl.bind("SUPER + TAB", hl.dsp.exec_cmd("qs ipc -c overview call overview toggle"))
