# ~/.zprofile: login-shell environment. Kept small; interactive stuff goes in ~/.zshrc.

# Homebrew (macOS — no-op on Arch).
# Static equivalent of `eval "$(brew shellenv)"`, which costs ~40ms.
if [ -d /opt/homebrew/bin ]; then
    export HOMEBREW_PREFIX="/opt/homebrew"
    export HOMEBREW_CELLAR="/opt/homebrew/Cellar"
    export HOMEBREW_REPOSITORY="/opt/homebrew"
    export INFOPATH="/opt/homebrew/share/info:${INFOPATH:-}"
    path=(/opt/homebrew/bin /opt/homebrew/sbin $path)
fi

# Personal bins. typeset -U dedupes PATH entries.
# PNPM_HOME is also read by pnpm itself to locate the global bin dir.
export PNPM_HOME="$HOME/.local/share/pnpm"
typeset -U path
path=("$HOME/.local/bin" "$HOME/bin" "$PNPM_HOME" $path)

# pyenv. Static equivalent of `eval "$(pyenv init --path)"`, which costs ~140ms.
if [ -d "$HOME/.pyenv" ]; then
    export PYENV_ROOT="$HOME/.pyenv"
    path=("$PYENV_ROOT/shims" "$PYENV_ROOT/bin" $path)
fi

export PYTHONBREAKPOINT=ipdb.set_trace

# macOS default (256) is too low
ulimit -n 4096
