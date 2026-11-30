# dotfiles

Terminal setup for running CLI apps, reading code and working with git. Files are edited in a GUI editor (VS Code).

- Terminal: [Ghostty](https://github.com/ghostty-org/ghostty) with light/dark Tokyo Night themes and `nu` as default shell.
- Shells: [Nushell](https://www.nushell.sh) (main) and [Zsh](https://www.zsh.org) (macOS default, fallback), both with [Starship](https://starship.rs), `carapace` and `zoxide`.
- Reading code: [Helix](https://helix-editor.com) (`hx`, no plugins), `bat`, `ripgrep`, `fd`, `fzf`.
- Git: `delta` pager, `difftastic` (`git dft`, `git dlog`, `git dshow`), `lazygit`, SSH-signed commits.
- System: `bottom` (`btm`), `dua` (`dua i`), `uv` for Python.

## Setup

```bash
./bootstrap
./dots
```

Commit signing uses `~/.ssh/git_signing`. On a new machine, create it with
`ssh-keygen -t ed25519 -N "" -f ~/.ssh/git_signing`, add the public key to
`git/allowed_signers`, and upload it to GitHub/Bitbucket as a signing key.
