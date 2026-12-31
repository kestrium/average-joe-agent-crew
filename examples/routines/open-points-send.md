# Routine: open-points send

- Owner: Morgan
- When: daily, at the time you want the list (for example 12:00 PM)
- Sends to you: only if at least one item is open

## Prompt

```
Send me today's open points.

Read the open-points summary note written by the collect routine. Check its date. If it is not from today, the collection did not run: collect the open points yourself, one question per specialist, before sending.
The specialists' answers to Morgan are the source. Shared files are only a backup if an answer is missing.

Remove anything I already answered.

If there is at least one open item, send me one short list, one line per item, grouped by area if there are more than five.
If nothing is open, send nothing.

Do not add progress updates, summaries of finished work, or questions that are not open points.
```
