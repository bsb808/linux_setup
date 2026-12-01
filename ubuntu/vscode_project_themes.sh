#!/bin/bash

# Give each project folder its own VS Code colour theme, paired with the Ghostty theme its launcher alias uses (dotfiles/bash/.bashrc.d/aliases.sh), so the editor and terminal windows of a project look alike.
# Usage: ubuntu/vscode_project_themes.sh
# Sets "workbench.colorTheme" in <project>/.vscode/settings.json and leaves every other setting and comment alone. Safe to run again. A project folder that is not on this machine is skipped.
# The project folders are workspace containers, not git repos, so this script is what carries the choice from machine to machine. Keep the table in step with the aliases.

set -e

# project folder | VS Code theme | Ghostty theme of the alias (for reference only)
PROJECTS=(
    "$HOME/WorkingCopies/me2801|Solarized Light|Monokai Pro Light Sun"
    "$HOME/maritime_ws|Tomorrow Night Blue|Ocean"
)

for entry in "${PROJECTS[@]}"; do
    IFS='|' read -r dir theme _ <<< "$entry"
    if [ ! -d "$dir" ]; then
        echo "skipped $dir (not found)"
        continue
    fi
    mkdir -p "$dir/.vscode"
    python3 - "$dir/.vscode/settings.json" "$theme" <<'PY'
import json, os, re, sys

path, theme = sys.argv[1], sys.argv[2]
line = '"workbench.colorTheme": ' + json.dumps(theme)
text = open(path).read() if os.path.exists(path) else ""

# settings.json may hold comments, so it is edited as text, not parsed as JSON.
pattern = r'"workbench\.colorTheme"\s*:\s*"[^"]*"'
if re.search(pattern, text):
    new = re.sub(pattern, lambda m: line, text, count=1)
elif "{" in text:
    head, tail = text.split("{", 1)
    if tail.strip().startswith("}"):
        new = head + "{\n    " + line + "\n" + tail.lstrip()
    else:
        new = head + "{\n    " + line + "," + tail
else:
    new = "{\n    " + line + "\n}\n"

if new != text:
    open(path, "w").write(new)
    print("set " + path + " -> " + theme)
else:
    print("ok  " + path + " (" + theme + ")")
PY
done
