# dotfiles

Cross-platform personal configuration managed by chezmoi (`.chezmoiroot = home`).

Supported hosts:

- `mac-studio`
- `macbookair` / `ryohei-macbookair`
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
ud            # sync dotfiles, ~/sd, pass -> chezmoi apply -> reload zsh
```
