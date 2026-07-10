# Nix to chezmoi inventory

| Nix responsibility | New owner |
| --- | --- |
| Home Manager files | chezmoi source state |
| `home.packages` | Brewfile / apt package manifest |
| Custom derivations | `~/.local/bin` scripts |
| zsh plugins | OS package manager |
| macOS defaults | idempotent `run_onchange_` script |
| Fonts | Homebrew casks |
| User LaunchAgents | managed plist files + reload script |
| Stats preferences | plist import script |
| iTerm2 preferences | iTerm2 custom preferences folder |
| Dock preferences | macOS defaults script |
| Dock items | unmanaged |

Nix removal is deliberately excluded from automated scripts. See
`migration.md` for commands to review and run manually.
