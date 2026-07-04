# ~/.zprofile: login-shell environment. Kept small; interactive stuff goes in ~/.zshrc.

# Homebrew (macOS — no-op on Arch)
[ -x /opt/homebrew/bin/brew ] && eval "$(/opt/homebrew/bin/brew shellenv)"

# Personal bins. typeset -U dedupes PATH entries.
typeset -U path
path=("$HOME/.local/bin" "$HOME/bin" $path)

# pyenv
if [ -d "$HOME/.pyenv" ]; then
    export PYENV_ROOT="$HOME/.pyenv"
    path=("$PYENV_ROOT/bin" $path)
    eval "$(pyenv init --path)"
fi

export PYTHONBREAKPOINT=ipdb.set_trace

# macOS default (256) is too low
ulimit -n 4096
