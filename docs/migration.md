# Migration runbook

## Cut over a host

Do not uninstall Nix until all checks pass and a newly opened shell works
without `/nix/store` in its configuration paths.

```sh
chezmoi init --source "$HOME/dev/dotfiles"
chezmoi doctor
chezmoi diff
chezmoi apply --dry-run --verbose --exclude=scripts
chezmoi apply --dry-run --verbose
chezmoi apply
chezmoi verify
```

Review Home Manager symlink conflicts shown by `chezmoi diff`. Do not remove
authentication state such as `~/.config/gh/hosts.yml`.

Removal of known legacy files is a separate, explicit operation:

```sh
chezmoi apply --dry-run --verbose --remove
chezmoi apply --remove
```

## Nix removal (manual only)

These commands are documentation. They are intentionally not called by any
chezmoi script.

Archive the configuration and inspect the active installation:

```sh
cp -a "$HOME/.config/nix-config" "$HOME/.config/nix-config.pre-uninstall"
nix --version
ls -la /nix/nix-installer /nix/receipt.json
```

On macOS, remove nix-darwin while Nix is still available:

```sh
sudo nix --extra-experimental-features "nix-command flakes" \
  run nix-darwin#darwin-uninstaller
```

If the packaged command is already present, this is the alternative:

```sh
sudo darwin-uninstaller
```

Then uninstall Determinate Nix:

```sh
sudo /nix/nix-installer uninstall
```

For WSL and non-NixOS Linux installed by the Determinate installer:

```sh
sudo /nix/nix-installer uninstall
```

Do not run the Nix uninstaller unless `/nix/nix-installer` and its receipt
exist. If they do not, consult the installer-specific upstream instructions
instead of deleting `/nix` manually.

After logging out and back in, inspect rather than automatically delete:

```sh
command -v nix || true
find "$HOME" -maxdepth 4 -type l -lname '/nix/store/*' -print
grep -R "/nix" /etc/zshenv /etc/zshrc "$HOME/.zshenv" "$HOME/.zshrc" 2>/dev/null || true
```

Official references:

- https://github.com/nix-darwin/nix-darwin#uninstalling
- https://docs.determinate.systems/troubleshooting/installation-failed-macos/#run-the-uninstaller
