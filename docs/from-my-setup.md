# From my setup

These are real records from my own machines. I replaced private names, paths and identifiers with words in [brackets], shortened some lines, and converted times to US Eastern. The image is a rendering of those redacted records, not a capture of the original screen.

## The health check only sends on changes

My desktop runs a local health check every 15 minutes. Here are three lines from the evening of Dec 30, 2026. I use Tailscale for my private network.

![Redacted desktop health check log and recorded issues](images/health-check-log.png)

The first two runs sent messages because something had changed. At 9:44 PM there were still open issues, but nothing had changed, so the check sent nothing.

The issues below the log are a sample of what that check had recorded at the time. Two of them are jobs that waited four or five days for my approval. That is the other side of approval rules: holds work, but old holds need to be cleared or cancelled.

## A coding job on my desktop

This is part of a job the runner started on Dec 30, 2026. Tool calls are left out, and the saved log keeps each event as one JSON line.

```text
7:53 PM  state       queued (worktree job/[job-3])
7:53 PM  turn_start  turn 1
7:58 PM  text        Branch is merged with main, the dates and GitHub rows are set, and typecheck, lint, legal tests and build all pass. [...]
8:09 PM  text        PR [#] is ready for review and CI is green, but two [...] promises on the page aren't fully true yet (below). Nothing was merged or deployed. [...]
8:09 PM  turn_end    turn 1 done (cost 1.3684)
9:36 PM  message     queue: Follow-up on PR [#]. Do not delete any backup, [...] and do not merge or deploy. [...]
```

The job worked in its own branch, reported back after about 16 minutes, and waited. The cost the runner logged for that turn was about $1.40. The follow-up at 9:36 PM went to the same job.

## When the runner holds an action

A different job tried to push to main on Dec 27, 2026. The runner stopped it:

```text
4:15 PM  approval  blocked: push-main:[my-projects] (git push -q 2>&1)
```

## When a notification path is switched off

On Dec 24, 2026, my desktop started running out of disk space. The old watchdog recorded the decline:

| Time | Record |
|---|---|
| 4:17 PM | Critical, 11.2 GB free |
| 7:06 PM | Critical, 0.8 GB free |
| 7:10 PM | Runner failed trying to write to a full disk |

The watchdog saw the problem hours early, but its push notifications were switched off, so the alert never reached a bot through that path. Cleaning up finished work and restarting the runner got it back that evening. Since then, testing an alert from end to end, with a real delivery, is part of how I set up any check.

## See also

[Costs and usage](costs-and-usage.md#what-my-setup-costs) has my plans and the usage numbers behind the efficiency rules.
