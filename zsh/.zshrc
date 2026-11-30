# ~/.zshrc: interactive shells.

# --- history ---
HISTFILE="$HOME/.zsh_history"
HISTSIZE=100000
SAVEHIST=100000
setopt inc_append_history    # write commands as they run, not on shell exit
setopt hist_ignore_dups      # don't record a command run twice in a row
setopt hist_ignore_space     # don't record commands starting with a space
setopt hist_reduce_blanks

# --- completion ---
if [ -n "$HOMEBREW_PREFIX" ]; then
    fpath=("$HOMEBREW_PREFIX/share/zsh/site-functions" $fpath)
fi
autoload -Uz compinit
() {
    setopt local_options extended_glob
    # dump fresher than 24h: trust it, skip the slow compaudit (-C)
    if [[ -n $HOME/.zcompdump(#qN.mh-24) ]]; then
        compinit -C
    else
        compinit
    fi
}
zstyle ':completion:*' menu no
# case-insensitive matching
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
# offer dotfiles on TAB (globdots only during completion, not shell-wide)
_comp_options+=(globdots)

# --- vi mode ---
bindkey -v
export KEYTIMEOUT=1  # snappier <esc>
bindkey -M viins '^H' backward-delete-char
bindkey -M viins '^?' backward-delete-char

# --- prompt ---
command -v starship > /dev/null && eval "$(starship init zsh)"

# --- fzf (ctrl-r history, ctrl-t files, alt-c cd) ---
command -v fzf > /dev/null && source <(fzf --zsh)

# --- aliases ---
if [[ "$(uname)" == "Darwin" ]]; then
    alias ls='ls -G'
else
    alias ls='ls --color=auto'
fi
alias grep='grep --color=auto --exclude="*~"'
alias grepy='grep -r --include="*.py"'
if command -v nvim > /dev/null; then
    alias vi=nvim
    alias vim=nvim
fi

# --- misc ---
export EDITOR=nvim
export VISUAL=nvim
export GPG_TTY=$(tty)

# --- machine-local customizations ---
[ -f "$HOME/.zshrc.local" ] && source "$HOME/.zshrc.local"

# --- fnm (fast Node version manager; reads .nvmrc / .node-version) ---
if command -v fnm >/dev/null; then
    eval "$(fnm env --use-on-cd)"
fi

# --- plugins (brew on macOS/Debian, pacman on Arch) ---
# NB: syntax-highlighting wants to be sourced last
for plugin in zsh-autosuggestions zsh-syntax-highlighting; do
    for dir in "$HOMEBREW_PREFIX/share" /usr/share/zsh/plugins; do
        if [ -f "$dir/$plugin/$plugin.zsh" ]; then
            source "$dir/$plugin/$plugin.zsh"
            break
        fi
    done
done
