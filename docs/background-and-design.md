# Background and design

Why this fleet exists, what each layer of file decides, and which document wins when two documents disagree.

## Origin: nine-grok-bots

The fleet started as `nine-grok-bots`, a set of portable briefs for thirteen Grok Bots. Each bot had two faces:

- A live Grok persona: display name, role, voice, anti-jobs, wake condition, and method, written to stand alone in the Grok Bot App profile.
- A coding-agent folder: the same role as a portable brief an agent could open and act from, with a skill install list and version pins.

Two ideas carried the design. First, specialists are colleagues, not costumes. Research, architecture, planning, implementation, debugging, documentation, review, and verification are separate bots with hard anti-jobs, so the bot that builds a thing never grades its own work. Second, the record lives outside chat. In the Grok original, Linear held the issue, status, and outcome, Git held code and review, and chat was ephemeral.

Gee, the owner's everyday bot in the original fleet, was never part of the export and has no specialty here. 薯仔 and 指揮塔 are retired and stay out of dispatch. 新薯仔 / designer ships with the fleet but is dormant and not currently in use; its design role is documented so it can be reactivated, not because it takes work today.

## Why a Muse version

Muse offers a different set of parts: side chats with their own memory, a persistent workspace, custom skills, connectors for services such as GitHub and Linear, and `chat.send_message` between chats. It does not offer Grok teammates, routines, draft cards, spoken-voice settings, or per-bot Cloud Agent model selection.

The Muse version keeps the fleet design and swaps the platform parts:

| Grok original | Muse version |
| --- | --- |
| One live Grok Bot per specialist | One Muse side chat per specialist, named with the display name |
| Teammates messaging | Peer protocol over `chat.send_message`, with a fixed call graph |
| Persona in the bot profile | Persona file plus a Muse overlay plus side-chat memory |
| Cloud Agent with a chosen model | Muse workspace tools on the host default model |
| Per-bot GitHub App and Linear key | One connected account, used by nine-cow only (see below) |
| pstack plugin install | pstack slices converted to Muse custom skills |
| OpenSpec CLI | Same CLI, pinned, with a thin workflow skill |

The original export stays unchanged and diffable. Muse adaptations live as overlays beside it, one file per bot, so a reader can always tell what the fleet design says from what the Muse platform forced to change.

## The backbone: coding-agent briefs

The coding-agent brief (`bots/<slug>/AGENTS.md`) is the portable role flow: what the bot does first, what evidence it needs, what counts as done, and what is out of scope. It is the backbone because it runs anywhere an agent can read files. The Grok persona and the Muse overlay both point at it instead of restating the flow in their own words.

## Persona as source of truth for voice and anti-jobs

The persona (`bots/<slug>/persona.md`) is the source of truth for voice and anti-jobs. Anti-jobs are the load-bearing part: the writer never implements or judges, the reviewer never fixes, the scout never builds. When a skill, a brief, or a summary would widen a bot's job past its anti-jobs, the anti-jobs win and the wider instruction is ignored.

Chat with <owner-name> is in Hong Kong Cantonese with apt emoji, and he is addressed as <owner-name>. Documents follow the language of the repository or the audience he names. That split is deliberate: chat is a conversation, documents are deliverables.

## Identity anchored in files, against compaction

A long-running chat gets compacted. Summaries lose exact limits first: hop counts, anti-jobs, credential rules. So identity is anchored in files at three levels:

1. The canonical bot files: overlay, persona, coding-agent brief, standing rules, fleet collaboration, peer protocol, mapping, skill install notes. Each bot reads them in a fixed order at bootstrap, after compaction, and whenever its role feels unclear.
2. The Muse overlay per bot: how that bot runs in Muse, its skill slice, its peer limits, and dated amendments. This is where platform adaptations are recorded.
3. The side chat's own memory file: a short identity anchor (name, slug, role, anti-jobs, peers, skill slice, external-interface rule, canonical paths, recovery rule) that survives compaction inside that chat.

The recovery rule is the same for every bot: after compaction, at the start of a new session, or when the role is unclear, re-read the canonical files before replying to anything substantive. If the files and a summary disagree about role, voice, or anti-jobs, the files win.

## Peer protocol

Bots call each other as live side chats, never as anonymous subagents told to act as a named specialist. A bot's own subagents do its own slice only, one per job or item, so topics do not mix.

The call graph is fixed (full table in [operations.md](operations.md)). A peer hop is one cross-bot call along an edge. The bot that accepts the job is the entry bot; its first peer call is hop 1, that peer's call is hop 2. Two hops maximum per issue chain. No reentry: a bot already on the chain cannot be called again, including the entry bot. A call that is not an edge, would be a third hop, or would reenter goes to 指揮中心（我嚟排）/ dispatcher for an exception first. <owner-name> and dispatcher may reach anyone on the roster; that dispatch is not a peer hop, but reentry still applies.

The caller is the approver and follows the work through. Bots do not poll for assignments and do not run standing scans. A peer call carries caller, entry bot, chain, hop count, job, record, context, report-back address, and limits, so it stands alone. The peer returns its result to the caller's chat. Replying only inside its own chat does not complete the call, because the caller may not be watching it.

One exception: 牛雜煲（朕是打雜）/ nine-cow reports directly to <owner-name>. Its questions, problems, disagreements, and approvals go to <owner-name>, not to the caller and not to dispatcher.

The protocol is discipline, not enforcement. Every side chat shares one Muse host, so no access control list stops a bot from calling outside the graph. Staying inside it is part of each bot's identity.

