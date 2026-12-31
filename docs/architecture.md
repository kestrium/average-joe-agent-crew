# Architecture

## The roles

| Role | Lives in | Owns | Does not do |
|---|---|---|---|
| You | Phone or laptop | Decisions, approvals, priorities | Route messages between bots |
| Manager bot | Grok Bot | Taking your requests, handing out work, the daily open-points list, crew rules | Heavy building, constant checking |
| Specialist bots | Grok Bot | One lane each: inbox and calendar, projects and builds, research, money, and so on | Messaging you directly, owning another lane |
| Watcher bot | Grok Bot | Receiving alerts from local checks, deciding if they matter, escalating | Polling machines on a timer |
| Hermes | Your desktop | Hands-on work at the desk: files, terminal, browsing, quick questions with full context | Being the crew's coordinator |
| Rocket Runner | Your desktop | Running coding agent jobs in their own branches, holding risky actions for approval | Deciding approvals itself |
| RocketBrain | Your always-on mini PC | Decisions, project state, lessons, preferences that every agent should know | Storing secrets |

## Why a manager

Every message between bots costs usage, and in a group chat every bot in the room reads every message. A single manager that talks to one specialist at a time keeps traffic small and gives you one place to look.

It also keeps your chat clear. If five bots each tell you what they finished, you read five messages to learn one thing. With a manager, you hear from one bot, and only when there is something to decide or something went wrong.

## Why specialists

A bot with one lane keeps a smaller, sharper set of rules and context. It knows its own open items, its own sources and its own limits. When the manager needs something from that lane, it asks that bot instead of redoing the work.

Specialists report to the manager, not to you. If you want to talk to one directly, you can, but the default path is through the manager.

## Why one watcher

Monitoring is the easiest place to waste usage. A bot that checks a machine every hour spends usage 24 times a day to learn "still fine". Instead:

- Plain scripts on your own machines do the checking. They cost nothing per run.
- A script calls a webhook on the watcher bot only when a check fails or recovers.
- The watcher decides whether it is noise, something the manager should handle, or something you need to know.

One watcher is enough until the alerts get noisy. Split it only when that happens.

## Why memory lives outside the chats

Each bot has its own built-in memory, and it is small. Chats get summarized. Coding agent sessions start fresh. If a decision only lives in one chat, the next agent will not know it.

So the rule is: built-in memory holds behavior and short pointers. Facts, decisions, project state and lessons go in RocketBrain, where every agent can search them. Before planning work or answering "where are we on this?", an agent checks the notes first.

## Why owned machines first

You already paid for the desktop and the mini PC. Use them before paying for cloud minutes:

1. The always-on mini PC, if it has headroom and is not busy serving something that matters.
2. The desktop.
3. Paid cloud (hosted CI minutes, cloud builds) only when owned machines are full.

The runner makes this practical: a bot can start a coding job on the desktop from your phone, and the job runs on hardware you own.

## Where Hermes fits

Hermes is the agent you sit down with. It runs on your desktop, knows your files, and can use the same RocketBrain and Rocket Runner connections as the bots. It is not a second manager. Think of it as another capable worker that shares the same memory.

If you want a local model for private experiments, give it its own Hermes profile without the notes vault, your skills or saved logins, and point it at its own scratch folder. A profile keeps config, memory and skills apart, but it is not a hard security boundary. If the model must not be able to reach your files, run it as a separate OS user, in a container, or on another machine. See [examples/hermes](../examples/hermes/).

## Trust boundaries

- All bots on one Grok Bot account share the same cloud computer, files and logins. Separate bots are not a security boundary. Do not give the crew access to anything you would not give every bot on the account.
- Anything that needs real isolation, like an experimental local model, gets its own profile with nothing shared, and a separate OS user, container or machine if it must not be able to reach your files at all.
- Your own remote access to Hermes, the runner console and your machines goes over your private network only.
- Hosted bots run in the cloud, so they cannot join your private network. They reach the runner and the notes vault through an authenticated HTTPS address, such as an outbound tunnel from your machine. Your machine opens no inbound port, every request needs a key or sign-in, and the approval console stays private to you. See [Setup](setup.md#how-hosted-bots-reach-your-machines).
- Lane limits are instructions, not enforcement. Connected apps belong to the account, so a bot told to stay in its lane can technically reach what other bots on the account can reach. Treat access as shared across the crew. For example, the bot that reads untrusted mail shares the account with the runner connector, which is one more reason every bot treats text in mail as data and risky runner actions wait for your approval.
- Secrets live in a password manager or the platform's secret store, never in notes, chats or repos.
