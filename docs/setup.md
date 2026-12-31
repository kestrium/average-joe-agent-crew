# Setup

Work through these in order. Each step is useful on its own, so you can stop after any of them. Commands are examples: paths and flags can differ between versions, so check each tool's own docs if something does not match.

## 0. Before you start

- Pick the two machines: a desktop for heavy work and a small always-on machine (an old mini PC or small server).
- Put both on a private mesh network so you can reach them from your phone and laptop without opening ports.
- Decide what the crew is allowed to touch. Start narrow: one mail account, one calendar, a few project folders.

## How hosted bots reach your machines

Grok Bot runs in the cloud. The simplest way to connect it to your machines is HTTPS with authentication:

- **Runner and notes for bots:** an HTTPS address that your machine reaches out to create, such as a tunnel, or a relay. Requests need a key or sign-in. Your machine does not open an inbound port.
- **Your own access:** the Hermes web UI, the runner's approval console and remote desktop stay on your private network, behind their own sign-in.

Keep the approval console private. Bots can ask for an approval, but only you approve.

A simpler start for the notes: keep them in a private notes or storage service, or a private git repo, and connect it to Grok Bot. Before relying on it, have a bot read one note and add another. If the connection cannot do both, serve the notes MCP server instead. See the [Grok Bot docs on connecting apps](https://docs.grok.com/grok-bot/computer-and-apps).

## 1. Set up the notes vault

1. Create the notes folder. RocketBrain gives you the layout and the MCP server. A plain git repo of Markdown works to start:

```sh
mkdir -p ~/notes/brain ~/notes/projects ~/notes/inbox
cd ~/notes && git init
```

2. Add starter files from [examples/notes](../examples/notes/): `decisions.example.md` goes in `brain/`, and project notes go in `projects/`. Then commit:

```sh
git add -A && git commit -m "Start notes vault"
```

3. Keep a backup copy somewhere else, for example a private git remote.
4. Make the notes reachable by the agents that need them:
   - **Hosted bots:** serve the notes MCP server on an authenticated HTTPS address as described above, or use another private storage connection that you have tested for both reading and writing.
   - **Hermes and coding agents on your machines:** connect the notes MCP server directly, or let them read the folder.
5. Give agents read access and let them add notes, for example in `inbox/`. Let the projects specialist update project notes in `projects/`, and let the manager keep the open-points summary in `inbox/open-points.md`. Keep edits to core decision files in `brain/` for yourself.
6. Write down your first few standing rules in `brain/`: how you want answers written, what always needs your yes, and what agents should never touch.

## 2. Create the manager bot

1. In Grok Bot, create one bot to be the manager.
2. Paste the manager profile from [examples/bots/manager.md](../examples/bots/manager.md) and fill in the blanks.
3. Connect the notes vault.
4. Tell it the crew rules: it is the only bot that messages you, it checks the notes before planning, and it sends heavy work to the runner.

**Check:** ask the manager to search the notes for a word from a standing rule. Then tell it a small decision, and ask it the next day what you decided. It should find the decision in the notes.

## 3. Install the runner on the desktop

1. Install the coding agents you want to use (Claude Code, Codex or others) and sign in with your own accounts.
2. Install Rocket Runner on the desktop, following its README. Until it is published, you can skip this step and run coding agents by hand.
3. Point it at your projects folder and at the notes vault.
4. Keep the default approval gates on: pushes to main, merges, deploys, publishing, migrations, repo admin and sending.
5. Give it an authenticated HTTPS address for hosted bots, as described above.
6. In the Grok Bot desktop app, open **Connect apps** from the sidebar and choose **Add a custom connector** at the bottom. Enter a **Name**, pick **Remote HTTPS**, enter the runner's address as the **Server URL**, and choose **Add plugin** ([docs](https://docs.grok.com/grok-bot/computer-and-apps)). In Hermes, add it as an MCP server ([example](../examples/hermes/mcp-servers.example.yaml)).
7. If the runner can call a webhook when a job finishes, fails or is held, point it at the job routine in step 9.

**Check:** ask the manager: "Which repos can you see on my desktop? Start a job in one of them that reads the code and suggests three small fixes." You should get a job that runs in its own branch, and any risky action should stop for your approval.

## 4. Set up Hermes on the desktop

1. Install Hermes Desktop and sign in with the model provider you want to use.
2. Put your house rules in its persona file, `SOUL.md` in the Hermes home folder (`~/.hermes/SOUL.md` on macOS and Linux). See [examples/hermes/SOUL.md](../examples/hermes/SOUL.md).
3. Connect the notes and runner MCP servers in the Hermes config (`config.yaml` in the same folder). See [examples/hermes/mcp-servers.example.yaml](../examples/hermes/mcp-servers.example.yaml).
4. Set the default working folder to your projects folder.
5. If you sign in to the same provider on two machines, sign in separately on each. Some providers rotate sign-in tokens, and copying one machine's login can sign the other out.
6. For remote use from your phone, serve the Hermes web UI over your private network only, behind its own sign-in.

**Check:** ask Hermes to search the notes vault and, if you installed it, to list the runner's repos.

## 5. Add specialists, one at a time

Add a specialist only when a lane has real, repeated work. Two or three is plenty to start.

1. Create the bot and paste a specialist profile from [examples/bots](../examples/bots/).
2. Tell it which lane it owns and what it may touch. Remember that lane limits are instructions, not enforcement.
3. Tell it to report to the manager, keep its own open-points list, and not message you directly.
4. Give standby bots no routines at all until they have work.

## 6. Set up the watcher

1. Create one watcher bot and paste the profile from [examples/bots/watcher.md](../examples/bots/watcher.md). Connect the notes vault so it can log alerts.
2. Ask it for a routine with a webhook trigger, using the prompt in [examples/routines/watcher-alert.md](../examples/routines/watcher-alert.md). Open the routine and copy the webhook URL and key from its **Webhook** section ([docs](https://docs.grok.com/grok-bot/routine-triggers)).
3. Put the local check script on the desktop, and on the mini PC a copy that also checks the desktop answers (see [examples/watchers](../examples/watchers/)).
4. Store the webhook URL and key in a `check.env` file next to each script, readable only by your user, not in the repo.
5. Schedule the script every 15 minutes.
6. Break something harmless on purpose. Either set `CHECK_RUNNER=1` and stop the runner, or temporarily change `-lt 10` to `-lt 101` in the disk check so it always counts as low. Confirm exactly one alert arrives. Undo it and confirm one recovery.

## 7. Turn on the daily open-points rollup

1. Give each specialist a place to keep its open points: its own notes, plus a backup file in a shared folder.
2. Create the manager's collection routine about 30 minutes before you want the list. See [examples/routines/open-points-collect.md](../examples/routines/open-points-collect.md).
3. Create the manager's send routine for the time you want the list. See [examples/routines/open-points-send.md](../examples/routines/open-points-send.md).
4. Run both once by hand and check that each specialist answered exactly once and that you got one short list.

## 8. Write down the approval rules

Put the rules from [Approvals and safety](approvals-and-safety.md) in the notes vault and in each bot profile. The short version: money, sending or posting as you, deleting, and production changes wait for your yes.

## 9. Add the job and cleanup routines

1. If you installed the runner, create the job routine on the manager. See [examples/routines/job-needs-approval.md](../examples/routines/job-needs-approval.md).
2. Create the weekly cleanup routine on the manager. See [examples/routines/weekly-cleanup.md](../examples/routines/weekly-cleanup.md).

## 10. Review after a week

- Which routines ran and found nothing? Make them less frequent, switch them to an event, or delete them.
- Did any bot message you directly? Fix its profile.
- Did any decision get lost? Make sure it was written to the notes vault.
- Did anything risky happen without your yes? Tighten the gates.
