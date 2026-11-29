# Shell aliases shared across machines. Machine-specific ones stay in the local ~/.bashrc.

# Ghostty project windows, each in its own theme so they are easy to tell apart. setsid detaches the window, so closing the launching terminal does not close it.
alias gmaritime='setsid -f ghostty --theme=Ocean --working-directory="$HOME/maritime_ws" >/dev/null 2>&1'
alias gae2440='setsid -f ghostty --theme=Grass --working-directory="$HOME/WorkingCopies/ae2440" >/dev/null 2>&1'
alias gme2801='setsid -f ghostty --theme="Monokai Pro Light Sun" --working-directory="$HOME/WorkingCopies/me2801" >/dev/null 2>&1'
