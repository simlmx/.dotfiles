#!/usr/bin/env bash
# Usage: ./install.sh [packages|link]   (default: both). Safe to re-run.
set -euo pipefail
cd "$(dirname "$0")"

brew_bundle() {
    local prefix=$1
    if [ ! -x "$prefix/bin/brew" ]; then
        bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    fi
    # For the rest of this script, e.g. stow.
    eval "$("$prefix/bin/brew" shellenv)"
    brew bundle --file=Brewfile
}

install_packages() {
    case "$(uname -s)" in
        Darwin)
            brew_bundle /opt/homebrew
            ;;
        Linux)
            if command -v pacman > /dev/null; then
                sudo pacman -S --needed --noconfirm - < pacman.txt
            elif command -v apt-get > /dev/null; then
                # Homebrew prerequisites + zsh; apt's neovim & co. are too old.
                sudo apt-get update
                sudo apt-get install -y build-essential curl file git procps zsh
                brew_bundle /home/linuxbrew/.linuxbrew
            else
                echo "unsupported distro" >&2
                exit 1
            fi
            ;;
    esac
    if [ "${SHELL##*/}" != zsh ]; then
        # Not fatal: e.g. not allowed on cloud VMs with OS Login.
        chsh -s "$(command -v zsh)" || echo "Could not make zsh the login shell" >&2
    fi
}

link() {
    local packages=(*/)
    # Otherwise stow could symlink ~/.config itself, sending app state into the repo.
    mkdir -p ~/.config
    stow --restow "${packages[@]%/}"
    # Machine-local git config. It must exist, otherwise `git config --global`
    # writes to the tracked ~/.config/git/config.
    if [ ! -e ~/.gitconfig ]; then
        touch ~/.gitconfig
        echo "Set user.email and user.signingkey in ~/.gitconfig"
    fi
}

case "${1:-all}" in
    packages) install_packages ;;
    link) link ;;
    all) install_packages; link ;;
    *)
        echo "usage: $0 [packages|link]" >&2
        exit 1
        ;;
esac
