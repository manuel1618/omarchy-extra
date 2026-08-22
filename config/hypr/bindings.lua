-- Custom Hyprland keybindings for omarchy-extra.
-- View all current bindings: omarchy menu keybindings --print
--
-- Most of what used to live here (File manager, Browser, Music, Docker,
-- Signal, Obsidian, ChatGPT, Grok, Calendar, YouTube, WhatsApp, Google
-- Messages, Google Photos, X, X Post, Passwords, Terminal) is now shipped
-- as an Omarchy default binding with the same key and description, so it's
-- not repeated here. Only what's still missing lives below.

-- Work webapps
o.bind("SUPER + ALT + T", "Teams", 'omarchy-launch-webapp "https://teams.microsoft.com/v2/"')
o.bind("SUPER + ALT + O", "Outlook", 'omarchy-launch-webapp "https://outlook.office.com/"')
o.bind("SUPER + ALT + B", "Basecamp", 'omarchy-launch-webapp "https://launchpad.37signals.com"')

-- Tools
o.bind("SUPER + SHIFT + R", "RemoteDesktop", "remmina")

-- ExcaliDraw takes SUPER+SHIFT+ALT+E, which Omarchy now defaults to "New email".
hl.unbind("SUPER + SHIFT + ALT + E")
o.bind("SUPER + SHIFT + ALT + E", "ExcaliDraw", 'omarchy-launch-webapp "https://excalidraw.com/"')
