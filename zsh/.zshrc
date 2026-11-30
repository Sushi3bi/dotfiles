# Interactive shells only. Environment and PATH live in .zshenv / .zpath.

brew_share=/opt/homebrew/share

# =============================================================================
#                                   Options
# =============================================================================

HISTFILE=~/.zsh_history
HISTSIZE=100000
SAVEHIST=100000

setopt extended_history         # Record timestamp and duration.
setopt share_history            # Share history between shells.
setopt hist_ignore_all_dups     # Keep only the newest copy of a command.
setopt hist_ignore_space        # Don't record commands starting with a space.
setopt hist_reduce_blanks

setopt autocd
setopt pushd_ignore_dups
setopt pushd_minus
setopt extended_glob

# Quote URLs automatically when typing or pasting them.
autoload -Uz url-quote-magic bracketed-paste-magic
zle -N self-insert url-quote-magic
zle -N bracketed-paste bracketed-paste-magic

# =============================================================================
#                                 Completion
# =============================================================================

(( $+commands[uu-dircolors] )) && eval "$(uu-dircolors -b)"

zstyle ':completion:*' matcher-list \
  'm:{a-zA-Z}={A-Za-z}' \
  'r:|[._-]=* r:|=*' \
  'l:|=* r:|=*'
zstyle ':completion:*:default' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*:cd:*' ignore-parents parent pwd
zstyle ':completion:*:*:kill:*' menu yes select
zstyle ':completion:*:kill:*' force-list always
zstyle ':completion:*' format $'\e[2;37mCompleting %d\e[m'

# Rebuild the completion cache at most once a day; otherwise trust it.
autoload -Uz compinit
if [[ -n ${ZDOTDIR:-$HOME}/.zcompdump(#qN.mh+24) || ! -f ${ZDOTDIR:-$HOME}/.zcompdump ]]; then
  compinit
else
  compinit -C
fi

(( $+commands[carapace] )) && source <(carapace _carapace)

# bun completions
[[ -s ~/.bun/_bun ]] && source ~/.bun/_bun

# =============================================================================
#                                    Tools
# =============================================================================

(( $+commands[pyenv] )) && eval "$(pyenv init - --no-rehash zsh)"
(( $+commands[zoxide] )) && eval "$(zoxide init zsh)"
(( $+commands[starship] )) && eval "$(starship init zsh)"

if (( $+commands[fzf] )); then
  export FZF_DEFAULT_OPTS='--height 30%'
  [[ -t 0 ]] && source <(fzf --zsh)  # skip without a tty (`zsh -i -c` from tools)
fi

# Vite+ (https://viteplus.dev): `vp` wrapper and completions. PATH is in .zpath.
[[ -f ~/.config/vite-plus/env ]] && source ~/.config/vite-plus/env

# GPG is used for git commit signing only; pinentry needs the tty.
export GPG_TTY=$TTY

# =============================================================================
#                              Aliases & functions
# =============================================================================

alias e="$EDITOR"
alias v="$VISUAL"
alias docker=nerdctl

# Read the Homebrew GitHub token from the Keychain on first `brew` use only.
brew() {
  if [[ -z ${HOMEBREW_GITHUB_API_TOKEN-} ]]; then
    local token
    token="$(security find-generic-password -w -s GITHUB -a HOMEBREW_GITHUB_API_TOKEN 2>/dev/null)"
    [[ -n $token ]] && export HOMEBREW_GITHUB_API_TOKEN=$token
  fi
  command brew "$@"
}

# Update macOS, Homebrew, global npm packages and Neovim plugins.
update() {
  sudo -v || return
  { while sleep 50; do sudo -n true; done } &!
  local keepalive=$!
  {
    sudo softwareupdate -i -a
    brew upgrade
    brew cleanup
    if (( $+commands[npm] )); then
      npm install -g npm
      npm update -g
    fi
    if (( $+commands[nvim] )); then
      nvim --headless "+Lazy! sync" +qa
    fi
  } always {
    kill $keepalive 2>/dev/null
  }
}

[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local

# =============================================================================
#                      Plugins (Homebrew; keep these last)
# =============================================================================

if [[ -f $brew_share/zsh-autosuggestions/zsh-autosuggestions.zsh ]]; then
  ZSH_AUTOSUGGEST_USE_ASYNC=1
  ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=gray'
  source $brew_share/zsh-autosuggestions/zsh-autosuggestions.zsh
fi

if [[ -f $brew_share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]]; then
  ZSH_HIGHLIGHT_HIGHLIGHTERS=(main brackets pattern cursor)
  typeset -A ZSH_HIGHLIGHT_PATTERNS ZSH_HIGHLIGHT_STYLES
  ZSH_HIGHLIGHT_PATTERNS+=('rm -rf *' 'fg=white,bold,bg=red')
  ZSH_HIGHLIGHT_STYLES[path]='fg=blue'
  ZSH_HIGHLIGHT_STYLES[path_pathseparator]='fg=cyan'
  ZSH_HIGHLIGHT_STYLES[alias]='fg=cyan'
  ZSH_HIGHLIGHT_STYLES[builtin]='fg=cyan'
  ZSH_HIGHLIGHT_STYLES[function]='fg=cyan'
  ZSH_HIGHLIGHT_STYLES[commandseparator]='fg=yellow'
  ZSH_HIGHLIGHT_STYLES[redirection]='fg=magenta'
  ZSH_HIGHLIGHT_STYLES[bracket-level-1]='fg=cyan,bold'
  ZSH_HIGHLIGHT_STYLES[bracket-level-2]='fg=green,bold'
  ZSH_HIGHLIGHT_STYLES[bracket-level-3]='fg=magenta,bold'
  ZSH_HIGHLIGHT_STYLES[bracket-level-4]='fg=yellow,bold'
  source $brew_share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
fi

# Must come after syntax-highlighting.
if [[ -f $brew_share/zsh-history-substring-search/zsh-history-substring-search.zsh ]]; then
  source $brew_share/zsh-history-substring-search/zsh-history-substring-search.zsh
  bindkey '^[[A' history-substring-search-up
  bindkey '^[[B' history-substring-search-down
  bindkey '^[OA' history-substring-search-up
  bindkey '^[OB' history-substring-search-down
fi

unset brew_share

### MANAGED BY RANCHER DESKTOP START (DO NOT EDIT)
export PATH="/Users/b.pavlov/.rd/bin:$PATH"
### MANAGED BY RANCHER DESKTOP END (DO NOT EDIT)
