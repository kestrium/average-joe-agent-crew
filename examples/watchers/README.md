# Local check scripts

`check.example.sh` is a small example for the desktop. It checks disk space and whether the runner responds, and calls the watcher's webhook only when a check changes state, so one problem sends one alert and one recovery.

Each alert is a JSON body like this:

```json
{
  "check": "runner",
  "state": "failing",
  "detail": "runner not responding on localhost",
  "since": "2026-12-30T14:15:00Z",
  "machine": "desktop"
}
```

`state` is `failing` or `recovered`. The script saves the new state only after the webhook accepts the alert, so a failed delivery is retried on the next run.

## Running it

- Run it every 15 minutes from cron, launchd or Task Scheduler. Local runs do not spend bot usage.
- Store `WATCHER_WEBHOOK_URL` and `WATCHER_WEBHOOK_SECRET` in the machine's environment or secret store, not in the repo. The webhook URL and its `Authorization: Bearer` key are shown in the routine's Webhook section.
- Change the runner's health path and port to match your runner.
- On Windows, the same logic works as a PowerShell script run by Task Scheduler.

## Who watches the watcher

If the desktop is off or offline, its checks cannot report anything. Have the always-on mini PC check that the desktop answers (a ping or a small status request over your private network), and alert the same way when it stops. The desktop can do the same for the mini PC.

## Important mail

Mail is not a simple ok or failing state. A mail watcher needs to remember which messages it already reported, and alert only for new important ones: bills, security alerts, store reviews, messages from real people. Keep that list of seen messages in a local file, and send one alert per new match.
