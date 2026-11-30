# ~/.zprofile: login-shell environment. Kept small; interactive stuff goes in ~/.zshrc.

# Homebrew (macOS and Debian — no-op on Arch).
# Static subset of `eval "$(brew shellenv)"`, which costs ~40ms.
for prefix in /opt/homebrew /home/linuxbrew/.linuxbrew; do
    if [ -d "$prefix/bin" ]; then
        export HOMEBREW_PREFIX="$prefix"
        export INFOPATH="$prefix/share/info:${INFOPATH:-}"
        path=("$prefix/bin" "$prefix/sbin" $path)
        break
    fi
done
unset prefix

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
