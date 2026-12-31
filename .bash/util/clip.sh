# dependencies:
# xclip (Linux desktop)

ccp() {
    base64 | tr -d '\n' | awk '{printf "\033]52;c;%s\a", $0}'
}

cpt() {
    # Locally, read the system clipboard directly.
    if [[ -z "${SSH_CONNECTION:-}" ]]; then
        if [[ "$OSTYPE" == darwin* ]]; then
            pbpaste
        else
            xclip -selection clipboard -o
        fi
        return
    fi

    # Over ssh, ask the local terminal with OSC 52 (through tmux this needs
    # get-clipboard request, see .tmux.conf).
    local r
    printf '\e]52;c;?\a' > /dev/tty
    IFS= read -rs -t2 -d $'\a' r < /dev/tty &&
    printf '%s' "${r##*;}" | base64 -d
}
