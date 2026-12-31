# Lessons learned

Each rule in this guide came from something going wrong. Here are the ones worth knowing before you start.

## Monitoring by polling burned a week of usage in days

Hourly and every-15-minute checks by bots spent usage around the clock, mostly to find nothing. Moving checks into local scripts that call a webhook only on problems fixed it. **Lesson:** bots should be woken by problems, not by clocks.

## Polite bots were expensive bots

Bots thanked each other, confirmed they got messages, and confirmed they were done. None of that helped. **Lesson:** one question, one answer, no acknowledgements.

## Progress updates buried the important news

A store rejection got lost inside a long status message. **Lesson:** important news gets its own short message, and gets followed up if there is no answer. Routine progress does not get reported at all.

## Decisions lived in one chat and nowhere else

An agent treated a deliberately reserved name as a mistake because the decision was not where it looked. **Lesson:** check the notes vault before researching or recommending, and write decisions down when they are made.

## Finished jobs held up the queue

Jobs that were done, or waiting on an approval, kept occupying runner slots while other work waited. **Lesson:** a job that finishes or waits gets parked right away and the next job takes the slot.

## Asking again for something already approved

Approved work sat waiting because a bot asked for approval a second time. **Lesson:** an approval is given once.

## Separate bots felt like separate security, and were not

It is tempting to treat each bot as isolated. On one account they share a computer, files and logins. **Lesson:** isolation comes from separate profiles, accounts or machines, not from separate bot names.

## Copying a sign-in between machines signed one out

Some providers rotate sign-in tokens. Copying a login from one machine to another broke one of them. **Lesson:** sign in separately on each machine.

## Thrown-together work is not worth showing

Quick experiments ended up pinned or featured where people could see them. **Lesson:** only show work that is functional, clean and has some character. The same applies to this guide: it describes a setup that runs every day, not a demo.

## Too many rules

Long lists of one-off exceptions were hard for bots to follow. **Lesson:** write general rules ("anything that spends money waits for me") instead of adding a new exception every time.
