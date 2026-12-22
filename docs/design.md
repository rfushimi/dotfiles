# Dotfiles design

chezmoi owns configuration files under `home/` (configured via `.chezmoiroot`).
Package installation and operating-system settings are converged by small
idempotent scripts in `home/.chezmoiscripts/`.

## Ownership

- `exact_` is limited to directories fully owned by this repository.
- Authentication state, histories, caches, and application databases are never
  exact-managed.
- Secrets are stored in `pass` and consumed through `varlock`; they are not
  stored in this repository.
- Corporate configuration is deliberately out of scope.
- Dock preferences are managed, but Dock items are not.
- `Library/LaunchAgents` and `.bin/ssh-keychain-unlock` are `mac-studio` only.
- `karabiner-elements` is excluded on `mac-studio`.
- Binary application assets live under `assets/` outside `home/` and are
  synchronized by `run_after_70-sync-macos-assets.sh.tmpl`.

## Hosts

Supported hosts are `mac-studio`, `macbookair`, `ryohei-macbookair`,
`wsl-ubuntu`, and `proxmox`. Unknown hosts fail during template rendering
instead of receiving a guessed configuration.

## Update workflow

Run `ud` (which calls `update-dotfiles` for dotfiles/`~/sd`/`pass`, then
`chezmoi apply` and reloads zsh), or manually:

1. Run `chezmoi git pull -- --ff-only`.
2. Inspect `chezmoi diff`.
3. Run `chezmoi apply --dry-run --verbose`.
4. Run `chezmoi apply`.
5. Run `chezmoi verify --exclude=scripts`.
