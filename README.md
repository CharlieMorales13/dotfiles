# dotfiles

My macOS setup for backend, cloud and AI development on Apple Silicon.

## Quick start

On a fresh Mac:

```bash
git clone https://github.com/CharlieMorales13/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

## What's inside

| File | Purpose |
|---|---|
| `Brewfile` | Every CLI tool and app, installed with `brew bundle` |
| `zshrc` | Shell config: Starship prompt, zoxide, fzf, mise and aliases |
| `macos.sh` | macOS defaults: Finder, Dock, keyboard and screenshots |
| `install.sh` | Bootstraps a new Mac from zero |

## Stack

- **Terminal:** Ghostty, zsh, Starship
- **Editor:** VS Code
- **Containers:** OrbStack (Docker and Kubernetes)
- **Cloud:** AWS CLI, Terraform, kubectl, k9s
- **Languages:** managed with mise and uv
- **Local AI:** Ollama
- **Mobile and embedded:** Flutter, Android Studio, ESP-IDF tooling

## Secrets

No secrets live in this repo. Tokens go in `~/.secrets` (chmod 600),
which `zshrc` loads if it exists.

## Maintenance

```bash
update                                          # upgrade everything
brew bundle cleanup --file=~/dotfiles/Brewfile  # find apps not in the Brewfile
```
