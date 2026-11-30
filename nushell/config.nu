# env (kept in sync with zsh/.zshenv and zsh/.zpath)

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

$env.EDITOR = "hx"
$env.VISUAL = "zed"

# config
$env.config.buffer_editor = "hx"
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

# Regenerate tool init scripts on every start (~20ms) so they never go stale
# after a `brew upgrade`. vendor/autoload is sourced after this file.
let autoload = ($nu.data-dir | path join 'vendor/autoload')
mkdir $autoload
[
  [tool args file];
  [starship [init nu] starship.nu]
  [carapace [_carapace nushell] carapace.nu]
  [zoxide [init nushell] zoxide.nu]
] | where {|it| which $it.tool | is-not-empty } | each {|it|
  run-external $it.tool ...$it.args | save -f ($autoload | path join $it.file)
} | ignore

source ~/.config/vite-plus/env.nu