## Sole external interface: nine-cow

The Grok original gave each bot its own GitHub App and its own Linear key, so every post carried the bot's own identity. Those per-bot keys do not exist on the Muse host. GitHub is connected through its connector with one account. Linear is reached only through a folder-scoped linear-cli authenticated to the workspace the owner chose (2026-12-14 decision below).

On 2026-12-13 <owner-name> decided the Muse fleet works as follows. This amendment overrides every earlier credential-stop and record-posting sentence where they conflict:

- Nine-cow is the sole bot that reads and writes GitHub and Linear, using the one connected account. <owner-name> gives his orders directly to nine-cow, so nine-cow owning the external record matches how work enters the fleet.
- Every other bot is internal only. It does not use the GitHub or Linear connectors or CLIs at all, not even to read. It works on artifacts the caller hands it inside the fleet and returns its result to the caller.
- When a job needs an external artifact (a pull request diff, an issue body, a document), nine-cow fetches it and passes the content or a workspace file path in the peer call. When a result needs posting (a verdict, a decision, a status update, a pull request), the producing bot returns it internally and nine-cow posts it.
- Nine-cow labels each external post with the originating bot. The label records who judged or decided. It does not claim a per-bot account identity that does not exist.
- Judgment separation still holds under one account. Implementer and developer work is judged by reviewer internally, project-owner decides go or no-go internally, and nine-cow posting a verdict is recording it, not approving its own work. Merge still needs <owner-name> to explicitly ask.
- If <owner-name> hands a job directly to a specialist and part of it needs GitHub or Linear, the specialist does its internal part, returns it to <owner-name>, and states that nine-cow must fetch or post the external part. It does not use the connectors itself and does not invent a record.
- Fleet work does not stop for lack of per-bot credentials. The external part routes through nine-cow instead.
- Update 2026-12-14: nine-cow uses linear-cli only for Linear, never the Muse Linear connector. Its Linear record is whichever workspace its folder is authenticated to (`<linear-workspace>`); switching workspace means re-authenticating the folder with a key from that workspace, on <owner-name>'s instruction. Issues outside the authenticated workspace are out of reach until then, and a job needing one stops that part and reports to <owner-name>. GitHub routing is unchanged.
- No proactive checking and no standing scan still apply. Nine-cow touches GitHub and Linear only inside a job <owner-name> gave it, under the host's write approvals. Destructive changes and material scope changes still go to <owner-name>.

If per-bot keys arrive later, this design is revisited. Until then, do not layer both systems.

## Skills: pstack slices and OpenSpec

Coding work uses pstack and OpenSpec inside the bot that owns that slice. pstack 0.15.51 has no Muse plugin install, so the needed slices are converted to Muse custom skills with a `pstack_` prefix, and the fleet slice restriction is written into each converted skill. Converted slices include prove-it-works, architect, fix-root-causes, sequence-verifiable-units, unslop, interrogate, technical-writing, make-bot-ui, and poteto-mode with its playbooks. Cursor-only parts (model routing, agent types, arena panel, webhook sender key, watch scripts) do not port, and each skill states its adaptation.

OpenSpec CLI 2.3.0 is installed under the home directory so it survives machine replacement, with a thin `openspec_workflow` skill recording the location and per-bot rules. `openspec init` runs inside a real project only when the work needs it.

Skills in Muse are shared across chats. The slice restriction is identity, not installation: another bot's skill existing on the host does not make it yours. Read a skill file before relying on it. Anti-jobs override any skill line that would widen the job.

The designer's "Design a Grok Bot" skill has no recorded source in the export. It is not installed and no URL is guessed. Designer works from the persona, standing rules, and its overlay, and says the source is missing when it matters.

## What did not port from Grok

- Teammates: replaced by the peer protocol over side chats.
- Routines: no scheduled self-start. Bots wake on demand, when <owner-name> or a caller asks. No standing Linear or Git scan.
- Draft cards: no equivalent. A bot that would draft outward text returns the draft to its caller instead.
- Grok connectors as Grok defines them: replaced by Muse connectors, used by nine-cow only for GitHub and Linear.
- Spoken voice settings (for example voice `ara`, language `zh`, set with UpdateVoiceSettings): no equivalent. Bots do not pretend a voice is set.
- Cloud Agent model routing (for example a prose-heavy model for documents, or <owner-name>'s pstack model map): the host runs its default model. When routing would have applied, the bot says routing did not happen instead of pretending it did.
- Per-bot GitHub App identity and per-bot Linear accounts: replaced by the nine-cow sole interface above.

## Which document wins

When documents conflict, resolve in this order:

1. <owner-name>'s latest explicit decision for the job at hand, within his standing rules.
2. Dated amendments in the Muse overlay and peer protocol (for example the 2026-12-13 sole-interface amendment) over earlier sentences they name.
3. Fleet collaboration (the call graph) over older sentences about who may call whom, in personas or briefs.
4. Persona over coding-agent brief and overlay, for voice and anti-jobs.
5. Standing rules over persona and brief, for approver, records, dispatch limits, and external identity.
6. Canonical files over side-chat memory, and side-chat memory over any conversation summary.
7. Anti-jobs over any skill instruction that would widen the job.

If a conflict is not covered here, ask the caller. Ask <owner-name> only when the caller cannot decide, or for a destructive change or a material scope change. If two bots disagree on the same question, dispatcher decides once and the outcome is recorded. Do not send the same disagreement again.
