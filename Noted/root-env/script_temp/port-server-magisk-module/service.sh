#!/system/bin/sh

# Port Server Magisk Module

LOG="/data/adb/port-server.log"
TMUX="/data/data/com.termux/files/usr/bin/tmux"
SOCAT="/data/data/com.termux/files/usr/bin/socat"
SESSION="server"

exec >> "$LOG" 2>&1

echo ""
echo "========================================"
echo "Port Server Module"
date
echo "========================================"

# Wait for Android boot completion
until [ "$(getprop sys.boot_completed)" = "1" ]; do
    sleep 2
done

# Wait 30 seconds after boot completion
sleep 30

# Set Termux environment
export PREFIX="/data/data/com.termux/files/usr"
export HOME="/data/data/com.termux/files/home"
export PATH="$PREFIX/bin:$PATH"
export TMPDIR="/data/local/tmp"

# Check required binaries
if [ ! -x "$TMUX" ]; then
    echo "[ERROR] Tmux binary not found: $TMUX"
    exit 1
fi

if [ ! -x "$SOCAT" ]; then
    echo "[ERROR] Socat binary not found: $SOCAT"
    exit 1
fi

# Check whether the session already exists
if "$TMUX" has-session -t "$SESSION" 2>/dev/null; then
    echo "[!] Session '$SESSION' already exists; not starting duplicates."
    exit 0
fi

# Create the session first, then start Socat in each window
"$TMUX" new-session -d -s "$SESSION" -n ssh-9022 || {
    echo "[ERROR] Failed to create tmux session"
    exit 1
}

"$TMUX" send-keys -t "$SESSION:ssh-9022" \
    "$SOCAT TCP-LISTEN:9022,bind=0.0.0.0,reuseaddr,fork TCP:172.28.1.5:22" C-m

"$TMUX" new-window -d -t "$SESSION" -n port-9085 || exit 1
"$TMUX" send-keys -t "$SESSION:port-9085" \
    "$SOCAT TCP-LISTEN:9085,bind=0.0.0.0,reuseaddr,fork TCP:172.28.1.5:9085" C-m

"$TMUX" new-window -d -t "$SESSION" -n port-8090 || exit 1
"$TMUX" send-keys -t "$SESSION:port-8090" \
    "$SOCAT TCP-LISTEN:8090,bind=0.0.0.0,reuseaddr,fork TCP:172.28.1.5:8090" C-m

"$TMUX" new-window -d -t "$SESSION" -n port-9090 || exit 1
"$TMUX" send-keys -t "$SESSION:port-9090" \
    "$SOCAT TCP-LISTEN:9090,bind=0.0.0.0,reuseaddr,fork TCP:172.28.1.5:9090" C-m

"$TMUX" new-window -d -t "$SESSION" -n port-5010 || exit 1
"$TMUX" send-keys -t "$SESSION:port-5010" \
    "$SOCAT TCP-LISTEN:5010,bind=0.0.0.0,reuseaddr,fork TCP:172.28.1.5:5010" C-m

"$TMUX" new-window -d -t "$SESSION" -n port-9080 || exit 1
"$TMUX" send-keys -t "$SESSION:port-9080" \
    "$SOCAT TCP-LISTEN:9080,bind=0.0.0.0,reuseaddr,fork TCP:172.28.1.5:9080" C-m

"$TMUX" new-window -d -t "$SESSION" -n port-7010 || exit 1
"$TMUX" send-keys -t "$SESSION:port-7010" \
    "$SOCAT TCP-LISTEN:7010,bind=0.0.0.0,reuseaddr,fork TCP:172.28.1.5:7010" C-m

echo "[+] Server session started."
"$TMUX" list-windows -t "$SESSION"
date
