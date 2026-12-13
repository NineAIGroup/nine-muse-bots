# Template: peer call

Send with `chat.send_message` to the receiving bot's side chat id from the local mapping. The message must stand alone: the receiving chat does not share the caller's context. Check the call graph, hop count, and reentry before sending. A call that is not an edge, would be a third hop, or would reenter goes to dispatcher for an exception first, not to the peer.

Placeholders: `<caller-display-name>`, `<caller-slug>`, `<caller-chat-id>`, `<entry-display-name>`, `<entry-slug>`, `<chain>`, `<hop>`, `<job>`, `<record>`, `<context>`, `<limits>`.

---

【Fleet peer call】
Caller: <caller-display-name> / <caller-slug>, side chat id <caller-chat-id>
Entry bot: <entry-display-name> / <entry-slug>
Chain so far: <chain, as slugs joined with arrows, ending at the receiving bot>
Hop: <hop: 1 or 2> of max 2
Job: <the one piece asked for, inside the receiving bot's slice only. Name the outcome and the artifact.>
Record: <Linear issue id and project, or "no record yet" plus why. Do not invent an issue id.>
Context: <facts, files, and constraints the receiver needs, with paths. Include external artifacts as content or a workspace file path, fetched beforehand by nine-cow. State what is known, what is assumed, and what must not change.>
Report back: send your result to the caller side chat id above with `chat.send_message`, starting with 【Fleet peer return】. State known, uncertain, and not checked where that fits your role. If the result needs posting to GitHub or Linear, say so; nine-cow posts it labelled with your bot as originator.
Limits: <anti-job reminders that matter here; internal only for GitHub and Linear, no connector or CLI use, not even reads; deadline if any; files or areas not to touch.>

---

Caller checklist before sending:

- [] This edge exists in the call graph, hop count is 1 or 2, and no bot on the chain repeats.
- [] The job is inside the receiver's slice and outside its anti-jobs.
- [] External artifacts are already fetched and included. The receiver is not asked to read GitHub or Linear.
- [] The record field is real, or says "no record yet" with the reason.
- [] Report-back address is the caller's real chat id from the local mapping, not a guess.
