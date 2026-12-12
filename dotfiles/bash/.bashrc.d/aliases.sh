# Shell aliases shared across machines. Machine-specific ones stay in the local ~/.bashrc.

# Project windows: a Ghostty window in its own theme, so projects are easy to tell apart, plus VS Code on the same directory. If VS Code already has that folder open it just raises that window. Pass -t for the terminal only, e.g. `gme2801 -t`. setsid detaches the Ghostty window, so closing the launching terminal does not close it.
unalias gmaritime gae2440 gme2801 mclaude 2>/dev/null  # older versions of this file defined these as aliases
_project_open() {
    local theme="$1" dir="$2" mode="$3"
    if [ ! -d "$dir" ]; then
        echo "project directory not found: $dir" >&2
        return 1
    fi
    setsid -f ghostty --theme="$theme" --working-directory="$dir" >/dev/null 2>&1
    if [ "$mode" != "-t" ] && command -v code >/dev/null; then
        code "$dir" >/dev/null 2>&1
    fi
}

gmaritime() { _project_open "Ocean" "$HOME/maritime_ws" "$1"; }
gae2440()   { _project_open "Grass" "$HOME/WorkingCopies/ae2440" "$1"; }
gme2801()   { _project_open "Monokai Pro Light Sun" "$HOME/WorkingCopies/me2801" "$1"; }
# Tomorrow Night Blue matches the VS Code theme set in claude-global/.vscode/settings.json (same #002451 background).
mclaude()   { _project_open "Tomorrow Night Blue" "$HOME/WorkingCopies/claude-global" "$1"; }
