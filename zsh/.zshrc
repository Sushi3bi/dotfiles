# Interactive zsh: a fallback for nushell, kept close to it in look and
# features. Environment and PATH live in .zshenv / .zpath.

HISTFILE=~/.zsh_history
HISTSIZE=100000
SAVEHIST=100000
setopt extended_history share_history hist_ignore_all_dups hist_ignore_space hist_reduce_blanks
setopt autocd

# Up/Down search history by the typed prefix.
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey '^[[A' up-line-or-beginning-search
bindkey '^[OA' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search
bindkey '^[OB' down-line-or-beginning-search

# Completion: case-insensitive, then partial-word and substring matches.
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=*' 'l:|=* r:|=*'
zstyle ':completion:*' format $'\e[2;37mCompleting %d\e[m'

# Rebuild the completion cache at most once a day.
autoload -Uz compinit
stale=(~/.zcompdump(N.mh+24))
if [[ -f ~/.zcompdump && -z $stale ]]; then
  compinit -C
else
  compinit
fi
unset stale

source <(carapace _carapace)
[[ -s ~/.bun/_bun ]] && source ~/.bun/_bun  # bun completions
eval "$(zoxide init zsh)"
eval "$(starship init zsh)"
[[ -t 0 ]] && source <(fzf --zsh)  # Ctrl-R history menu; needs a tty
source ~/.config/vite-plus/env

alias docker=nerdctl

# Read the Homebrew GitHub token from the Keychain on first `brew` use.
brew() {
  if [[ -z ${HOMEBREW_GITHUB_API_TOKEN-} ]]; then
    local token
    token="$(security find-generic-password -w -s GITHUB -a HOMEBREW_GITHUB_API_TOKEN 2>/dev/null)"
    [[ -n $token ]] && export HOMEBREW_GITHUB_API_TOKEN=$token
  fi
  command brew "$@"
}

[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local

# Nushell-style hints and highlighting. Highlighting must be sourced last.
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

### MANAGED BY RANCHER DESKTOP START (DO NOT EDIT)
export PATH="/Users/b.pavlov/.rd/bin:$PATH"
### MANAGED BY RANCHER DESKTOP END (DO NOT EDIT)
