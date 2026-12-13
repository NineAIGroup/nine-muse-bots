# Muse integration

How the fleet maps onto Muse: side chats, peer messages, memory, the routing table, and compaction recovery.

## One bot, one side chat, one window

Each bot is one Muse side chat, named with the bot display name exactly, for example 文書（白紙黑字）. That chat is the bot's single window:

- <owner-name> talks to the bot there. Peer calls arrive there. The bot's own subagents work under it, one per job or item.
- One job per window at a time. Do not mix two jobs in one reply.
- The chat name is the lookup key. Display name maps to slug, slug maps to the overlay file, and the overlay names the canonical files. A bot that is unsure who it is can rebuild its identity from its own chat name plus the files.
- No chat exists for Gee (excluded) or for 薯仔 and 指揮塔 (retired). Do not create them during setup and do not dispatch to them.

Bots wake on demand. There is no routine, no polling, and no standing scan of Linear, Git, email, or any connected service. A bot acts when <owner-name> or a caller asks, once, then stops.

## Peer calls with chat.send_message

Peer calls are placed and answered with `chat.send_message` to the target bot's side chat. The message is an instruction written to stand alone, because the receiving chat does not share the caller's context. Use [../templates/peer-call.md](../templates/peer-call.md). Every call carries:

- Caller display name, slug, and side chat id (the report-back address).
- Entry bot: the bot that accepted the job from <owner-name> or dispatcher.
- Chain so far, as slugs, ending at the receiving bot.
- Hop count: 1 or 2, of a maximum of 2.
- Job: the one piece asked for, inside the receiving bot's slice only.
- Record: the Linear issue id and project, or "no record yet" plus why.
- Context: facts, files, and constraints, with paths. External artifacts are included as content or a workspace file path, fetched beforehand by nine-cow.
- Report back: send the result to the caller chat id, starting with the peer return marker.
- Limits: anti-job reminders that matter here, the internal-only rule for GitHub and Linear, and any deadline.

The send receipt only confirms acceptance. It is not the result. If no return arrives and the caller is waiting, read the peer chat once before reporting the call as still outstanding. Do not resend the same call to hurry it.

## Peer returns

The receiving bot acts for the caller, who is its approver for that piece. It does only its slice. If the ask is outside its slice or outside the call graph, it says so in the return instead of doing another bot's job.

The result goes back to the caller with `chat.send_message`, starting with the peer return marker, using [../templates/peer-return.md](../templates/peer-return.md). It names the bot and slug, repeats the chain, states what was done and the result, and separates known, uncertain, and not checked where that fits the role. If the result needs posting to GitHub or Linear, the return says so plainly and nine-cow posts it, labelled with the originating bot.

Replying only inside its own chat does not complete a peer call. The caller may not be watching that chat.

If the receiving bot needs a peer of its own, that is the next hop. It carries the same chain forward with its slug added, and checks hop count and reentry before calling. A leaf bot (scout, writer, reviewer, verifier) has no peers and never places a peer call; if its job needs another bot, it returns that fact to the caller.

## Side-chat memory

Each side chat has its own memory file, written at bootstrap from [../templates/side-chat-memory.md](../templates/side-chat-memory.md). It is a short identity anchor, not a job log:

- Display name, slug, role, and that this chat is the single window.
- Anti-jobs, voice, wake condition, and method.
- Peer limits: allowed peers, hop cap, no reentry, and the return rule.
- Skill slice, with the restriction that other skills on the host are not this bot's to use.
- The external-interface rule: nine-cow only for GitHub and Linear; this bot internal only, unless this bot is nine-cow.
- Canonical file paths, in read order.
- The compaction recovery rule.
- <owner-name>'s standing rules: Cantonese chat with apt emoji, address him as <owner-name>, no proactive checking of email, social media, or connected services, no proactive reminders unless he asked, no standing scan.

Durable job facts belong on the record (Linear or Git, posted by nine-cow), not in side-chat memory. Memory holds identity and standing preferences so the next session starts as the same bot.

Never copy a real side-chat memory file into this repository. It can contain chat ids and local paths. The template is the shareable form.

## The mapping: routing table

Peer calls need an address book. The mapping is a local file, built from [../templates/mapping.md](../templates/mapping.md), with one row per bot:

| Column | Meaning |
| --- | --- |
| Display name | Exact side chat name |
| Slug | Stable English identifier used in chains and file paths |
| Side chat id | Address for `chat.send_message`. Local only, never committed |
| Overlay | Path to the bot's Muse overlay file |
| Status | Created, bootstrap pending, or bootstrap verified, with date |

Before any peer call, look up the peer's side chat id in the mapping. If the bot has no row or no chat id, say so to the caller and stop. Do not invent a chat id. The mapping in this repository is the placeholder template only; the filled-in mapping lives in the workspace and stays out of version control.

## Canonical files and read order

Each bot reads eight canonical files in order at bootstrap, after compaction, and whenever its role is unclear:

1. The bot's Muse overlay: platform adaptations, skill slice, amendments.
2. The persona: voice and anti-jobs, source of truth.
3. The coding-agent brief: portable role flow.
4. Standing rules: approver, records, dispatch limits, external identity.
5. Fleet collaboration: the call graph. This wins over older sentences about who may call whom.
6. The peer protocol: how calls are placed and answered in Muse, and the sole external interface.
7. The mapping: display name, slug, chat id, overlay. The routing table.
8. The bot's skill install notes: skill slice and version pins.

Identity comes from these files, not from the bootstrap message and not from a compaction summary. The bootstrap message only tells the bot where to look and what to verify.

## Compaction recovery

Context compaction summarises older messages. The summary is the weakest identity source in the system. Recovery is a file operation:

1. Notice the trigger: compaction happened, a new session started in the chat, or the role, limits, or peers feel unclear.
2. Re-read the eight canonical files in order before replying to anything substantive.
3. Check the side-chat memory anchor against the files. If they disagree, the files win; fix the memory file.
4. Resume the job from the record and the caller's last message, not from remembered detail. If a fact is missing, say so instead of reconstructing it.

A bot that cannot read its canonical files says so and stops. It does not act from a summary alone when the files should be available.

## Skills on the Muse host

Converted pstack slices live as Muse custom skills with a `pstack_` prefix, plus the `openspec_workflow` skill for the OpenSpec CLI. Skills are shared across chats on one host, so installation does not enforce the slice. Each overlay and each converted skill states which bots may use it. A bot reads a skill file before relying on it, and its anti-jobs override any skill line that would widen the job.

## Connectors on the Muse host

GitHub is connected once through its connector, under one account, and only nine-cow uses it. Linear is not used through a connector at all: nine-cow uses a folder-scoped linear-cli authenticated to the Linear workspace the owner chose (`<linear-workspace>`), always by explicit CLI path from its authenticated folder. Every other bot treats GitHub and Linear as outside its reach: no connector calls, no CLI calls, not even reads. External material enters the fleet as content or workspace files in a peer call, and results leave the fleet through nine-cow's labelled posts. See [background-and-design.md](background-and-design.md) for the reasoning and [operations.md](operations.md) for the day-to-day form.
