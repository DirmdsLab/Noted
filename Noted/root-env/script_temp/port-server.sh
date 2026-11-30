
#!/system/bin/sh

# Port Server Manager

TMUX="/data/data/com.termux/files/usr/bin/tmux"
SOCAT="/data/data/com.termux/files/usr/bin/socat"
SESSION="server"

# Check dependencies
if [ ! -x "$TMUX" ] || [ ! -x "$SOCAT" ]; then
    echo "[!] Tmux or Socat binary not found."
    exit 1
fi

# Check existing session
if "$TMUX" has-session -t "$SESSION" 2>/dev/null; then
    echo "[!] Session '$SESSION' already exists."
    exit 1
fi

# Create session
"$TMUX" new-session -d -s "$SESSION" -n ssh-9022 || exit 1

# Start first service
"$TMUX" send-keys -t "$SESSION:ssh-9022" \
    "$SOCAT TCP-LISTEN:9022,bind=0.0.0.0,reuseaddr,fork TCP:172.28.1.5:22" C-m

# Create remaining windows
"$TMUX" new-window -d -t "$SESSION" -n port-9085
"$TMUX" send-keys -t "$SESSION:port-9085" \
    "$SOCAT TCP-LISTEN:9085,bind=0.0.0.0,reuseaddr,fork TCP:172.28.1.5:9085" C-m

"$TMUX" new-window -d -t "$SESSION" -n port-8090
"$TMUX" send-keys -t "$SESSION:port-8090" \
    "$SOCAT TCP-LISTEN:8090,bind=0.0.0.0,reuseaddr,fork TCP:172.28.1.5:8090" C-m

"$TMUX" new-window -d -t "$SESSION" -n port-9090
"$TMUX" send-keys -t "$SESSION:port-9090" \
    "$SOCAT TCP-LISTEN:9090,bind=0.0.0.0,reuseaddr,fork TCP:172.28.1.5:9090" C-m

"$TMUX" new-window -d -t "$SESSION" -n port-5010
"$TMUX" send-keys -t "$SESSION:port-5010" \
    "$SOCAT TCP-LISTEN:5010,bind=0.0.0.0,reuseaddr,fork TCP:172.28.1.5:5010" C-m

"$TMUX" new-window -d -t "$SESSION" -n port-9080
"$TMUX" send-keys -t "$SESSION:port-9080" \
    "$SOCAT TCP-LISTEN:9080,bind=0.0.0.0,reuseaddr,fork TCP:172.28.1.5:9080" C-m

"$TMUX" new-window -d -t "$SESSION" -n port-7010
"$TMUX" send-keys -t "$SESSION:port-7010" \
    "$SOCAT TCP-LISTEN:7010,bind=0.0.0.0,reuseaddr,fork TCP:172.28.1.5:7010" C-m

echo "[+] Server session started."
