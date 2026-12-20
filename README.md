<div align="center">

# Udiksa

**A calm, retro-hardware desktop for Arch Linux: Hyprland, a hand-made Quickshell shell that lives in a notch,
and themes that recolour everything, from the boot menu to the mouse pointer and the windows already open.**

[![Arch Linux](https://img.shields.io/badge/Arch%20Linux-1793D1?style=for-the-badge&logo=archlinux&logoColor=white)](https://archlinux.org)
[![Hyprland](https://img.shields.io/badge/Hyprland-0.56-58E1FF?style=for-the-badge&logo=hyprland&logoColor=white)](https://hypr.land)
[![Quickshell](https://img.shields.io/badge/Quickshell-QML-a9b665?style=for-the-badge)](https://quickshell.org)
[![License: MIT](https://img.shields.io/badge/License-MIT-d8a657?style=for-the-badge)](LICENSE)

<img src="docs/screenshots/desktop.webp" alt="Udiksa desktop: btop, fastfetch and cava, Gruvbox Material theme" width="100%">

[Video](#video) · [Highlights](#highlights) · [Themes](#themes) · [Notch](#the-notch) · [Settings](#settings) · [Install](#install) · [Keys](#keys) · [Limitations](#limitations) · [Credits](#credits)

</div>

---

## Video

https://github.com/user-attachments/assets/18d40805-beff-4757-9cb0-9980e1efb9d0

The notch on hover, tiling, the launcher, live theme switching (open apps recolour in place) and Settings.

## Details

| | |
|---|---|
| **OS** | Arch Linux and Arch-based distributions |
| **Window manager** | [Hyprland](https://hypr.land) 0.56 (Lua config) |
| **Shell, bar, launcher, notifications** | one [Quickshell](https://quickshell.org) shell: the notch |
| **Lock and login screen** | Quickshell, the same design for both (greetd + cage at boot); the lock screen has a spinning-record media player |
| **Terminal** | kitty, bash, starship, ble.sh |
| **Font** | Iosevka Nerd Font, one font for everything; pick any installed font (Space Grotesk, Inter, Geist, ...) in Settings > Themes |
| **Mouse pointer** | Bibata, recoloured with the theme; grows when you shake it |
| **GTK / Qt** | adw-gtk3 / Kvantum, recoloured with the theme |
| **Themes** | a folder of wallpapers + one colour file each, tinted by every wallpaper (matugen); add your own |
| **Wallpapers** | awww, animated transitions |
| **Boot** | themed GRUB menu, Plymouth splash, hibernation |

## Highlights

- **The notch.** One slim island at the top of the screen holds everything: workspaces, now playing, clock, status
  icons. Hover or click any part and it grows into a panel: launcher, system, sound, Wi-Fi, Bluetooth, calendar and
  weather, media, battery, notifications. Volume, brightness and other changes show inside it, and so do
  notifications. No pop-up windows anywhere.
- **Live themes.** <kbd>Super</kbd>+<kbd>T</kbd> opens the theme switcher. Everything follows at once, windows that
  are already open included: the shell, window borders, the terminal and its prompt, btop, fastfetch, cava, cmatrix,
  the clock, ncspot, GTK and Qt apps, the screenshot editor, the Zed code editor, the mouse pointer, the login screen and the GRUB menu.
- **A real Settings app** (<kbd>Super</kbd>+<kbd>I</kbd>), in the same style: tiling layout, gaps, corners and
  animations; displays (resolution, scale, rotation, several monitors); sound per app; mouse, keyboard and touchpad;
  Wi-Fi, Bluetooth, Tailscale; battery, sleep and hibernation; default and startup apps; shortcuts. Every change
  applies live.
- **One command.** `udiksa` is the front door to all of it: themes and wallpapers, screenshots and recording, the
  notch panels, update and install, a health check (`udiksa doctor`). Plain `udiksa` shows the status of your install;
  `udiksa help` lists every command and `udiksa <command> -h` explains its arguments. Bash completion included.
- **Retro-hardware controls.** LED bars instead of sliders, keys that press in, hairline switches, Iosevka
  in the terminal and code. Rounded screen corners match the windows.
- **One font, like a theme.** Settings > Themes > Font changes the system font everywhere at once, live: the shell, GTK
  and Qt apps, the browser's default fonts, viewers and the login screen. Iosevka Nerd Font is the default; every font
  installed on the machine is found by itself (about 90 come with the rice: Inter, Geist, Outfit, Sora, Jost, Commit
  Mono, Nerd Fonts, ...). Terminals and Zed use the font too when it is monospace, otherwise its companion
  (Space Grotesk gets Space Mono, Geist gets Geist Mono). (`udiksa font`)
- **Comfort lighting.** Settings > Display has an eye comfort shield: warm the screen's colours all day, between two
  times, or from sunset to sunrise, with a warmth slider. (`udiksa comfort`, hyprsunset)
- **Separate sound per app and per tab.** With a Bluetooth speaker connected, the media panel lists everything that
  is playing, a browser tab on its own row, and each row has a key that sends it to the laptop speaker or to
  Bluetooth, so a song can stay on the speaker while a video plays on the laptop. The choice is remembered per page,
  also after a tab has been paused for a long time. The sound panel shows one slider per output while sound is
  split, and Settings > Sound can make the volume keys move all of them. (`udiksa route`, `udiksa volume`)
- **Tools built in.** Screen recording (GPU-encoded, with or without sound), a colour picker, screenshots (area,
  window, screen, or drawn on; a click on the notch's "saved" card opens the picture, and laptops without Print Screen
  get the same modes on the snip key), keep awake, game mode, a terminal clock (`udiksa clock`), a usage panel (CPU per core,
  memory, network, disks, busiest programs), app scratchpads (system monitor, music, chat), clipboard history, emoji,
  a calculator, low-battery warnings.
- **Yours stays yours.** Everything you change in Settings lives in a personal layer (`~/.config/hypr/local/`),
  apart from the design, so updating the rice never overwrites your choices.
- **Fits the machine.** Screens, GPU, battery, Bluetooth and boot loader are detected, and the shell only shows what
  works on your hardware. ASUS laptops and hybrid NVIDIA laptops get extra controls (performance modes, fan curves,
  GPU modes, keyboard light, charge limit), offered only where they fit.

## Themes

<img src="docs/screenshots/themes.webp" alt="Gruvbox Material to Everforest Light: btop, cmatrix and fastfetch recolour while open" width="100%">

Pick a theme and a wallpaper in the switcher (<kbd>Super</kbd>+<kbd>T</kbd>, arrow keys and Enter, or the mouse).
Every wallpaper tints its theme's colours a little, so no two feel the same, and open apps change colour in place:
nothing needs restarting.

<img src="docs/screenshots/switcher.webp" alt="The theme switcher (Super+T), Tokyo Night" width="100%">

### The boot menu follows the theme

<img src="docs/screenshots/grub-themes.webp" alt="The GRUB boot menu in Tokyo Night, Gruvbox Dark and Catppuccin Latte" width="100%">

<sub>Tokyo Night · Gruvbox Dark · Catppuccin Latte (the real GRUB menu, booted in a virtual machine).</sub>

With GRUB, the boot menu is redrawn on every theme change, so it always matches the desktop:

- **Background:** the theme's own dark (or light) colour with the wallpaper faint behind it (16 %) and fine scan lines, like a glowing terminal.
- **Text:** monospace Iosevka in the theme's text colour, the title line and the countdown in its quieter colours.
- **Selection:** a soft band in the theme's accent colour with a `>` in front of the chosen entry.
- **Corners:** rounded like the desktop's.

It is made by `udiksa theme` (`udiksa theme corners` redoes just this and the lock screen) and installed in `/boot/grub/themes/rice/`; other boot loaders keep their own look.

### Add or remove a theme

A theme is just a folder in `~/Pictures/Wallpapers/`.

- **Add one:** make a folder, put pictures in it (`.jpg`, `.png`, `.webp`). It shows up in the switcher; the first
  time you pick it, its colours are made from its pictures and saved as `colors.toml` in that folder.
- **From GitHub:** `udiksa theme import <link>` fetches a theme repository that has a `colors.toml` and pictures.
- **More wallpapers:** drop more pictures into a theme's folder. Vantablack and Graphite also carry a recoloured copy of Tokyo Night's dark waves (`docs/silk-wallpapers.py`).
- **Change its colours:** edit `colors.toml` in the folder (every line says what it colours; `accent` is the main
  one), then run `udiksa theme reapply`. `udiksa theme colors <picture>` shows the colours a picture would give.
  Delete `colors.toml` to have them made from the pictures again.
- **Remove one:** delete its folder.

`~/Pictures/Wallpapers/README.txt` explains every colour in detail, with a worked example.

<details>
<summary><b>Themes that come with it</b></summary>

<br>

<img src="docs/screenshots/themes-grid.webp" alt="Eight of the themes side by side" width="100%">

Catppuccin Latte · Catppuccin Mocha · Dracula · Everforest Dark · Everforest Light · Graphite · Gruvbox Dark ·
Gruvbox Light · Gruvbox Material · Kanagawa · Kanagawa Dragon · Monokai Pro · Nord · One Dark · Rosé Pine ·
Rosé Pine Dawn · Solarized Dark · Terafox · Tokyo Night · Vantablack · White · Zenburn

</details>

## The notch

| Launcher (<kbd>Super</kbd>+<kbd>R</kbd>) · Graphite | System · Catppuccin Mocha |
|:---:|:---:|
| <img src="docs/screenshots/notch-launcher.webp" alt="Launcher: apps, clipboard, emoji, calculator, scripts"> | <img src="docs/screenshots/notch-system.webp" alt="System panel: performance mode, GPU, screen, fans"> |
| Apps, math, commands; type <kbd>></kbd> for clipboard, emoji, windows, tools and scripts | Performance mode, GPU, refresh rate, keyboard light, fans |

| Calendar and weather · Everforest Light | Sound · Rosé Pine |
|:---:|:---:|
| <img src="docs/screenshots/notch-clock.webp" alt="Date panel: calendar, today with weather, and tiles for timer, alarm, reminder and event"> | <img src="docs/screenshots/notch-volume.webp" alt="Sound panel: output, microphone, devices"> |

| Media · Gruvbox Dark | Battery · Nord |
|:---:|:---:|
| <img src="docs/screenshots/notch-media.webp" alt="Media controls for any player"> | <img src="docs/screenshots/notch-battery.webp" alt="Battery: charge, time left, charge limit"> |

## Settings

A full settings app in the same style as the rest: every change applies live.

| Windows and tiling · Gruvbox Material | Display · Terafox |
|:---:|:---:|
| <img src="docs/screenshots/settings-look.webp" alt="Settings: tiling layout, gaps, borders, shadows"> | <img src="docs/screenshots/settings-display.webp" alt="Settings: resolution, scale, rotation, monitors"> |

| Battery and sleep · Tokyo Night | Themes and colours · Everforest Dark |
|:---:|:---:|
| <img src="docs/screenshots/settings-power.webp" alt="Settings: idle timers, lid, hibernation"> | <img src="docs/screenshots/settings-themes.webp" alt="Settings: edit a theme's colours"> |

<details>
<summary><b>More pages</b></summary>

<br>

| Mouse and keyboard · Catppuccin Latte | Apps · One Dark |
|:---:|:---:|
| <img src="docs/screenshots/settings-keyboard.webp" alt="Settings: layout, repeat, keyboard light, touchpad"> | <img src="docs/screenshots/settings-apps.webp" alt="Settings: default and startup apps"> |

| Performance (ASUS) · Monokai Pro | GPU (hybrid NVIDIA) · Solarized Dark |
|:---:|:---:|
| <img src="docs/screenshots/settings-perf.webp" alt="Settings: performance modes, power limits, fan curve"> | <img src="docs/screenshots/settings-gpu.webp" alt="Settings: GPU mode, temperature target, GPU fan"> |

</details>

## Music

ncspot (Spotify in the terminal) with a cava visualiser, floating on the scratchpad, themed like everything else (here: Dracula).

<img src="docs/screenshots/music.webp" alt="ncspot and cava on the scratchpad" width="100%">

## Install

> [!WARNING]
> Udiksa changes your desktop, login screen and boot splash. Try it in a VM first, or on a fresh install.

Udiksa works on **Arch Linux and Arch-based distributions** (it installs with pacman and the AUR).

**On an installed system** (archinstall, an Arch-based distribution, or your own setup), logged in as your user and
online:

```sh
sudo pacman -S --needed git
git clone https://github.com/arcje-acrh/Udiksa ~/Udiksa
cd ~/Udiksa && ./install.sh apps rice
```

- **apps**: the core apps, then asks about each optional one (Zen Browser, OnlyOffice, ncspot, Tailscale, Zed, WhatsApp, Netflix, Galaxy Buds, Nautilus).
- **rice**: links the configs, installs the login screen, boot splash and GRUB theme (if you use GRUB),
  sets up the keyring (GNOME Keyring: apps keep saved passwords there, encrypted with your login password, which
  opens it when you log in with it; after a face login the first app that needs it asks for that password once)
  and hibernation (uses your swap, or makes a swap file).
- **Hardware**: on an ASUS laptop or a hybrid NVIDIA laptop, it offers the matching support (see `hardware/`).
  Something on your machine not supported? [docs/HARDWARE.md](docs/HARDWARE.md) shows how to add it.
- **Reboot.** The first login sets the theme, desktop settings and default apps.
- **Then use `udiksa`.** The installer links the `udiksa` command into `~/.local/bin`; from then on `udiksa install rice`
  re-applies the rice, `udiksa update dots` pulls the repo and relinks, `udiksa update` updates the system, and
  `udiksa doctor` checks that everything is in place (see [The `udiksa` command](#the-udiksa-command)).

**On a blank machine**: boot the Arch USB, clone the repo there, and run `./install.sh arch` first. It installs Arch on
the disk you pick (btrfs with snapshots, a swap file for hibernation, GRUB), never on a disk with Windows on it.
`--dry-run` shows every step first. Then reboot and run `./install.sh apps rice`.

Before the first login `udiksa` does not exist yet, which is why the very first run is `./install.sh`; it is the same
installer (`udiksa install` just calls it).

Afterwards: Wi-Fi passwords, signing in to your apps, and `sudo tailscale up` if you chose Tailscale.

## Keys

| Keys | Action |
|---|---|
| <kbd>Super</kbd>+<kbd>Enter</kbd> | Terminal (kitty) |
| <kbd>Super</kbd>+<kbd>R</kbd> | Launcher: apps, maths, commands; type <kbd>></kbd> for the menu (clipboard, emoji, windows, scripts, tools, **Keybinds**) |
| <kbd>Super</kbd>+<kbd>Z</kbd> | Zen, the web browser (optional app) |
| <kbd>Super</kbd>+<kbd>I</kbd> | Settings |
| <kbd>Super</kbd>+<kbd>T</kbd> / <kbd>Super</kbd>+<kbd>Shift</kbd>+<kbd>T</kbd> | Theme switcher / next wallpaper |
| <kbd>Super</kbd>+<kbd>E</kbd> | Files (Kaze) |
| <kbd>Super</kbd>+<kbd>Q</kbd> | Close window |
| <kbd>Super</kbd>+<kbd>V</kbd> / <kbd>Super</kbd>+<kbd>F</kbd> | Float / fullscreen |
| <kbd>Super</kbd>+<kbd>Arrows</kbd> | Move focus |
| <kbd>Super</kbd>+<kbd>Shift</kbd>+<kbd>Arrows</kbd> | Move window |
| <kbd>Super</kbd>+<kbd>H</kbd> <kbd>J</kbd> <kbd>K</kbd> <kbd>L</kbd> | Resize window |
| <kbd>Super</kbd>+<kbd>1</kbd>…<kbd>0</kbd> / <kbd>Super</kbd>+<kbd>Shift</kbd>+<kbd>1</kbd>…<kbd>0</kbd> | Go to / move to workspace |
| <kbd>Super</kbd>+<kbd>S</kbd> / <kbd>Super</kbd>+<kbd>Shift</kbd>+<kbd>S</kbd> | Show scratchpad / send window there |
| <kbd>Super</kbd>+<kbd>P</kbd> | Screens: extend, mirror, only one |
| <kbd>Print</kbd> / <kbd>Shift</kbd>+<kbd>Print</kbd> / <kbd>Ctrl</kbd>+<kbd>Print</kbd> | Screenshot: area / window / screen |
| <kbd>Alt</kbd>+<kbd>Print</kbd> | Screenshot to draw on (arrows, text, blur) |
| Laptop snip key (<kbd>F6</kbd> on ASUS, sends <kbd>Super</kbd>+<kbd>Shift</kbd>+<kbd>S</kbd>) | Screenshot: area. With <kbd>Shift</kbd> held (left one) a window, <kbd>Ctrl</kbd> the whole screen, <kbd>Alt</kbd> draw on it (<kbd>Ctrl</kbd>+<kbd>Alt</kbd> also takes a window; typed by hand: <kbd>Super</kbd>+<kbd>Shift</kbd>+<kbd>Ctrl</kbd>/<kbd>Alt</kbd>+<kbd>S</kbd>) |
| <kbd>Super</kbd>+<kbd>Alt</kbd>+<kbd>R</kbd> (+<kbd>Shift</kbd> area, +<kbd>Ctrl</kbd> with sound) | Record the screen; again = stop |
| <kbd>Super</kbd>+<kbd>Shift</kbd>+<kbd>C</kbd> | Colour picker |
| <kbd>Super</kbd>+<kbd>Shift</kbd>+<kbd>P</kbd> / <kbd>Super</kbd>+<kbd>Alt</kbd>+<kbd>\\</kbd> / <kbd>Super</kbd>+<kbd>C</kbd> | Pin window / picture-in-picture / centre |
| <kbd>Super</kbd>+<kbd>G</kbd> / <kbd>Super</kbd>+<kbd>Alt</kbd>+<kbd>Arrows</kbd> | Window group (tabs): make or break / move the window into the group on that side |
| <kbd>Super</kbd>+<kbd>Tab</kbd> / <kbd>Super</kbd>+<kbd>Alt</kbd>+<kbd>G</kbd> | Next tab of a group / take the window out of it |
| <kbd>Super</kbd>+<kbd>PgUp</kbd> / <kbd>PgDn</kbd> | Previous / next workspace |
| <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>Esc</kbd> / <kbd>Super</kbd>+<kbd>M</kbd> / <kbd>Super</kbd>+<kbd>D</kbd> | System monitor / music / chat scratchpad |

Every binding is listed, and your own can be added, in Settings > Shortcuts.

## Tested on

An ASUS ROG Zephyrus G16 (2025): Intel Core Ultra 9 285H with Arc graphics plus a hybrid NVIDIA GPU, a
2560×1600 240 Hz screen at 125 % scale, Arch Linux with kernel 7.2, Hyprland 0.56.2 and Quickshell from git.

## Limitations

Each one comes with what to do about it, or how to make it fit your system.

- **Arch and Arch-based only, for now.** The installer uses pacman and the AUR. The configs themselves are not tied
  to Arch: on another distribution, install the packages from `setup/packages/*.txt` with your package manager, then run
  `./setup/rice.sh home` to link the configs.
- **Needs Hyprland 0.56 or newer.** The config is written in Hyprland's Lua format, which older versions cannot read.
  Keep Hyprland up to date (launcher > Scripts > Update system).
- **Quickshell from git.** The shell uses features newer than the last Quickshell release, so the installer takes
  `quickshell-git` from the AUR.
- **Hibernation is set up fully automatically only with GRUB.** With another boot loader (systemd-boot, rEFInd, ...)
  the installer prints the `resume=` settings for you to add to its boot entry. It needs swap about the size of your
  RAM; the installer offers your existing swap or makes a swap file.
- **Snapshots need btrfs.** On other file systems that step is skipped; everything else works. On btrfs you also get **Btrfs Assistant** (in the launcher), a window to browse, compare and restore the snapshots, in the rice's colours.
- **Holidays in the calendar are India's.** To use your country's, put its Google holiday calendar address in
  `icsUrl` in `dots/.config/quickshell/Agenda.qml` (for example `en.usa%23holiday` instead of
  `en.indian%23holiday`).
- **Weather starts empty.** No city is set; pick yours in Settings > Date & language (any place in the world),
  or switch on "Find my place automatically" there: it looks up your city from your internet address when a network
  connects, with no location service running. The timezone follows too.
- **Shake to find is a Hyprland plugin**, built for your Hyprland version at the first login. After a Hyprland update,
  Update system rebuilds it; if a build ever fails, the pointer simply stops growing and you get a notification.
  You can switch it off in Settings > Mouse & keyboard.
- **Updates keep the rice's settings.** pacman never overwrites a config file that was changed (the rice changes a few:
  the login screen, boot splash, GRUB and initramfs settings). When a package brings a new default for one, it is
  saved next to it as `<file>.pacnew` and nothing else happens. Update system lists any it finds at the end; compare
  with `diff <file> <file>.pacnew`, take what you want, then delete the `.pacnew`. Leaving it does no harm.
- **The pointer changes in apps opened afterwards.** Apps that were already open keep the old pointer until you
  restart them.
- **Extra hardware controls exist for ASUS and hybrid NVIDIA laptops only.** Other laptops get the standard
  performance modes (power-profiles-daemon); fan curves, power limits and keyboard-light colours need a vendor tool.
  [docs/HARDWARE.md](docs/HARDWARE.md) shows how to add support for your device.
- **Opinionated by design.** The key binds, the font and the look are the rice's own. Change binds and add your own in
  Settings > Shortcuts, and everything else in Settings; your changes stay in your personal layer.
- **English only.** Settings and the shell are written in English.

## How it's built

```
Udiksa/
├── install.sh          ./install.sh [arch] [apps] [rice]
├── dots/               your home, 1:1 -- linked into ~ with GNU Stow
│   ├── .config/        hypr, quickshell, kitty, fastfetch, starship.toml, ...
│   ├── .local/bin/     udiksa (the one command); its parts are in .local/lib/udiksa/
│   ├── .local/share/   app entries, maintenance scripts, the pointer drawings
│   ├── .bashrc …       shell files under their real names
│   └── Pictures/Wallpapers/<Theme>/
├── system/             files for / (login screen, boot splash, power helper) + hibernation / snapshot setup
├── setup/              arch.sh (blank disk), apps.sh, rice.sh, packages/*.txt
├── optional/<app>/     Zen, OnlyOffice, ncspot, Tailscale, Zed, WhatsApp, Netflix, Galaxy Buds, Nautilus: asked at install, each with its own dots/
├── hardware/<vendor>/  ASUS, hybrid NVIDIA: detected, then offered; dots/ + system/ + packages
└── docs/               screenshots, adding hardware support
```

A file's place in `dots/` is its place in your home: `dots/.config/hypr/hyprland.lua` is `~/.config/hypr/hyprland.lua`.

**The rule: design ships, personal choices stay.** The repo holds the look, the shell, the themes, the key binds and
the scripts. Your screens, timers, layout choices and your own shortcuts live in `~/.config/hypr/local/`, which git
ignores and Hyprland loads last. Configs are symlinks into `~/Udiksa`, so `git pull` updates your desktop, and editing
a config at its usual path edits the repo.

## The `udiksa` command

One command for the whole rice (`udiksa help` lists everything, `udiksa <command> -h` shows one command's usage, Tab completes):

| | |
|---|---|
| `udiksa theme next \| set <name> \| random [dark\|light] \| names \| apply <picture> \| import <link>` | themes and wallpapers (also `udiksa wallpaper next \| prev \| random`) |
| `udiksa shot area \| window \| screen \| edit` · `udiksa record screen \| region \| sound \| stop` · `udiksa pick` | screenshots, screen recording, colour picker |
| `udiksa toggle <panel>` · `udiksa clipboard` · `udiksa emoji` · `udiksa lock` · `udiksa dnd` · `udiksa osd` | the notch, launcher and notifications from a terminal or a script (`udiksa ipc show` lists every shell command) |
| `udiksa scratch sysmon \| music \| chat` | app scratchpads |
| `udiksa display` · `udiksa touchpad` · `udiksa panel-hz` · `udiksa gpu` · `udiksa idle` · `udiksa defaults` · `udiksa flash` | screens, touchpad, GPU, idle timers, default apps, USB flasher |
| `udiksa font <name> \| list \| reset` · `udiksa comfort on \| off \| temp <K>` | the system font, the eye comfort shield |
| `udiksa route [<app> speaker \| bt]` · `udiksa volume up \| down \| mute \| both [on \| off]` | where each app or tab plays (laptop speaker or Bluetooth), the volume keys |
| `udiksa settings ...` · `udiksa shell` · `udiksa cursor` · `udiksa xdpi` | back ends of the Settings app and the shell |
| `udiksa kbd` · `udiksa slash` | ASUS keyboard and lid lights (only where installed) |
| `udiksa install` · `udiksa update [dots]` · `udiksa doctor` | install parts, update the system (or pull and relink the dotfiles), check the setup |

The commands are small scripts in `~/.local/lib/udiksa/`; `~/.local/bin/udiksa` finds them. Maintenance scripts (mirrors, orphans, cache, snapshots) are in the launcher.

## Credits

Udiksa stands on a lot of other people's work. Thank you all.

**Built on**
- [Arch Linux](https://archlinux.org), [Hyprland](https://hypr.land), [Quickshell](https://quickshell.org)
  (the whole shell: notch, panels, Settings, lock screen), [greetd](https://git.sr.ht/~kennylevinsen/greetd) +
  [cage](https://www.hjdskes.nl/projects/cage/) (login screen), [Plymouth](https://www.freedesktop.org/wiki/Software/Plymouth/) (boot splash)

**Parts taken or adapted from other projects**
- Login / lock screen layout: the "sword" theme of [qylock](https://github.com/Darkkal44/qylock) by Darkkal44 (GPL-3.0)
- Mouse pointer: [Bibata](https://github.com/ful1e5/Bibata_Cursor) by Abdulkaiz Khatri (GPL-3.0); its Original and
  Modern drawings are in `dots/.local/share/rice/cursors`, recoloured with each theme
- fastfetch layout: [JaKooLit's Hyprland-Dots](https://github.com/JaKooLit/Hyprland-Dots)
- Ideas for the tools (screen recording, colour picker, status messages, keep awake / game mode, usage panel,
  scratchpads, weather): the [Caelestia](https://github.com/caelestia-dots/shell) shell

**Tools and plugins the rice uses**
- Theming: [matugen](https://github.com/InioX/matugen) (colours from wallpapers), [awww](https://codeberg.org/LGFae/awww)
  (wallpapers), [adw-gtk3](https://github.com/lassekongo83/adw-gtk3), [Kvantum](https://github.com/tsujan/Kvantum),
  [Space Grotesk](https://github.com/floriankarsten/space-grotesk), [Iosevka](https://github.com/be5invis/Iosevka) + [Nerd Fonts](https://github.com/ryanoasis/nerd-fonts)
- Comfort lighting: [hyprsunset](https://github.com/hyprwm/hyprsunset)
- Shake to find: [hypr-dynamic-cursors](https://github.com/VirtCode/hypr-dynamic-cursors) by VirtCode
- Capture: [hyprshot](https://github.com/Gustash/Hyprshot), [Satty](https://github.com/Satty-org/Satty),
  [hyprpicker](https://github.com/hyprwm/hyprpicker), [gpu-screen-recorder](https://git.dec05eba.com/gpu-screen-recorder)
- Terminal and apps: [kitty](https://sw.kovidgoyal.net/kitty/), [starship](https://starship.rs),
  [ble.sh](https://github.com/akinomyoga/ble.sh), [fastfetch](https://github.com/fastfetch-cli/fastfetch),
  [btop](https://github.com/aristocratos/btop), [ncspot](https://github.com/hrkfdn/ncspot),
  [cava](https://github.com/karlstav/cava), [cliphist](https://github.com/sentriz/cliphist),
  [libqalculate](https://github.com/Qalculate/libqalculate) (launcher calculator)
- ASUS laptops: [asusctl / supergfxctl](https://gitlab.com/asus-linux)

**Data**
- Weather: [Open-Meteo](https://open-meteo.com) (forecast + place search, no account)
- Holidays in the calendar: Google's public holiday calendar

**Palettes and pictures**
- Theme palettes by their authors: Catppuccin, Dracula, Everforest, Gruvbox, Gruvbox Material, Kanagawa, Monokai Pro,
  Nord, One Dark, Rosé Pine, Solarized, Nightfox (Terafox), Tokyo Night, Zenburn
- Wallpapers by their artists: every theme folder has a `SOURCES.txt` with the link and licence of each picture

## License

The code and configs are [MIT](LICENSE), except two parts under GPL-3.0 from the projects above: the Bibata pointer
drawings (`dots/.local/share/rice/cursors`, licence included there) and the login / lock screen layout adapted from
qylock (`dots/.config/quickshell/login/LoginScreen.qml`). Wallpapers and theme palettes keep their own licences
(see `SOURCES.txt` in each theme folder).
