# Root Fish Configuration

# Tmux launcher
function tmux
    command "$PREFIX/bin/tmux" -f "$TMUX_CONF" $argv
end

function new-attach
    if test (count $argv) -eq 0
        echo "Usage: new-attach <session_name>"
        return 1
    end

    tmux new-session -A -s "$argv[1]" -c "$HOME"
end

# Startup message
echo "[+] Fish configuration loaded"
