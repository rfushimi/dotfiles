<!-- Generated from CLAUDE.md by sync-agent-context. Edit CLAUDE.md and re-run, or pass --overwrite-project-agents intentionally. -->

# Agent Instructions

Guidance for coding agents working in this dotfiles repository.

## Repository Architecture

- **Manager**: chezmoi (`.chezmoiroot = home`). All managed target files live under `home/`.
- **Binary / non-template assets**: `assets/` (`iterm2/`, `stats/`, `utils/`), synced on macOS by `home/.chezmoiscripts/run_after_70-sync-macos-assets.sh.tmpl`.
- **Supported hosts**: `mac-studio`, `macbookair`, `ryohei-macbookair`, `wsl-ubuntu`, `proxmox` (defined in `home/.chezmoidata/hosts.yaml` and validated in `home/.chezmoi.toml.tmpl` / `home/.chezmoiignore`).
- **Secrets**: Managed in `pass` (`~/.password-store`, synced via git) and consumed via `varlock`. Never store secrets in this repository.
- **Corporate config**: Deliberately out of scope.

## Key Paths under `home/`

- `home/dot_zshenv.tmpl`, `home/dot_zshrc`: Zsh core setup (Homebrew zsh plugins, `starship`, `mise`, `atuin`, `carapace`, `zoxide`, `direnv`).
- `home/private_dot_config/exact_zsh/`: `aliases.zsh`, `functions.zsh` (`update-dotfiles`, `ud`, `tunnel`, `tm`, etc.), `integrations.zsh`.
- `home/private_dot_ssh/`: `config.tmpl` (Tailscale MagicDNS; `mac-studio` is raw shell, `mac-studio-tmux` / `mac-studio-cc` attach tmux) and `private_authorized_keys`.
- `home/private_Library/LaunchAgents/`: `mac-studio`-only LaunchAgents (ignored on other hosts via `home/.chezmoiignore`).
- `home/.chezmoitemplates/Brewfile`: Single source of truth for macOS Homebrew packages and casks (`karabiner-elements` excluded on `mac-studio`).
- `home/.chezmoiscripts/`: Idempotent setup scripts (`10-install-homebrew`, `20-install-packages`, `30-macos-defaults`, `40-reload-launchagents` [mac-studio only], `50-tmux-plugins`, `60-install-standalone-tools`, `70-sync-macos-assets`).

## Common Commands

```sh
chezmoi diff
chezmoi apply --dry-run --verbose
chezmoi apply
chezmoi verify --exclude=scripts
ud   # sync dotfiles + ~/sd + pass, then chezmoi apply + reload zsh
```

## Development Environment Preferences

- **Python**: Always use `uv` (`uv run`, `uv add`, `uv sync`). Never use `pip` or `virtualenv` directly.
- **JavaScript / Node**: Always use `pnpm` (`pnpm install`, `pnpm dev`, `pnpm build`). Never use `npm` or `yarn`.
