# Dotfiles symlinked on my machines

| Folder | Used on | AeroSpace shortcuts |
| --- | --- | --- |
| `common` | every laptop | n/a |
| `mdm` | laptops where MDM secure input blocks AeroSpace shortcuts | Karabiner |
| `default` | every other laptop | AeroSpace |

### Install

```bash
./setup.sh mdm      # or: ./setup.sh default
```

Add `--install` after the profile to install the apps with Homebrew first.

Stow stops without changing anything if a real file is already in the way. Move that file aside and run it again.

### Moving from the old `stow .` layout

Before pulling, remove the old symlinks from the repo folder:

```bash
stow -D .
```
