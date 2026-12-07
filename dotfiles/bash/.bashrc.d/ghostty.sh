# Ghostty helpers: recolour the current pane without touching the config.

# ghostty_theme NAME: apply a Ghostty theme to this pane only, by replaying the theme file as OSC colour sequences. Other panes and windows keep their colours. NAME is a file name from `ghostty +list-themes`, e.g. ghostty_theme Grass. User themes in ~/.config/ghostty/themes take precedence over the bundled ones.
ghostty_theme() {
    local dir f="" key val
    for dir in "$HOME/.config/ghostty/themes" \
               /snap/ghostty/current/share/ghostty/themes \
               /usr/share/ghostty/themes; do
        if [ -r "$dir/$1" ]; then f="$dir/$1"; break; fi
    done
    if [ -z "$1" ] || [ -z "$f" ]; then
        echo "ghostty_theme: theme not found: $1" >&2
        return 1
    fi
    while IFS='=' read -r key val; do
        key=${key//[[:space:]]/}
        val=${val//[[:space:]]/}
        case $key in
            palette)      printf '\e]4;%s;%s\e\\' "${val%%=*}" "${val#*=}" ;;
            foreground)   printf '\e]10;%s\e\\' "$val" ;;
            background)   printf '\e]11;%s\e\\' "$val" ;;
            cursor-color) printf '\e]12;%s\e\\' "$val" ;;
        esac
    done < "$f"
}

# ghostty_theme_reset: return this pane to the colours from the Ghostty config.
ghostty_theme_reset() {
    printf '\e]104\e\\\e]110\e\\\e]111\e\\\e]112\e\\'
}
