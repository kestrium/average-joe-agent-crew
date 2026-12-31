# Watching and alerts

## The idea

Checks are cheap when a plain script does them on a machine you own. They are expensive when a bot does them on a timer. So scripts check, and bots only get involved when something is wrong.

## Escalation path

```mermaid
flowchart LR
  L[Local script on your machine] -- check fails --> W[Warden, the watcher]
  W -- can be handled by the crew --> M[Morgan, the manager]
  W -- noise --> X[Logged, nobody woken]
  M -- needs the owner --> O([You])
  M -- can fix it --> F[Fix, then tell you briefly]
```

1. **Local.** A script checks disk space, a service, a backup, a runner, or important mail. If all is fine, nothing happens.
2. **Watcher.** On a failure, the script calls Warden's webhook. Warden decides if it matters.
3. **Manager.** If the crew can fix it, Morgan handles it.
4. **You.** Only real problems reach you, as their own short message, not buried in a longer update.

## What to check locally

- Disk space and memory on each machine
- That the runner and its background tasks are running
- That backups ran and can be restored
- That services you care about respond
- Important mail: store reviews, bills, security alerts, messages from real people

## Alert hygiene

- **Alert once per problem,** then once on recovery. Do not repeat the same alert every few minutes.
- **Every alert that reaches you gets a note** in the vault: what it was and how it was fixed. Next time, the crew fixes it without you, unless you mark it as always escalate.
- **Noisy alerts are bugs.** If an automated email or alert keeps firing for something that does not matter, find the root cause and fix it so every remaining alert is real.
- **Do not build a routine to watch usage.** Check usage when you want to know.

An example check script is in [examples/watchers](../examples/watchers/).
