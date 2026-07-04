dotfiles
========

Managed with [GNU Stow](https://www.gnu.org/software/stow/); each top-level
directory mirrors `$HOME`. For macOS and Arch Linux. Neovim config lives in
its own repo.

install
=======

    # macOS
    brew install stow starship fzf zsh-autosuggestions zsh-syntax-highlighting

    # Arch
    sudo pacman -S stow starship fzf zsh-autosuggestions zsh-syntax-highlighting
    chsh -s /usr/bin/zsh

    git clone git@github.com:simlmx/.dotfiles.git
    cd .dotfiles
    stow zsh git tmux starship

Stow won't overwrite existing files — move them aside first
(e.g. `mv ~/.zshrc ~/.zshrc.bak`).

local overrides (untracked)
===========================

- `~/.zshrc.local` — sourced at the end of `.zshrc`
- `~/.gitconfig.local` — included by `.gitconfig`. **Required** on each machine:
  git refuses to commit until it exists (`user.useConfigOnly`), e.g.

      [user]
          email = simon@example.com
          signingkey = ~/.ssh/id_ed25519.pub
