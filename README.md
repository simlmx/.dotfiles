dotfiles
========

Managed with [GNU Stow](https://www.gnu.org/software/stow/); each top-level
directory is a package mirroring `$HOME`. For macOS, Arch and Debian
(packages from Homebrew on macOS/Debian, pacman on Arch).

install
=======

    git clone https://github.com/simlmx/.dotfiles ~/repos/.dotfiles
    ~/repos/.dotfiles/install.sh

`install.sh` installs `Brewfile` / `pacman.txt` and stows every package. It is
safe to re-run; `install.sh link` only does the stowing.

Stow won't overwrite existing files — move them aside first
(e.g. `mv ~/.zshrc ~/.zshrc.bak`).

local overrides (untracked)
===========================

- `~/.zshrc.local` — sourced by `.zshrc`
- `~/.gitconfig` — read after `~/.config/git/config`, and where
  `git config --global` writes. **Required**: git refuses to commit until
  `user.email` is set (`user.useConfigOnly`), e.g.

      [user]
          email = simon@example.com
          signingkey = ~/.ssh/id_ed25519.pub
