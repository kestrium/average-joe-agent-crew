#!/usr/bin/env bash
# Local health check. Run it from cron or a scheduled task every 15 minutes.
# It costs nothing per run and calls the watcher's webhook only when a check
# changes state (ok to failing, or failing to ok).
#
# Needs: curl, jq. Secrets come from the environment, never from this file:
#   WATCHER_WEBHOOK_URL, WATCHER_WEBHOOK_SECRET

set -u
STATE_DIR="${STATE_DIR:-$HOME/.local/state/crew-check}"
mkdir -p "$STATE_DIR"

notify() {
  local check="$1" state="$2" detail="$3"
  curl -sS -m 10 -X POST "$WATCHER_WEBHOOK_URL" \
    -H "Authorization: Bearer $WATCHER_WEBHOOK_SECRET" \
    -H "Content-Type: application/json" \
    -d "$(jq -n --arg c "$check" --arg s "$state" --arg d "$detail" --arg h "$(hostname)" \
          '{check:$c, state:$s, detail:$d, machine:$h}')" >/dev/null
}

# Report only on a change of state, so one problem sends one alert.
report() {
  local check="$1" state="$2" detail="$3"
  local file="$STATE_DIR/$check"
  local last="ok"
  [ -f "$file" ] && last="$(cat "$file")"
  if [ "$state" != "$last" ]; then
    notify "$check" "$state" "$detail"
    echo "$state" > "$file"
  fi
}

# Check 1: free disk space on the main disk, alert under 10 percent free.
free_pct="$(df -P / | awk 'NR==2 {gsub("%","",$5); print 100-$5}')"
if [ "$free_pct" -lt 10 ]; then
  report disk failing "Only ${free_pct}% free on /"
else
  report disk ok "${free_pct}% free on /"
fi

# Check 2: the runner answers on its local port.
if curl -sS -m 5 -o /dev/null "http://127.0.0.1:${RUNNER_PORT:-8787}/health"; then
  report runner ok "runner responding"
else
  report runner failing "runner not responding on localhost"
fi
