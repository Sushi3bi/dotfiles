# Sourced by every zsh, including scripts and `zsh -c`. Environment only:
# no aliases, no subprocesses.

umask 022

source ~/.zpath

export LANG=en_US.UTF-8
export EDITOR=nvim
export VISUAL=zed
export PAGER="less -S"

export HOMEBREW_PREFIX=/opt/homebrew
export HOMEBREW_CELLAR=/opt/homebrew/Cellar
export HOMEBREW_REPOSITORY=/opt/homebrew
export INFOPATH=/opt/homebrew/share/info:  # trailing ':' keeps system defaults

export PYENV_ROOT="$HOME/.pyenv"

export NODE_EXTRA_CA_CERTS=/opt/homebrew/etc/ca-certificates/cert.pem
export CARAPACE_BRIDGES='zsh,fish,bash,inshellisense'
export LT_LOAD_ONLY='en,uk,ja'

# Telemetry opt-outs.
export DO_NOT_TRACK=1
export HOMEBREW_NO_ANALYTICS=1
export DOTNET_CLI_TELEMETRY_OPTOUT=1
export OTEL_SDK_DISABLED=true
export T3CODE_TELEMETRY_ENABLED=false
export T3CODE_OTEL_SDK_DISABLED=true

[[ -f ~/.zshenv.local ]] && source ~/.zshenv.local
