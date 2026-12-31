# The Average Joe Agent Crew

How one regular person with a couple of computers they already own runs a small crew of AI agents: a Hermes agent for hands-on work, a manager bot and a few specialist bots in Grok Bot, one watcher, and two shared pieces underneath, a notes vault the agents all read and a runner that drives coding agents on another machine.

This is a guide, not a product. Nothing here installs itself. It is the pattern I run day to day, written down with the names, machines and accounts swapped for generic ones, plus the example configs and routine prompts that make it work. [From my setup](docs/from-my-setup.md) shows redacted records from it.

Companion repos:

- [RocketBrain](https://github.com/kestrium/rocketbrain-template): the shared memory. A folder of Markdown notes plus a small MCP server so every agent can search it, read it and add to it.
- [Rocket Runner](https://github.com/kestrium/rocket-runner): the desktop runner. Lets a bot start and steer coding agents (Claude Code, Codex and others) on one of your own machines, with approval gates on anything risky.

> **TODO:** The companion links above need a final check once those two repos are published. See [docs/companions.md](docs/companions.md) for the exact lines to update.

## The problem

One chat assistant is great until you ask it to do ten things. Then it forgets what it decided last week, it burns usage checking things that never change, and you end up as the router: copying status from one chat into another and asking "is anything waiting on me?"

The fix that worked for me was not a smarter model. It was a shape:

1. **One bot talks to me.** A manager bot takes my requests, hands work out, and brings back one answer.
2. **Specialists own lanes.** Each specialist bot has one area and keeps its own list of what is waiting on me.
3. **One watcher, and it stays quiet.** Health checks run as plain scripts on my own machines and only wake a bot when something is wrong.
4. **Memory lives outside the chats.** Decisions, project state and lessons go in a notes vault every agent can reach.
5. **Heavy work runs on machines I own.** Coding agents run on my desktop through the runner, not on paid cloud minutes.
6. **Anything irreversible waits for me.** Money, sending or posting as me, deleting, and production changes need my yes.

## How it fits together

```mermaid
flowchart TB
  Me([You, from phone or laptop])

  subgraph gb [Grok Bot]
    M[Manager bot]
    S1[Specialist: inbox and calendar]
    S2[Specialist: projects and builds]
    S3[Specialist: research]
    W[Watcher bot]
    R1[[Daily open-points rollup]]
  end

  subgraph desk [Your desktop]
    H[Hermes agent]
    RR[Rocket Runner]
    AP{Held for approval}
    CA1[Claude Code job]
    CA2[Codex job]
  end

  subgraph mini [Your always-on mini PC]
    RB[(RocketBrain notes vault)]
  end
  LC[Local health checks on the desktop and mini PC]

  Me <--> M
  M -- one question, one answer --> S1 & S2 & S3
  S1 & S2 & S3 -. open points .-> R1
  R1 --> M
  LC -- webhook, only on a problem --> W
  W -- only when it matters --> M
  W -. log alerts .-> RB
  Me <-. at the desk .-> H
  M -- start or steer a job --> RR
  H -- start or steer a job --> RR
  RR --> CA1 & CA2
  CA1 & CA2 -. risky action .-> AP
  AP -- approve or deny --> Me
  M & S1 & S2 & S3 & H & CA1 & CA2 <-- read and add notes --> RB
```

The arrows matter more than the boxes. Specialists never message you directly, bots never chat back and forth for fun, and the watcher only speaks when a check fails.

## The 30-minute version

If you want to try the shape before building all of it:

1. Create one manager bot in Grok Bot and give it the [manager profile](examples/bots/manager.md). Delete the lines about specialists, Warden, Hermes and the runner for now.
2. Choose a private place for Markdown notes that the bot can both read and write, such as a folder in the shared workspace on the bots' cloud computer, or a private notes or storage service you connect. Write one file of standing rules: how you want answers written, and what always needs your yes.
3. Tell the manager to check those notes before planning and to write decisions there. Ask it to read the rules and add a test note, and confirm that both work.
4. Add one daily routine that asks the manager to list what is waiting on you, and to send nothing if nothing is.

That alone fixes lost decisions and the "is anything waiting on me?" problem. Add specialists, the watcher, Hermes and the runner when you feel the need for them.

## What you need

| Piece | What it is | Notes |
|---|---|---|
| Grok Bot | Hosted bots with chat, routines, event triggers and bot-to-bot messages | The manager, specialists and watcher live here |
| Hermes | Open-source agent from Nous Research, as a desktop app or CLI | Your hands-on agent on the desktop, with its own memory and skills |
| RocketBrain | A folder of Markdown notes, reachable over MCP | Can start as a plain git repo of notes |
| Rocket Runner | A small server on your desktop that runs coding agent jobs | Approval gates on pushes, merges, deploys and migrations |
| Two machines | A desktop that does the heavy work, and a small always-on machine | A laptop plus an old mini PC is enough |
| A private network | A mesh VPN between your devices | So you can reach your machines remotely without opening a port to the internet |

You can start with less. The manager bot plus a notes folder already gets you most of the benefit.

## Start here

0. [The 30-minute version](#the-30-minute-version): the smallest setup that is still useful.
1. [Architecture](docs/architecture.md): the roles, what each one owns, and why the crew is shaped this way.
2. [Setup](docs/setup.md): step by step, from an empty account to the daily rollup.
3. [The crew](docs/crew.md): example bot profiles you can paste and adapt.
4. [Routines](docs/routines.md): the routine prompts, and how to keep them cheap.
5. [Bot messaging](docs/messaging.md): the one-round-trip rule.
6. [Watching and alerts](docs/watching.md): one watcher, local checks, quiet by default.
7. [Approvals and safety](docs/approvals-and-safety.md): what always waits for you.
8. [Costs and usage](docs/costs-and-usage.md): where usage goes and how to keep it down.
9. [Lessons learned](docs/lessons-learned.md): the mistakes behind these rules.
10. [From my setup](docs/from-my-setup.md): redacted health check and job records.

## A day with the crew

- **Morning.** Local scripts on the desktop and the mini PC have been checking disk, services and whether each machine answers all night. Nothing failed, so no bot was woken and nothing reached you.
- **Late morning.** The manager bot asks each specialist once: "anything waiting on the owner?" Each answers once with a short list or "none".
- **Noon.** The manager sends you one list, one line per item. If nothing is open, it sends nothing.
- **Afternoon.** You ask the manager to fix a bug in a side project. It starts a runner job on the desktop. The coding agent works in its own branch, and when it wants to merge, the runner holds it for your approval.
- **Evening.** A decision you made in chat gets written to the notes vault, so tomorrow Hermes, the manager and the coding agents all know it.

## License

MIT. See [LICENSE](LICENSE).
