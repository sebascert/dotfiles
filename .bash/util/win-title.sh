# Dependencies:
# tmux (optional)

# Rename the terminal window, defaulting to the current directory name.
# In tmux, renames the session; .tmux.conf maps the window title to "#S".
win-title() {
    local title="${*:-${PWD##*/}}"

    if [[ -n "${TMUX:-}" ]]; then
        tmux rename-session -- "$title"
    else
        printf '\e]2;%s\a' "$title"
    fi
}
