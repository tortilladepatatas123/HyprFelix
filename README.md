# HyprFélix

A desktop for [Hyprland](https://hypr.land) with a [Waybar](https://github.com/Alexays/Waybar) bar and a [Rofi](https://github.com/davatorium/rofi) launcher, all managed as dotfiles.

![HyprFélix desktop](screenshots/desktop.png)

![HyprFélix launcher](screenshots/launcher.png)

## Features

- Background blur, translucency and spring-based animations

- Waybar floating bar with music, clock, CPU, RAM, network...

- Rofi app launcher

- Dual-monitor setup and autostart entries

- Shake to find the cursor via `hypr-dynamic-cursors`

## What's inside

| Folder    | Config                                                                                                 |
|-----------|--------------------------------------------------------------------------------------------------------|
| `hypr/`   | `hyprland.lua` — Lua-based Hyprland config.                                                            |
| `waybar/` | `config.jsonc` + `style.css` — floating bar with music, clock, CPU, RAM, network...                    |
| `rofi/`   | `config.rasi` + `squircle.svg` — app launcher.                                                         |

Each folder keeps its files under `.config/<name>/`, ready to copy into `~/.config`.

## Requirements

**Core**

- Hyprland—a version with Lua config support—and `xdg-desktop-portal-hyprland`

- Waybar and Rofi

**Tools used by the keybinds and autostart**

- `playerctl`, `pavucontrol`, `wpctl` from WirePlumber, `brightnessctl`

- `kitty`, `thunar`, `hyprshot`, `hyprshutdown`, `easyeffects`

- `awww`, `xfce4-settings-daemon`, `qt6ct`

**Fonts**

- SF Pro Text, Noto Sans CJK JP, a Nerd Font such as Symbols Nerd Font or JetBrainsMono Nerd Font Propo, Font Awesome 6 Free, Apple Color Emoji

- SF Pro and Apple Color Emoji are proprietary and **not** included. The configs fall back to the next font in the list if they're missing.

**Optional**

[`hypr-dynamic-cursors`](https://github.com/VirtCode/hypr-dynamic-cursors) plugin, built to `~/.local/share/hyprland/dynamic-cursors.so`

**Cursor theme**

`macOS` and `macOS-hypr` — not included.

## Installation

Install the configs manually. Clone the repo and copy the folders you want into `~/.config`.

```sh
git clone https://github.com/tortilladepatatas123/HyprFelix.git
cd HyprFelix
```

Back up your existing configs first, since the next step overwrites them.

```sh
for d in hypr waybar rofi; do
  [ -e ~/.config/$d ] && mv ~/.config/$d ~/.config/$d.bak
done
```

Then copy the configs.

```sh
mkdir -p ~/.config
for d in hypr waybar rofi; do
  cp -r "$d/.config/$d" ~/.config/
done
```

Restart Hyprland to apply the changes.

## Things you'll want to adjust

- **Monitors** in `hypr/.config/hypr/hyprland.lua` — output names and modes are from my setup. Run `hyprctl monitors` to find yours.

- **Keyboard layout** is set to `es`. Change it in `hyprland.lua` to match your layout.

- **Music module** uses Waybar's built-in `mpris` module, so it works with any MPRIS-compatible player, like Spotify, Firefox, mpv...

- **Language** — the UI strings, like Waybar tooltips and Rofi placeholder, are in English.

## Disclaimer

HyprFélix is an independent project. It is not affiliated with or endorsed by Apple Inc. macOS, SF Pro and Apple Color Emoji are trademarks or property of Apple Inc.

## License

[MIT](LICENSE)
