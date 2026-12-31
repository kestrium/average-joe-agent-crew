# Routines

A routine tells one bot when to run a job: on a schedule, or when something happens. Every run spends usage, so the cheapest routine is the one that never needs to run.

## Rules that keep routines cheap

1. **Get the task right once before automating it.** Do it by hand in chat, fix it until the result is good, then make it a routine.
2. **Prefer events over schedules.** Mail arriving, a pull request changing, or a webhook from your own script all start a run only when there is something to do.
3. **Filter events narrowly.** A trigger on every message in a busy place can run more than an old schedule did.
4. **Use the coarsest schedule that still helps,** inside waking hours. Avoid anything that runs around the clock unless it must.
5. **Stay quiet when nothing is new.** Every routine prompt says what to do when there is nothing to report, and that is usually nothing.
6. **Give short-lived watches an end date.** A watch on one pull request or one deploy ends when the thing is done.
7. **Delete retired routines** instead of leaving them paused, so the list stays readable. A paused routine costs nothing, but a forgotten one gets turned back on by mistake.
8. **Standby bots hold no routines.**

## The routines this crew uses

| Routine | Owner | Trigger | Sends something when |
|---|---|---|---|
| Open-points collect | Morgan | Daily, about 30 minutes before the list | Never sends to you; gathers answers |
| Open-points send | Morgan | Daily, at the time you want the list | At least one item is open |
| Watcher alert | Warden | Webhook from a local script | The alert matters |
| Job finished or needs approval | Morgan | Webhook from the runner | A job needs your approval or failed in a way that blocks something you care about |
| Weekly cleanup | Morgan | Weekly | It found something worth telling you |

Example prompts are in [examples/routines](../examples/routines/).

## Writing a routine prompt

A good routine prompt answers six questions:

1. What is the goal?
2. Where does the information come from?
3. What exactly should the output look like?
4. What happens when there is nothing to report?
5. What happens when a source is missing or fails?
6. What needs approval?

Keep it short. If the routine needs a long method, save the method as a skill and have the routine call it.
