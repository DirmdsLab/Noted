#!/system/bin/sh

# Root Environment Configuration

export PREFIX="/data/data/com.termux/files/usr"
export HOME="/storage/emulated/0"
export ROOT_ENV="/storage/emulated/0/root-env"

# Shell configuration
export SHELL="$PREFIX/bin/fish"
export PATH="$PREFIX/bin:$PATH"
#export LD_LIBRARY_PATH="$PREFIX/lib"

# Temporary directory
export TMPDIR="/data/local/tmp"

# Configuration paths
export XDG_CONFIG_HOME="$ROOT_ENV/config"
export TMUX_CONF="$ROOT_ENV/tmux/tmux.conf"

echo "[+] Root environment loaded"
echo "[+] Home: $HOME"
echo "[+] Config: $XDG_CONFIG_HOME"
echo "[+] Tmux: $TMUX_CONF"

cd "$HOME" || exit 1

# Start Fish
if [ -t 0 ] && [ -t 1 ]; then
    exec "$SHELL"
fi
