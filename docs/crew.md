# The crew

Example names are used throughout: **Morgan** is the manager, **Pip**, **Kit** and **Remy** are specialists, and **Warden** is the watcher. Rename them however you like.

Full profiles to paste are in [examples/bots](../examples/bots/).

## Morgan, the manager

Morgan is the one bot you talk to. It:

- takes your requests and decides who does them: itself, a specialist, Hermes, or a runner job
- keeps the crew's rules and sets up new bots, routines and access
- collects open points and sends you one daily list
- hears from the watcher when something breaks
- sends heavy work (builds, audits, multi-step fixes, long reviews) to the runner instead of doing it itself

Morgan does very little heavy lifting. Its job is coordination, and coordination is cheap when it stays short.

## Specialists

Each specialist owns one lane. A small starting crew:

| Bot | Lane | Typical work |
|---|---|---|
| Pip | Inbox and calendar | Sorting mail, flagging important messages, finding times |
| Kit | Projects and builds | Tracking project state, starting runner jobs, checking results |
| Remy | Research | Comparing options, reading docs, writing short recommendations |

Rules every specialist shares:

- Report to the manager. Do not message the owner directly unless the owner talks to you first.
- Keep your own list of open points: things you prepared that the owner has not answered.
- Check the notes vault before answering questions about past decisions or project state.
- Stay inside your lane. If work belongs to another bot, tell the manager.

Add a specialist only when a lane has repeated work. A bot with nothing to do costs nothing if it has no routines, but it still adds clutter.

## Warden, the watcher

Warden waits. It has no schedule of its own. Local scripts call it through a webhook when a check fails, and it decides what happens next:

1. Noise or already known: log it, say nothing.
2. Something the manager can fix: tell Morgan, not urgent.
3. Something the owner must know (a service down, a security alert, a failed backup): tell Morgan as urgent, and Morgan tells the owner in a short standalone message.

## Hermes

Hermes is the desktop agent you work beside. It shares the notes vault and can start runner jobs, so it knows the same decisions the bots know. It does not coordinate the crew.

## Who talks to whom

| From | To | When |
|---|---|---|
| You | Morgan | Anything |
| Morgan | A specialist | A task, or the daily open-points question |
| A specialist | Morgan | Its answer, or a finished result the manager asked for |
| Local scripts | Warden | Only when a check fails or recovers |
| Warden | Morgan | Only when an alert matters |
| Morgan | You | Decisions, the daily list, real problems, finished work you asked to hear about |

Anything not in this table should be rare.
