#!/usr/bin/env bash
# Local health check for the desktop. Run it from cron, launchd or Task
# Scheduler every 15 minutes. A local run spends no bot usage, and it calls
# the watcher's webhook only when a check changes state.
#
# Needs: curl, jq, and bash 4 or newer (macOS ships bash 3.2; install a newer
# bash with Homebrew and run this with it).
# Secrets come from the environment, never from this file:
#   WATCHER_WEBHOOK_URL, WATCHER_WEBHOOK_SECRET
# Optional: MACHINE_LABEL (defaults to the hostname), RUNNER_PORT

set -u
STATE_DIR="${STATE_DIR:-$HOME/.local/state/crew-check}"
mkdir -p "$STATE_DIR"
LABEL="${MACHINE_LABEL:-$(hostname)}"

# Sends one alert. Returns non-zero if the webhook did not accept it.
notify() {
  local check="$1" state="$2" detail="$3" since="$4"
  curl -fsS -m 10 -X POST "$WATCHER_WEBHOOK_URL" \
    -H "Authorization: Bearer $WATCHER_WEBHOOK_SECRET" \
    -H "Content-Type: application/json" \
    -d "$(jq -n --arg c "$check" --arg s "$state" --arg d "$detail" \
          --arg t "$since" --arg m "$LABEL" \
          '{check:$c, state:$s, detail:$d, since:$t, machine:$m}')" >/dev/null
}

# Report only on a change of state, so one problem sends one alert.
# State is saved only after the webhook accepts the alert, so a failed
# delivery is retried on the next run.
report() {
  local check="$1" state="$2" detail="$3"
  local file="$STATE_DIR/$check" since_file="$STATE_DIR/$check.since"
  local last="ok"
  [ -f "$file" ] && last="$(cat "$file")"
  if [ "$state" != "$last" ]; then
    local since
    since="$(date -u +%Y-%m-%dT%H:%M:%SZ)"
    local sent="$state"
    [ "$state" = "ok" ] && sent="recovered"
    if notify "$check" "$sent" "$detail" "$since"; then
      echo "$state" > "$file"
      echo "$since" > "$since_file"
    fi
  fi
}

# Check 1: free disk space. On macOS, check the data volume.
disk="/"
[ "$(uname)" = "Darwin" ] && [ -d /System/Volumes/Data ] && disk="/System/Volumes/Data"
free_pct="$(df -P "$disk" | awk 'NR==2 {gsub("%","",$5); print 100-$5}')"
if [ "$free_pct" -lt 10 ]; then
  report disk failing "Only ${free_pct}% free on $disk"
else
  report disk ok "${free_pct}% free on $disk"
fi

# Check 2: the runner's local status endpoint answers.
# Change the path and port to match your runner.
if curl -fsS -m 5 -o /dev/null "http://127.0.0.1:${RUNNER_PORT:-8787}/health"; then
  report runner ok "runner responding"
else
  report runner failing "runner not responding on localhost"
fi
