# Costs and usage

Prices change. This page shows roughly what my setup cost in December 2026 and how I keep it under control. Check current pricing for each service before you commit.

## Where the cost comes from

| Cost | What drives it | How to keep it down |
|---|---|---|
| Grok Bot usage | Every bot run, including routines and bot-to-bot messages | Fewer routines, event triggers, one-round-trip messaging, quiet when nothing is new |
| Model subscriptions for coding agents | Coding agent plans on your own accounts | Send heavy work to the runner on those plans instead of spending bot usage on it |
| API keys | Pay per token for agents that use keys | Separate key per agent where possible, spending caps, auto top-up off |
| Cloud compute | Hosted CI minutes, cloud builds | Owned machines first |
| Hardware | Desktop and mini PC you already own | Use what you have before buying more |

## Usage tips that made the biggest difference

1. **Stop polling.** Replace "check every 15 minutes" with a webhook or event. A check every 15 minutes is up to 96 runs a day, and most find nothing.
2. **One watcher, not many.** Several bots watching the same thing multiply the cost.
3. **Keep bot chatter to one round trip.** See [Bot messaging](messaging.md).
4. **Send heavy work to the runner.** Builds, audits and long reviews run on your coding agent plans on your desktop. The manager coordinates.
5. **Stay quiet when nothing is new.** A daily list with nothing on it should not be sent.
6. **Do not send progress updates.** Long jobs report when they finish or when something breaks.
7. **Keep the manager light.** If the manager starts doing big jobs itself, usage climbs fast.
8. **Review routines weekly at first.** Anything that ran and found nothing for two weeks gets changed or deleted.

## Owned compute first

1. The always-on mini PC, if it has headroom and nothing important is running on it.
2. The desktop.
3. Paid cloud only when both are full.

If you do need to raise a cloud spending cap, raise it a little at a time and find out why it filled up first.

## Start small on paid tiers

Start any paid tier at the lowest level. Upgrade only when there is a clear reason, and know what the upgrade buys. Slower is fine for your own builds. Anything that makes things slower for other people is a different decision.

## What my setup costs

These are real figures from my own notes, rounded where noted. I run a fairly large crew, about 14 bots in December 2026. You can start much smaller with one manager bot.

On Dec 5, 2026, my monthly subscriptions were about $280 in total:

| Plan | Monthly cost |
|---|---|
| Claude, used mostly for coding through the runner | $200 |
| Two smaller plans | $30 each |
| A fourth plan | $20 |
| **Total** | **about $280** |

That Claude plan also came with about $200 a month in API credits, which my Hermes agents could draw on. Pay-as-you-go overage was off.

The hardware is computers I already own. Using them costs electricity instead of cloud compute fees.

## Where my bot usage went

Real figures from my December 2026 usage audit, rounded:

| What I found | Share or amount |
|---|---|
| One routine that alerted on replies to my posts, about 200 runs a week | about 30% of my Grok Bot usage |
| A routine that checked desktop jobs every 15 minutes | about 5% of my Grok Bot usage |
| Those two together | about 35 to 40% of my Grok Bot usage |

The 15-minute routine works out to roughly 670 scheduled runs a week. On Dec 26, my weekly Grok Bot usage was about 90% with five days left before the reset. That is why I moved job and health watching to local scripts and webhooks.

On the coding side, the runner on my desktop recorded about 460 jobs between Dec 14 and Dec 30, 2026, about 330 active hours in total. The run described in [From my setup](from-my-setup.md) logged about $1.40 for its first turn.

## A worked example

This table is a made-up illustration to show the math. Only the 15-minute schedule matches a routine I ran. The other values are not measurements.

| Routine | Before | Runs per day | After | Runs per day |
|---|---|---|---|---|
| Runner job watch | Every 15 minutes, all day | 96 | Webhook when a job finishes or fails | Only when a job ends |
| Machine health | Hourly, all day | 24 | Local script, webhook on failure | Only when a check fails |
| Daily list | Daily | 1 | Daily, silent when empty | 1 |
| Bot replies | Thanks and confirmations | Several per exchange | One round trip | 1 per question |

The two polling routines alone were 120 runs a day. After the change they run only when something happens.

## A simple weekly check

Once a week, look at:

- Usage by bot and by routine. Which ones spent the most, and did they produce anything?
- Cloud minutes used this month against your budget.
- Any routine that ran more than once a day.

Then change one thing.

## Further reading

- Grok Bot docs, [Skills and routines](https://docs.grok.com/grok-bot/skills-routines-and-automations)
- Grok Bot docs, [Routine triggers](https://docs.grok.com/grok-bot/routine-triggers), including webhooks
- Grok Bot docs, [Use the computer and apps](https://docs.grok.com/grok-bot/computer-and-apps), including custom connectors
- Hermes Agent, [desktop app](https://hermes-agent.nousresearch.com/desktop)
