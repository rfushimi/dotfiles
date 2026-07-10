# dotfiles

Cross-platform personal configuration managed by chezmoi.

Supported hosts:

- `mac-studio`
- `macbookair`
- `wsl-ubuntu`
- `proxmox`

## Bootstrap

```sh
sh -c "$(curl -fsLS get.chezmoi.io)" -- init rfushimi
chezmoi apply --dry-run --verbose
chezmoi apply
```

## Update

```sh
chezmoi update
```

Design and migration details are in `docs/`. Nix removal is manual-only and is
never performed by chezmoi.
