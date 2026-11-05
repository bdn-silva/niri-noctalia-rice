# Niri + Noctalia rice — dark, soft, indie

🇧🇷 [Leia em português](README.pt-BR.md)

A dark, soft "night Japan / lofi" desktop for **CachyOS (Arch)** built on
[Niri](https://github.com/YaLTeR/niri) and the [Noctalia](https://noctalia.dev) shell.
Palette: **Rosé Pine Moon**. Everything comes from the official/CachyOS repos — no AUR.

<!-- Add your screenshots to ./screenshots and uncomment: -->
<!-- ![desktop](screenshots/desktop.png) -->
<!-- ![terminal](screenshots/terminal.png) -->

## What's inside

| Piece | Details |
|---|---|
| **Niri** | Soft mauve border on the focused window, gentle shadow, rounded corners, gaps, blur, overview. The default blue focus-ring is turned off (it tints translucent windows). |
| **Noctalia** | Fully transparent bar: workspaces, media + audio visualizer, centered clock, RAM gauge and system shortcuts. Rosé Pine Moon palette with theme templates for kitty, btop, cava, GTK and Qt. |
| **kitty** | Translucent dark background, cursor trail ("lightning" on every keystroke), and a thin neon border line (Niri window rule). |
| **zsh + starship** | One-line prompt with rounded pills (`user@host`, path, git, time). `ls` via `eza` with icons. |
| **fastfetch** | Rounded box around the keys, keys fading from coral to grey, colored drops, character image on the left. |
| **Music** | Cider via MPRIS in the bar widget; `cava` over PipeWire. |

## Install

> ⚠️ This copies files into `$HOME`. Existing files are backed up first to
> `~/.config-backups/rice-<date>/`. Try `./install.sh --dry-run` before anything else.

```bash
git clone https://github.com/bdn-silva/niri-noctalia-rice.git
cd niri-noctalia-rice
./install.sh --dry-run          # see what would happen
./install.sh --packages         # install packages (sudo) and copy files
```

Then:

1. Set the palette: `noctalia msg color-scheme-set community "Rose Pine Moon"`
   (theme templates: see [`extras/noctalia-theme.toml`](extras/noctalia-theme.toml)).
2. **Edit `~/.config/niri/cfg/display.kdl`** — it targets my monitor (`DP-3`, 2560x1440 @ 164.956 Hz, VRR on demand).
   Find yours with `niri msg outputs`.
3. Put a wallpaper in place (not included). I use a dusk scene with power lines, wallhaven `xewl8o`.
4. Restart the Niri session.

## Requirements

- CachyOS / Arch with Niri and Noctalia (the `cachyos-niri-noctalia` meta package works well).
- A Nerd Font — I use **MesloLGM Nerd Font Mono** (`ttf-meslo-nerd`). Icons break without it.
- kitty (the fastfetch image uses the kitty graphics protocol).

Full package list: [`packages.txt`](packages.txt).

## Tweaking

- **Neon border**: the last block of `home/.config/niri/cfg/rules.kdl` (`softness`, `spread`, `color`).
- **Cursor trail**: `cursor_trail*` options in `kitty.conf`.
- **Terminal background**: kitty overrides the Noctalia theme at the end of `kitty.conf`
  (`background #13111c`) so palette updates don't change it.
- **fastfetch image**: replace `~/.config/fastfetch/personagem.png`. Size is the image's pixel size
  (the `height` option is ignored by `kitty-direct`).

## Notes

- Hardware-specific bits: monitor name/refresh rate, `Mod+B` opens Brave, and the fastfetch `gpu`/`cpu` lines are auto-detected.
- The `.zshrc` sources `~/.config/zsh/cachyos-config.zsh`, which `install.sh` generates from the system's
  `/usr/share/cachyos-zsh-config` with Powerlevel10k removed (starship is the prompt).

## Credits

- Palette: [Rosé Pine](https://rosepinetheme.com)
- Shell: [Noctalia](https://noctalia.dev) · Compositor: [Niri](https://github.com/YaLTeR/niri)
- Wallpaper: wallhaven `xewl8o` (not included, all rights to the artist)
- Fastfetch character: 2B from *NieR: Automata* © Square Enix. Fan use only — swap it for any transparent PNG.

## License

MIT — see [LICENSE](LICENSE). The license covers the configuration files only; it does **not** cover the
fastfetch character image (`personagem.png`), which is third-party artwork (see Credits).
