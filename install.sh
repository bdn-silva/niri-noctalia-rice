#!/usr/bin/env bash
# Instala os dotfiles deste rice em $HOME, com backup do que já existir.
# Installs this rice's dotfiles into $HOME, backing up whatever already exists.
#
# Uso / Usage:
#   ./install.sh --dry-run      só mostra o que faria / only shows what it would do
#   ./install.sh                copia os arquivos (com backup) / copies files (with backup)
#   ./install.sh --packages     também instala os pacotes (pede sudo) / also installs packages (needs sudo)
set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/home"
STAMP="$(date +%Y%m%d-%H%M%S)"
BACKUP="$HOME/.config-backups/rice-$STAMP"
DRY=0; PKGS=0
for a in "$@"; do
  case "$a" in
    --dry-run)  DRY=1 ;;
    --packages) PKGS=1 ;;
    -h|--help)  sed -n '2,9p' "$0"; exit 0 ;;
    *) echo "Opção desconhecida / Unknown option: $a" >&2; exit 1 ;;
  esac
done

run() { if [ "$DRY" = 1 ]; then echo "[dry-run] $*"; else "$@"; fi; }

if [ "$PKGS" = 1 ]; then
  echo "==> Instalando pacotes / Installing packages"
  grep -vE '^\s*(#|$)' "$(dirname "$SRC")/packages.txt" | run sudo pacman -S --needed -
fi

echo "==> Copiando arquivos / Copying files (backup: $BACKUP)"
while IFS= read -r -d '' f; do
  rel="${f#"$SRC"/}"
  dest="$HOME/$rel"
  if [ -e "$dest" ]; then
    run mkdir -p "$BACKUP/$(dirname "$rel")"
    run cp -a "$dest" "$BACKUP/$rel"
  fi
  run mkdir -p "$(dirname "$dest")"
  run cp -a "$f" "$dest"
  echo "  $rel"
done < <(find "$SRC" -type f -print0)

# O .zshrc usa a config do zsh do CachyOS, sem o powerlevel10k (o prompt é o starship).
# Gerada a partir do arquivo do próprio sistema, sem redistribuí-lo aqui.
SYS=/usr/share/cachyos-zsh-config/cachyos-config.zsh
if [ -f "$SYS" ]; then
  echo "==> Gerando ~/.config/zsh/cachyos-config.zsh (sem p10k)"
  run mkdir -p "$HOME/.config/zsh"
  if [ "$DRY" = 1 ]; then echo "[dry-run] sed ... $SYS > ~/.config/zsh/cachyos-config.zsh"
  else sed -e '/p10k-instant-prompt/,/^fi$/d' -e '/zsh-theme-powerlevel10k/d' \
           -e '/p10k configure/d' -e '/\.p10k\.zsh/d' "$SYS" > "$HOME/.config/zsh/cachyos-config.zsh"; fi
else
  echo "AVISO / WARNING: $SYS não encontrado (instale cachyos-zsh-config ou ajuste o .zshrc)." >&2
fi

cat <<MSG

Pronto / Done.
Faltam / Still to do:
  1. Paleta / Palette:  noctalia msg color-scheme-set community "Rose Pine Moon"
     (templates: veja / see extras/noctalia-theme.toml)
  2. Monitor: edite / edit ~/.config/niri/cfg/display.kdl  (nome e taxa / name and refresh rate)
  3. Coloque um wallpaper e uma imagem em ~/.config/fastfetch/personagem.png (opcional)
  4. Reinicie a sessão do Niri / Restart your Niri session
MSG
