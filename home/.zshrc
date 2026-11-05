source ~/.config/zsh/cachyos-config.zsh



# ls bonito (eza com ícones), igual ao fish
alias ls='eza -al --color=always --group-directories-first --icons=always'
alias ll='eza -l --color=always --group-directories-first --icons=always'
alias la='eza -a --color=always --group-directories-first --icons=always'
alias lt='eza -aT --level=2 --color=always --group-directories-first --icons=always'
alias cat='bat --style=plain --paging=never'

# Prompt (starship) e fastfetch ao abrir o terminal
eval "$(starship init zsh)"
if [[ -o interactive && -z "$FASTFETCH_SHOWN" && "$TERM" == "xterm-kitty" ]]; then
  export FASTFETCH_SHOWN=1
  if [[ -f ~/.config/fastfetch/personagem.png ]]; then fastfetch -c ~/.config/fastfetch/config-image.jsonc; else fastfetch; fi
fi
