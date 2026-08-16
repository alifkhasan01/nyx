-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("XCURSOR_THEME", "Adwaita") -- ganti ke catppuccin cursor kalau mau konsisten

-- Wayland session identification
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")

-- Qt
hl.env("QT_QPA_PLATFORM", "wayland")
hl.env("QT_QPA_PLATFORMTHEME", "gtk3")

-- GTK / Portal
hl.env("GTK_USE_PORTAL", "1")

-- Electron apps (Discord, VSCode, dll)
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "wayland")

-- Firefox
hl.env("MOZ_ENABLE_WAYLAND", "1")