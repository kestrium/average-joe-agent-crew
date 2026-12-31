# Local check scripts

`check.example.sh` is a small example. It checks disk space and whether the runner responds, and calls the watcher's webhook only when a check changes state, so one problem sends one alert and one recovery.

- Run it every 15 minutes from cron, launchd or Task Scheduler. Local runs do not spend bot usage.
- Store `WATCHER_WEBHOOK_URL` and `WATCHER_WEBHOOK_SECRET` in the machine's environment or secret store, not in the repo.
- Add checks for backups, services you care about, and important mail the same way: test, compare with the last state, notify only on change.
- On Windows, the same logic works as a PowerShell script run by Task Scheduler.
