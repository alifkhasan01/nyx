-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function ()
	-- Auth & secrets (paling awal)
	hl.exec_cmd("gnome-keyring-daemon --start --components=secrets,ssh,pkcs11")
	hl.exec_cmd("hyprpolkitagent")

	-- Propagate env
	hl.exec_cmd("dbus-update-activation-environment --all")

	-- Portal & core daemons
	hl.exec_cmd("/usr/lib/xdg-desktop-portal-hyprland")
	hl.exec_cmd("awww-daemon")

	-- Shell & applet
	hl.exec_cmd("nm-applet")
	hl.exec_cmd("quickshell")

	-- Clipboard history
	hl.exec_cmd("wl-paste --type text --watch cliphist store")

	-- Custom scripts
	hl.exec_cmd("/home/youtta/.config/quickshell/dashboard/cava_feed.sh")
end)
