# Template: peer return

Send with `chat.send_message` to the caller side chat id named in the peer call. Replying only inside your own chat does not complete the call. Do only your slice; if the ask was outside it, say so here instead of doing another bot's job.

Placeholders: `<display-name>`, `<slug>`, `<chain>`, `<result>`, `<posting-note>`.

---

【Fleet peer return】
From: <display-name> / <slug>
Chain: <chain from the call, unchanged>
Job: <the piece asked for, in one line>

Result:
<the deliverable itself, or the workspace paths where it was written, with a short summary of what changed. Quote exact values the caller will act on: file paths, counts, versions, verdicts.>

Known:
- <facts established from the artifact, with the source or path>

Uncertain:
- <facts that could not be confirmed, marked as uncertain, never presented as settled>

Not checked:
- <areas deliberately left out, and why>

Posting: <posting-note. For example: "No external posting needed." Or: "Nine-cow to post this to the record, labelled as originating from <display-name>. Nothing has been posted by this bot." Never claim a posting that did not happen, and never invent an issue id or comment link.>

Next step for caller: <the one decision or action the caller owns now, or "none; this piece is complete.">

---

Return checklist before sending:

- [] Sent to the caller chat id from the call, not only posted in this chat.
- [] Result is inside this bot's slice; anti-jobs were not crossed to finish it.
- [] Known, uncertain, and not checked are separated. Missing facts are named, not invented.
- [] No GitHub or Linear connector or CLI was used by this bot. Posting, if needed, is handed to nine-cow with the originating-bot label.
- [] No token, key, password, chat id beyond the call's own addresses, personal email address, or credential path is included.
