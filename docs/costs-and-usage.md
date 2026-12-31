# Costs and usage

Prices change, so this page talks about where cost comes from and how to control it, not exact numbers. Check current pricing for each service before you commit.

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

## A worked example

These are made-up numbers to show the math, not measurements.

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

- Grok Bot docs, [Skills and routines](https://docs.x.ai/grok-bot/skills-routines-and-automations)
- Grok Bot docs, [Routine triggers](https://docs.grok.com/grok-bot/routine-triggers), including webhooks
- Hermes Agent, [desktop app](https://hermes-agent.nousresearch.com/desktop)
