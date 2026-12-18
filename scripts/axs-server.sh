#!/data/data/com.termux/files/usr/bin/sh
set -eu

PORT="${AXS_PORT:-8767}"
CACHE_DIR="$HOME/.cache/axs"
PIDFILE="$CACHE_DIR/server-$PORT.pid"
LOGFILE="$CACHE_DIR/server-$PORT.log"
mkdir -p "$CACHE_DIR"

is_running() {
  curl -fsS --noproxy '*' --connect-timeout 1 --max-time 1 \
    "http://127.0.0.1:$PORT/status" 2>/dev/null | grep -qx 'OK'
}

case "${1:-start}" in
  start)
    if is_running; then
      echo "axs already running on 127.0.0.1:$PORT"
      exit 0
    fi
    nohup axs -p "$PORT" </dev/null >"$LOGFILE" 2>&1 &
    pid=$!
    printf '%s\n' "$pid" >"$PIDFILE"
    for _ in 1 2 3 4 5 6 7 8 9 10; do
      if is_running; then
        echo "axs listening on 127.0.0.1:$PORT (pid $pid)"
        exit 0
      fi
      sleep 0.5
    done
    echo "axs failed to start; recent log:" >&2
    tail -n 10 "$LOGFILE" >&2
    exit 1
    ;;
  stop)
    if [ -f "$PIDFILE" ]; then
      pid=$(cat "$PIDFILE")
      kill "$pid" 2>/dev/null || true
      rm -f "$PIDFILE"
      echo "stopped axs pid $pid"
    else
      echo "no pid file; nothing to stop"
    fi
    ;;
  status)
    if is_running; then
      echo "axs running on 127.0.0.1:$PORT"
    else
      echo "axs not responding on 127.0.0.1:$PORT"
      exit 1
    fi
    ;;
  *)
    echo "usage: $0 {start|stop|status}" >&2
    exit 2
    ;;
esac
