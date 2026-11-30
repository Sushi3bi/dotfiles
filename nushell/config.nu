# env (kept in sync with zsh/.zshenv and zsh/.zpath)

$env.PYENV_ROOT = ('~/.pyenv' | path expand)
$env.NODE_EXTRA_CA_CERTS = '/opt/homebrew/etc/ca-certificates/cert.pem'
$env.LT_LOAD_ONLY = 'en,uk,ja'
$env.CARAPACE_BRIDGES = 'zsh,fish,bash,inshellisense'

# What `brew shellenv` would set, minus PATH.
load-env {
  HOMEBREW_PREFIX: '/opt/homebrew'
  HOMEBREW_CELLAR: '/opt/homebrew/Cellar'
  HOMEBREW_REPOSITORY: '/opt/homebrew'
  INFOPATH: '/opt/homebrew/share/info:'
}

$env.PATH = ($env.PATH | split row (char esep)
  | prepend [
      ~/.pyenv/shims
      ~/.pyenv/bin
      ~/.rd/bin
      /opt/homebrew/opt/uutils-findutils/libexec/uubin
      /opt/homebrew/opt/uutils-diffutils/libexec/uubin
      /opt/homebrew/bin
      /opt/homebrew/sbin
      ~/.cargo/bin
      ~/.local/bin
      ~/Library/pnpm/bin
      /usr/local/bin
    ]
  | append [/usr/local/share/dotnet ~/.dotnet/tools]
  | path expand --no-symlink
  | where {|dir| $dir | path exists }
  | uniq)

let brew_token = (do -i { security find-generic-password -w -s 'GITHUB' -a 'HOMEBREW_GITHUB_API_TOKEN' } | complete)
if ($brew_token.exit_code == 0) and (($brew_token.stdout | str length) > 0) {
  $env.HOMEBREW_GITHUB_API_TOKEN = $brew_token.stdout
}

$env.EDITOR = "nvim"
$env.VISUAL = "zed"

# config
$env.config.buffer_editor = "nvim"
$env.config.show_banner = false

$env.TRANSIENT_PROMPT_COMMAND = ^starship module character
$env.TRANSIENT_PROMPT_INDICATOR = ""
$env.TRANSIENT_PROMPT_INDICATOR_VI_INSERT = ""
$env.TRANSIENT_PROMPT_INDICATOR_VI_NORMAL = ""
$env.TRANSIENT_PROMPT_MULTILINE_INDICATOR = ""

$env.TRANSIENT_PROMPT_COMMAND_RIGHT = { ||
    (
        ^/opt/homebrew/bin/starship module time
    )
}

let dir = ($nu.data-dir | path join 'vendor/autoload')
if not ($dir | path exists) {
  mkdir $dir
}
let starship_file = ($nu.data-dir | path join 'vendor/autoload/starship.nu')
if not ($starship_file | path exists) {
  starship init nu | save -f $starship_file
}
let carapace_file = ($nu.data-dir | path join 'vendor/autoload/carapace.nu')
if not ($carapace_file | path exists) {
  carapace _carapace nushell | save -f $carapace_file
}

let zoxide_file = ($nu.data-dir | path join 'vendor/autoload/zoxide.nu')
if not ($zoxide_file | path exists) {
  zoxide init nushell | save -f $zoxide_file
}

source ~/.config/vite-plus/env.nu
