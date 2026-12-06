# Hyprland(larp larp larp larp) Rice :P

My personal Hyprland dotfiles. Wayland, Sou-vibed colors, minimal daemons.

## Install

Requires an Arch-based distro(ofc yes)

```bash
git clone <this-repo> ~/dotfiles
cd ~/dotfiles
./install.sh              # packages + configs
./install.sh --no-packages  # configs only
./install.sh --link       # symlink instead of copy (same machine, live edits)
```

Existing configs are backed up to `~/.config-backup-<timestamp>` first.

## What's inside

| Path | What |
|---|---|
| `configs/hypr/` | Hyprland (`hyprland.lua`), hypridle, hyprlock, hyprpaper + helper scripts (OSD, screenshots, caffeine, bluetooth status, power-profile watcher) |
| `configs/waybar/` | status bar (Tokyo Night, calendar, battery, bluetooth, media keys...) |
| `configs/wofi/` | launcher |
| `configs/gtklock/` | lock screen (custom layout + Tokyo Night CSS) |
| `configs/fastfetch/` | fetch with a circular profile pic |
| `configs/fcitx5/` | input method (Lotus Vietnamese, decluttered hotkeys) |
| `configs/bluetui/` | bluetooth TUI keybinds |
| `configs/swaylock/`, `configs/kitty/` | alternatives / terminal |
| `assets/` | wallpaper + profile picture |
| `packages.txt` | everything needed from the official repos |
| `install.sh` | the installer |

## Notes

- Not included: AUR stuff (e.g. the Thorium browser) – install those yourself.
- Fonts: `ttf-jetbrains-mono-nerd` (waybar/fastfetch/bluetui icons depend on it).
- Configs reference `/home/khang`; `install.sh` rewrites paths for other users.

### Running it on an old MacBook Air (6,1)

1. You need Arch/EndeavourOS installed first (Hyprland is Wayland/Linux only – no macOS).
2. Wi-Fi on those Macs is Broadcom → `broadcom-wl-dkms` from the AUR.
3. Haswell Intel graphics can run Hyprland but will be slow – expect low FPS; disable blur/animations if it crawls.
