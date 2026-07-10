# Dotfiles design

chezmoi owns configuration files. Package installation and operating-system
settings are converged by small idempotent scripts.

## Ownership

- `exact_` is limited to directories fully owned by this repository.
- Authentication state, histories, caches, and application databases are never
  exact-managed.
- Secrets are stored in `pass` and consumed through `varlock`; they are not
  stored in this repository.
- Corporate configuration is deliberately out of scope.
- Dock preferences are managed, but Dock items are not.
- Binary application assets are stored outside `home/` and synchronized by a
  guarded macOS script so their filenames are not interpreted as attributes.

## Hosts

Supported hosts are `mac-studio`, `macbookair`, `wsl-ubuntu`, and `proxmox`.
Unknown hosts fail during template rendering instead of receiving a guessed
configuration.

## Update workflow

1. Run `chezmoi git pull -- --ff-only`.
2. Inspect `chezmoi diff`.
3. Run `chezmoi apply --dry-run --verbose`.
4. Run `chezmoi apply`.
5. Run `chezmoi verify`.
