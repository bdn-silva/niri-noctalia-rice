# Rice Niri + Noctalia — escuro, suave, indie

🇺🇸 [Read in English](README.md)

Um desktop escuro e suave, no clima "Japão à noite / lofi", para **CachyOS (Arch)**, feito com
[Niri](https://github.com/YaLTeR/niri) e o shell [Noctalia](https://noctalia.dev).
Paleta: **Rosé Pine Moon**. Tudo vem dos repositórios oficiais e do CachyOS — nada do AUR.

<!-- Coloque seus prints em ./screenshots e descomente: -->
<!-- ![desktop](screenshots/desktop.png) -->
<!-- ![terminal](screenshots/terminal.png) -->

## O que tem aqui

| Peça | Detalhes |
|---|---|
| **Niri** | Borda malva suave na janela focada, sombra leve, cantos arredondados, gaps, blur e overview. O focus-ring azul padrão está desligado (ele tinge janelas translúcidas). |
| **Noctalia** | Barra 100% transparente: workspaces, mídia com visualizador de áudio, relógio no centro, medidor de RAM e atalhos do sistema. Paleta Rosé Pine Moon com templates para kitty, btop, cava, GTK e Qt. |
| **kitty** | Fundo escuro translúcido, rastro do cursor ("raio" a cada tecla) e uma linha neon fina na borda (regra de janela do Niri). |
| **zsh + starship** | Prompt de uma linha com pílulas arredondadas (`usuário@máquina`, pasta, git, hora). `ls` com `eza` e ícones. |
| **fastfetch** | Moldura arredondada nos nomes, nomes esmaecendo de coral para cinza, gotinhas coloridas e imagem de personagem à esquerda. |
| **Música** | Cider via MPRIS no widget da barra; `cava` sobre o PipeWire. |

## Instalação

> ⚠️ Isto copia arquivos para o seu `$HOME`. Os que já existirem vão antes para
> `~/.config-backups/rice-<data>/`. Rode `./install.sh --dry-run` primeiro.

```bash
git clone https://github.com/bdn-silva/niri-noctalia-rice.git
cd niri-noctalia-rice
./install.sh --dry-run          # mostra o que seria feito
./install.sh --packages         # instala os pacotes (sudo) e copia os arquivos
```

Depois:

1. Defina a paleta: `noctalia msg color-scheme-set community "Rose Pine Moon"`
   (templates de tema: veja [`extras/noctalia-theme.toml`](extras/noctalia-theme.toml)).
2. **Edite `~/.config/niri/cfg/display.kdl`** — ele é do meu monitor (`DP-3`, 2560x1440 @ 164,956 Hz, VRR sob demanda).
   Descubra o seu com `niri msg outputs`.
3. Coloque um wallpaper (não incluído). Uso uma cena de entardecer com fios de poste, wallhaven `xewl8o`.
4. Reinicie a sessão do Niri.

## Requisitos

- CachyOS / Arch com Niri e Noctalia (o metapacote `cachyos-niri-noctalia` ajuda).
- Uma Nerd Font — uso a **MesloLGM Nerd Font Mono** (`ttf-meslo-nerd`). Sem ela, os ícones quebram.
- kitty (a imagem do fastfetch usa o protocolo gráfico do kitty).

Lista completa de pacotes: [`packages.txt`](packages.txt).

## Ajustes

- **Borda neon**: último bloco de `home/.config/niri/cfg/rules.kdl` (`softness`, `spread`, `color`).
- **Rastro do cursor**: opções `cursor_trail*` no `kitty.conf`.
- **Fundo do terminal**: o kitty sobrescreve o tema da Noctalia no fim do `kitty.conf`
  (`background #13111c`), para que atualizações da paleta não o mudem.
- **Imagem do fastfetch**: troque `~/.config/fastfetch/personagem.png`. O tamanho é o da própria imagem
  em pixels (a opção `height` é ignorada pelo `kitty-direct`).

## Observações

- Partes específicas do meu hardware: nome e taxa do monitor, `Mod+B` abre o Brave; as linhas de `gpu`/`cpu` do fastfetch são detectadas sozinhas.
- O `.zshrc` carrega `~/.config/zsh/cachyos-config.zsh`, que o `install.sh` gera a partir de
  `/usr/share/cachyos-zsh-config` do sistema, sem o Powerlevel10k (o prompt é o starship).

## Créditos

- Paleta: [Rosé Pine](https://rosepinetheme.com)
- Shell: [Noctalia](https://noctalia.dev) · Compositor: [Niri](https://github.com/YaLTeR/niri)
- Wallpaper: wallhaven `xewl8o` (não incluído, direitos do artista)
- Personagem do fastfetch: 2B de *NieR: Automata* © Square Enix. Uso de fã — troque por qualquer PNG transparente.

## Licença

MIT — veja [LICENSE](LICENSE). A licença cobre apenas os arquivos de configuração; ela **não** cobre a
imagem de personagem do fastfetch (`personagem.png`), que é arte de terceiros (veja Créditos).
