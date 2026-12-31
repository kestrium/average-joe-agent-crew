#!/usr/bin/env bash
# Local health check for the desktop. Run it from cron, launchd or Task
# Scheduler every 15 minutes. A local run spends no bot usage, and it calls
# the watcher's webhook only when a check changes state.
#
# Needs: curl and jq.
# Secrets come from the environment or a local env file, never from this repo:
#   WATCHER_WEBHOOK_URL, WATCHER_WEBHOOK_SECRET
# Optional: MACHINE_LABEL (defaults to the hostname), CHECK_RUNNER=1,
#           RUNNER_HEALTH_URL (defaults to http://127.0.0.1:8787/health)

set -u
HERE="$(cd "$(dirname "$0")" && pwd)"
# Scheduled jobs often do not load your shell profile, so allow a local env file.
[ -f "$HERE/check.env" ] && . "$HERE/check.env"

STATE_DIR="${STATE_DIR:-$HOME/.local/state/crew-check}"
mkdir -p "$STATE_DIR"
LABEL="${MACHINE_LABEL:-$(hostname)}"

: "${WATCHER_WEBHOOK_URL:?set WATCHER_WEBHOOK_URL}"
: "${WATCHER_WEBHOOK_SECRET:?set WATCHER_WEBHOOK_SECRET}"
command -v jq >/dev/null || { echo "jq is required" >&2; exit 1; }

# Sends one alert. Returns non-zero if the body cannot be built or the
# webhook did not accept it.
notify() {
  local check="$1" state="$2" detail="$3" since="$4" body
  body="$(jq -n --arg c "$check" --arg s "$state" --arg d "$detail" \
          --arg t "$since" --arg m "$LABEL" \
          '{check:$c, state:$s, detail:$d, since:$t, machine:$m}')" || return 1
  [ -n "$body" ] || return 1
  curl -fsS -m 10 -X POST "$WATCHER_WEBHOOK_URL" \
    -H "Authorization: Bearer $WATCHER_WEBHOOK_SECRET" \
    -H "Content-Type: application/json" \
    -d "$body" >/dev/null
}

# Report only on a change of state, so one problem sends one alert.
# The time a state started is saved when it is first seen, so a retried
# alert still reports when the problem began. The saved state changes only
# after the webhook accepts the alert, so a failed delivery is retried.
report() {
  local check="$1" state="$2" detail="$3"
  local file="$STATE_DIR/$check" pend="$STATE_DIR/$check.pending"
  local last="ok"
  [ -f "$file" ] && last="$(cat "$file")"
  if [ "$state" = "$last" ]; then
    rm -f "$pend"
    return
  fi
  local since=""
  if [ -f "$pend" ]; then
    local pstate
    pstate="$(cut -d' ' -f1 "$pend")"
    [ "$pstate" = "$state" ] && since="$(cut -d' ' -f2 "$pend")"
  fi
  if [ -z "$since" ]; then
    since="$(date -u +%Y-%m-%dT%H:%M:%SZ)"
    echo "$state $since" > "$pend"
  fi
  local sent="$state"
  [ "$state" = "ok" ] && sent="recovered"
  if notify "$check" "$sent" "$detail" "$since"; then
    echo "$state" > "$file"
    rm -f "$pend"
  fi
}

# Check 1: free disk space. On macOS, check the data volume.
disk="/"
[ "$(uname)" = "Darwin" ] && [ -d /System/Volumes/Data ] && disk="/System/Volumes/Data"
free_pct="$(df -P "$disk" | awk 'NR==2 {gsub("%","",$5); print 100-$5}')"
if ! [[ "$free_pct" =~ ^[0-9]+$ ]]; then
  report disk failing "could not read free space on $disk"
elif [ "$free_pct" -lt 10 ]; then
  report disk failing "Only ${free_pct}% free on $disk"
else
  report disk ok "${free_pct}% free on $disk"
fi

# Check 2: the runner's local status endpoint answers. Only if you run one.
# Change the URL to match your runner.
if [ "${CHECK_RUNNER:-0}" = "1" ]; then
  if curl -fsS -m 5 -o /dev/null "${RUNNER_HEALTH_URL:-http://127.0.0.1:8787/health}"; then
    report runner ok "runner responding"
  else
    report runner failing "runner not responding"
  fi
fi
