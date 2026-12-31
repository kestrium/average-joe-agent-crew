# Setup

Work through these in order. Each step is useful on its own, so you can stop after any of them.

## 0. Before you start

- Pick the two machines: a desktop for heavy work and a small always-on machine (an old mini PC or small server).
- Put both on a private mesh network so you can reach them from your phone and laptop without opening ports.
- Decide what the crew is allowed to touch. Start narrow: one mail account, one calendar, a few project folders.

## 1. Set up the notes vault

1. Create the RocketBrain notes folder, or a plain git repo of Markdown if you are starting simple. A good first layout:

```
notes/
  brain/          decisions, preferences, lessons
  projects/       one file per project: state, next step, links
  inbox/          quick notes to file later
```

2. Put it on the always-on machine and keep it in git, so there is history and a backup.
3. Expose it over MCP so agents can search, read, list and add notes. RocketBrain ships that server. Give agents read access by default and let them add notes, but keep edits to core decision files for you.
4. Write down your first few standing rules in `brain/`: how you want answers written, what always needs your yes, and what agents should never touch.

See [examples/notes](../examples/notes/) for starter files.

## 2. Install the runner on the desktop

1. Install Rocket Runner on the desktop, next to the coding agents you already use (Claude Code, Codex or others), signed in with your own accounts.
2. Point it at your projects folder and at the notes vault.
3. Keep the default approval gates on: pushes to main, merges, deploys, publishing, migrations, repo admin and sending.
4. Connect it to Grok Bot as a custom connector, and to Hermes as an MCP server.
5. Test with a harmless job: "list the repos you can see and suggest three small fixes in one of them."

## 3. Set up Hermes on the desktop

1. Install Hermes Desktop and sign in with the model provider you want to use.
2. Give it your house rules in its persona file. See [examples/hermes/SOUL.md](../examples/hermes/SOUL.md).
3. Connect the RocketBrain and Rocket Runner MCP servers.
4. Set the default working folder to your projects folder.
5. If you sign in to the same provider on two machines, sign in separately on each. Some providers rotate sign-in tokens, and copying one machine's login can sign the other out.
6. For remote use from your phone, serve the Hermes web UI over your private network only, behind its own sign-in.

## 4. Create the manager bot

1. In Grok Bot, create one bot to be the manager.
2. Paste the manager profile from [examples/bots/manager.md](../examples/bots/manager.md) and fill in the blanks.
3. Connect the notes vault and the runner.
4. Tell it the crew rules: it is the only bot that messages you, it checks the notes before planning, and it sends heavy work to the runner.

## 5. Add specialists, one at a time

Add a specialist only when a lane has real, repeated work. Two or three is plenty to start.

1. Create the bot and paste a specialist profile from [examples/bots](../examples/bots/).
2. Give it only the access its lane needs.
3. Tell it to report to the manager, keep its own open-points list, and not message you directly.
4. Give standby bots no routines at all until they have work.

## 6. Set up the watcher

1. Create one watcher bot.
2. Put the local check scripts on your machines. See [examples/watchers](../examples/watchers/).
3. Create a webhook-triggered routine on the watcher that runs only when a script reports a problem. See [examples/routines/watcher-alert.md](../examples/routines/watcher-alert.md).
4. Give each script the webhook URL and its secret, stored outside the repo.
5. Break something harmless on purpose (stop a test service) and confirm exactly one alert arrives.

## 7. Turn on the daily open-points rollup

1. Give each specialist a place to keep its open points: its own notes, plus a backup file in a shared folder.
2. Create the manager's collection routine about 30 minutes before you want the list. See [examples/routines/open-points-collect.md](../examples/routines/open-points-collect.md).
3. Create the manager's send routine for the time you want the list. See [examples/routines/open-points-send.md](../examples/routines/open-points-send.md).
4. Run both once by hand and check that each specialist answered exactly once and that you got one short list.

## 8. Write down the approval rules

Put the rules from [Approvals and safety](approvals-and-safety.md) in the notes vault and in each bot profile. The short version: money, sending or posting as you, deleting, and production changes wait for your yes.

## 9. Review after a week

- Which routines ran and found nothing? Make them less frequent, switch them to an event, or delete them.
- Did any bot message you directly? Fix its profile.
- Did any decision get lost? Make sure it was written to the notes vault.
- Did anything risky happen without your yes? Tighten the gates.
