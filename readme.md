# m1_dots

My dotfiles for a minimal, dark, monochrome Wayland desktop on **CachyOS** (Arch-based). The main setup is **Hyprland** with Waybar, Mako and Rofi, using a black and grey palette and the Departure Mono font.



# IMPORTANT dependencies
    -Hyprland (obv)
    -Hyprlock, hyprpolkitagent, hypridle and hyprshutdown (the hypr ecosystem)
    -Mako (notifications)
    -Brightnessctl, (for managing brightness)
    -Waybar, for the status bar
    -cliphist, a clipboard manager
    -rofi, a menu thingy i use for clipboard apps and powermenu
    -Awww, for the wallpapers -- my walls are inside a folder called walls_mono
    -Departure Mono font, it is included inside a folder called fonts, move the .ttf file to .local/share/fonts and run fc-cache -fv in terminal.
    -Gammastep, blue light filter, this is by default configured to run when u open the laptop. to not make it run, change the file in Scripts/startup*

# Instructions
    -move all your backup stuff into a seperate folder and place these folders into .config/ 
    -Put scripts into a folder with the path .config/Scripts/ or change the path in the hyprland config. 


| Folder | What it configures |
|---|---|
| `hypr/` | Hyprland (`hyprland.lua`), hypridle, hyprlock |
| `waybar/` | Status bar |
| `mako/` | Notifications |
| `foot/` | Terminal (colors, font) |
| `fish/` | Shell config and aliases |
| `fastfetch/` | System info on shell start |
| `nvim/` | Neovim with a custom `mono` colorscheme |
| `kitty/` | Alternative terminal (optional) |
| `sway/`, `niri/`, `umbriel/` | Alternative sessions (optional, not needed for Hyprland) |

## Requirements

You need a **recent Hyprland** that supports the Lua config format (`hyprland.lua`). Older versions only read `hyprland.conf` and will ignore this config.

**Core (official repos):**

```
hyprland hypridle hyprlock waybar mako rofi foot fish starship fastfetch neovim
```

**Audio, brightness and media:**

```
pipewire wireplumber brightnessctl playerctl pwvucontrol
```

`wpctl` (used for volume keys and the Waybar audio module) comes with `wireplumber`. If `pwvucontrol` isn't available, switch the Waybar `on-click` to `pavucontrol`.

**Clipboard history (Super+V binding):**

```
cliphist wl-clipboard
```

**Network and Waybar modules:** `networkmanager` (for the network module and `nmcli`).

**Night light:** `gammastep` (started from the startup script, see below).

**Fish extras used by aliases:** `pacman-contrib` (provides `checkupdates` for the `update` alias), `cowsay` and `curl` (for the `joke` alias).

**Recommended:** `xdg-desktop-portal-hyprland` for screen sharing and file pickers.

**Font:** [Departure Mono](https://departuremono.com/) must be installed system-wide, or the bar, notifications and lock screen will fall back to a default font.

**Optional:** `kitty` (alternative terminal), `sway`, `niri`.

On CachyOS the official-repo packages install with `sudo pacman -S <packages>`. Anything not found there is usually in the AUR (`paru -S <package>`).

## Installation

1. **Back up your current config** before anything gets overwritten, e.g. copy `~/.config` to `~/config-backup`.
2. **Clone the repo:**
   ```bash
   git clone https://github.com/abdu11ahfa1zan/m1_dots.git ~/m1_dots
   ```
3. **Copy the folders you want** into `~/.config`, for example:
   ```bash
   cp -r ~/m1_dots/{hypr,waybar,mako,foot,fish,fastfetch,nvim} ~/.config/
   ```
   Add `kitty`, `sway`, `niri` or `umbriel` to that list if you want those too. The repo has no rofi config, so rofi uses its defaults.

## Before first run

These are set up for the original machine, so check them first:

- **Hardcoded paths:** `hypr/hyprlock.conf` (lock screen wallpaper) and `fish/config.fish` contain absolute paths to the author's home directory. Change them to yours, or lock and fish will complain.
- **File manager:** the `fileManager` variable in `hyprland.lua` is set to `luciole`. Change it to whatever you use (Thunar, Nautilus, Dolphin).
- **Fish:** starship and fastfetch run on every shell start, so install both first. Lines about `pipx`, `nvm` and `spicetify` can be deleted if you don't use them.

## Running

- **Hyprland:** log out, pick **Hyprland** in your display manager, and log in. From a TTY you can run `start-hyprland` (or `Hyprland` on older versions).
- **Reload after edits:** Hyprland reloads its config when you save it. Restart Waybar and Mako after editing theirs (`pkill waybar && waybar &`, `makoctl reload`).
- **Keybinds and programs** live in `hypr/hyprland.lua`. The terminal is `foot` and the launcher is `rofi -show drun`.
- **Other sessions:** choose Sway or Niri from the display manager if you copied those folders.

## Troubleshooting

- **Hyprland shows a config error:** your Hyprland version is probably too old for `hyprland.lua`. Update with `sudo pacman -Syu`.
- **No bar or notifications:** the startup script isn't launching Waybar and Mako (see above).
- **Wrong font:** confirm with `fc-list | grep -i departure`.
