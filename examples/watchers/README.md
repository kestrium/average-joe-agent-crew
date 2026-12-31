# Local check scripts

`check.example.sh` is a small example for the desktop. It checks disk space and, if you set `CHECK_RUNNER=1`, whether the runner responds, and calls the watcher's webhook only when a check changes state, so one problem sends one alert and one recovery.

Each alert is a JSON body like this:

```json
{
  "check": "runner",
  "state": "failing",
  "detail": "runner not responding",
  "since": "2026-12-30T14:15:00Z",
  "machine": "desktop"
}
```

`state` is `failing` or `recovered`. The script saves the new state only after the webhook accepts the alert, so a failed delivery is retried on the next run.

## Running it

- Run it every 15 minutes from cron, launchd or Task Scheduler. Local runs do not spend bot usage.
- Store `WATCHER_WEBHOOK_URL` and `WATCHER_WEBHOOK_SECRET` outside the repo. Scheduled jobs usually do not load your shell profile, so the script also reads a `check.env` file next to it. Keep that file readable only by your user, and never commit it. The webhook URL and the full `Authorization: Bearer <key>` header are shown in the routine's **Webhook** section ([docs](https://docs.grok.com/grok-bot/routine-triggers)).

```sh
# check.env
WATCHER_WEBHOOK_URL="https://<webhook url from the routine>"
WATCHER_WEBHOOK_SECRET="<key from the routine>"
MACHINE_LABEL="desktop"   # change to the name of the machine this copy runs on
# DESKTOP_PRIVATE_HOST="<desktop address on your private network>"   # mini PC copy only
# On a Mac, Homebrew tools like jq may not be on the scheduler's PATH:
# PATH=/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin
```

```sh
chmod 600 check.env
```
- Set `CHECK_RUNNER=1` only if you run a runner, and set `RUNNER_HEALTH_URL` to its local status address.
- On Windows, the same logic works as a PowerShell script run by Task Scheduler.
- If a failure starts and clears before its alert can be delivered, it is never reported. That is fine for problems that matter only while they last, but keep it in mind for brief outages.

## Who watches the watcher

If the desktop is off or offline, its checks cannot report anything. Have the always-on mini PC check that the desktop answers (a ping or a small status request over your private network), and alert the same way when it stops. The desktop can do the same for the mini PC. Add a check like this to the mini PC's copy of the script:

```sh
# Check 3: the desktop answers on your private network.
if curl -fsS -m 5 -o /dev/null "http://${DESKTOP_PRIVATE_HOST:?set DESKTOP_PRIVATE_HOST}:${DESKTOP_STATUS_PORT:-8787}/health"; then
  report desktop ok "desktop responding"
else
  report desktop failing "desktop not responding"
fi
```

Use an address or status endpoint the desktop actually serves on your private network.

## Important mail

Mail is not a simple ok or failing state. A mail watcher needs to remember which messages it already reported, and alert only for new important ones: bills, security alerts, store reviews, messages from real people. Keep that list of seen messages in a local file, and send one alert per new match.
