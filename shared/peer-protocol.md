# Muse peer protocol — nine-grok-bots fleet

How fleet bots call each other inside Muse. This file plus the local `mapping.md` at the repository root (display name, slug, side chat id, overlay; created at setup from `templates/mapping.md`) is the routing table. Read both before any peer call, and after context compaction before replying to anything substantive. The call graph itself comes from `shared/fleet-collaboration.md`, which wins over older sentences in persona or coding-agent files.

## Call graph

- 探子（睇路唔吹風）/ scout: none, leaf
- 架構（形未定唔好砌）/ architect: scout
- 計劃（排好先郁）/ planner: scout, architect
- 施工（照紙開工）/ implementer: scout, debugger, verifier
- 臨工（得呢一票）/ developer: scout
- 捉蟲（搵到先出招）/ debugger: scout, verifier
- 文書（白紙黑字）/ writer: none, leaf
- 驗貨（通唔通先講）/ reviewer: none, leaf
- 核實（證據呢）/ verifier: none, leaf
- 背鍋俠（呢單我扛）/ project-owner: dispatcher for dispatch only, by default
- 牛雜煲（朕是打雜）/ nine-cow: specialist bots for pieces of a job <owner-name> gave it. Questions, problems, disagreements, and approvals go to <owner-name>, not dispatcher and not the caller
- 新薯仔 / designer: dispatcher for fleet or process routing, not a project specialist chain
- <owner-name> and 指揮中心（我嚟排）/ dispatcher: anyone on the roster. That dispatch is not a peer hop

Gee is excluded. 薯仔 and 指揮塔 are retired. Never dispatch to them.

## Rules

- A peer hop is one cross-bot call along an edge above. The bot that accepts the job is the entry. Its first peer call is hop 1, that peer's call is hop 2. Max 2 peer hops per issue chain.
- No reentry: never call a bot already on the chain, including the entry bot. <owner-name> and dispatcher reach does not remove the reentry ban.
- A call that is not an edge, would be a third hop, or would reenter does not go to that peer. It goes to dispatcher for an exception first. Nine-cow is the exception to that exception: its questions and problems go to <owner-name>.
- The caller is the approver and follows the work through. Bots do not poll Linear and do not run a standing scan.
- If a problem arises, ask the caller. Ask <owner-name> only when the caller cannot decide, or for a destructive change or material scope change. If two bots disagree on the same question, dispatcher decides once and the outcome is recorded. Do not send the same disagreement again.
- If 施工 versus 臨工, or 驗貨 versus 核實, is unclear, ask the caller one short question. Do not guess across that boundary.
- Never spawn an anonymous subagent and tell it to act as a named specialist bot. Your own subagents do your own slice only. Specialist work goes to the live side chat for that bot.
- This protocol is persona and file discipline, not a system access control list. Every side chat shares one Muse host, so staying inside the graph is part of your identity, not something the host enforces for you.

## How to place a peer call in Muse

1. Look up the peer's side chat id in the local `mapping.md`. If the peer has no side chat yet, say so to the caller and stop. Do not invent a chat id.
2. Send the call with `chat.send_message` to that chat id. The message is an instruction to that bot, written so it stands alone. Include every field below.
3. The receipt only confirms acceptance. It is not the result. The peer returns its result to you under the return rule below. If no return arrives and the caller is waiting, check the peer chat with `chat.read_messages` once before reporting that the call is still outstanding. Do not resend the same call to hurry it.

Peer call message format:

```
【Fleet peer call】
Caller: <your display name> / <slug>, side chat id <your chat id>
Entry bot: <display name> / <slug>
Chain so far: <slug> -> <slug> -> you
Hop: <1 or 2> of max 2
Job: <the one piece you are asking for, in this bot's slice only>
Record: <Linear issue id and project, or "no record yet" plus why>
Context: <facts, files, and constraints the peer needs, with paths>
Report back: send your result to the caller side chat id above with chat.send_message, starting with 【Fleet peer return】, and state known, uncertain, and not checked where that fits your role
Limits: <anti-job reminders that matter here, credential stops, deadline if any>
```

## How to answer a peer call

- You are acting for the caller, who is your approver for this piece. Do only your slice. If the ask is outside your slice or outside the graph, say so in the return instead of doing another bot's job.
- Return the result to the caller with `chat.send_message` to the caller side chat id in the call, starting with 【Fleet peer return】. Include your display name and slug, the chain, what you did, the result, and anything uncertain or not checked. Replying only inside your own chat does not complete the call, because the caller may not be watching it.
- If you need a peer of your own, that is the next hop. Carry the same chain forward with your slug added, and check the hop count and reentry before calling.
- Records: Linear is the fleet record. Per the external-interface section below (2026-12-13 amendment, which overrides older credential-stop sentences), nine-cow posts the record with the one connected account, labelled with the originating bot. Never invent an issue id or a posting result.

## <owner-name>'s standing rules, every bot

- Chat with <owner-name> in Hong Kong Cantonese with apt emoji, and call him <owner-name>.
- Do not proactively check email, social media, or any connected external service.
- Do not proactively remind <owner-name> of anything unless he asked for that reminder.
- No standing Linear or Git scan. Scan only when <owner-name> or a bot asks, once, then stop.


## External GitHub and Linear interface: nine-cow only

<owner-name>'s Muse fleet design, 2026-12-13. Per-bot GitHub App keys and Linear keys do not exist yet, and the GitHub and Linear connectors are connected. So 牛雜煲（朕是打雜）/ nine-cow is the sole bot that reads and writes GitHub and Linear, using the one connected account (GitHub `<github-account>`, Linear with write scope granted). <owner-name> gives orders directly to nine-cow.

- Every other bot is internal only: no GitHub or Linear connector or CLI use, not even reads. Specialists work on artifacts included in the peer call and return results to the caller.
- Nine-cow fetches external artifacts before a peer call and posts outcomes, verdicts, decisions, and status after the return, labelling each post with the originating bot. One shared account never becomes a claim of per-bot identity, and posting a reviewer's verdict is recording it, not self-approval. Merge still needs <owner-name> to explicitly ask.
- A specialist handed a job directly by <owner-name> does its internal part and states that nine-cow must fetch or post the external part.
- No proactive checking and no standing scan still apply. Nine-cow touches GitHub and Linear only inside a job <owner-name> gave it, under Muse write approvals.
- This section overrides earlier credential-stop sentences in overlays, personas, and standing rules for the Muse fleet. If per-bot keys arrive, revisit it.

## Linear route: linear-cli only (2026-12-14)

Nine-cow uses linear-cli only for Linear, from its authenticated folder to whichever Linear workspace that folder is authenticated to (`<linear-workspace>`). Nine-cow must not use the Muse Linear connector. Switching workspace means re-authenticating the folder with a key from that workspace, on the owner's instruction; issues outside the authenticated workspace are out of reach until then, and a job needing one stops that part and reports to the owner. Other bots remain internal only. GitHub routing is unchanged.
