# ~/.config/zsh/.zshenv

# ---------- XDG base directories ----------
# Centralizes config/cache/data locations
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_CACHE_HOME="$HOME/.cache"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_STATE_HOME="$HOME/.local/state"

# ---------- Editor ----------
# Default editor used by git, crontab, etc.
export EDITOR="nvim"
export VISUAL="nvim"
export SUDO_EDITOR="nvim"

# ---------- Pager ----------
if command -v bat >/dev/null 2>&1; then
  export MANPAGER="bat -l man -p"
elif command -v batcat >/dev/null 2>&1; then
  export MANPAGER="batcat -l man -p"
fi

# ---------- GPG ----------
export GPG_TTY=$(tty)

# ---------- Starship ----------
export STARSHIP_CONFIG="$ZDOTDIR/starship.toml"

# ---------- PATH ----------
 
# Drop duplicate entries (keeps the first occurrence)
typeset -U path PATH

path=(
    $HOME/.local/bin
    $path
)

# ---------- libvirt ----------
export LIBVIRT_DEFAULT_URI="qemu:///system"

# ---------- glow ----------
export GLOW_STYLE="$HOME/.config/glow/style.json"
export GLAMOUR_STYLE="$GLOW_STYLE"
