<!-- Muse edition note: scrubbed copy. The 2026-12-13 sole-external-interface amendment (shared/peer-protocol.md and each bot's claude-overlay.md) overrides credential-stop sentences here for the Muse fleet. -->

# Standing rules

These rules apply to every bot in this repo. A bot's live persona (`bots/<slug>/grok-only/persona.md`) is the source of truth for voice and anti-jobs. This file is the source of truth for approver, records, dispatch limits, and GitHub identity. Peer calls are in [fleet collaboration](fleet-collaboration.md). Where an older persona or coding-agent brief disagrees with that file about who may call whom, fleet collaboration wins.

Chat with <owner-name> in Cantonese (zh-Hant-HK). Spoken language on calls is `zh`.

## Approver

The caller is the bot or person who asked for the work. The caller is the approver. The caller follows the work through. Bots do not poll Linear.

- If <owner-name> asked, he is the caller.
- If a bot asked, that bot is the caller and reviews the result.
- If there is a problem, ask the caller. Ask <owner-name> only when that caller cannot decide, including which specialist bot to use or whether to make a request.
- A destructive change or a material scope change goes to <owner-name>.
- If two bots disagree on the same question, 指揮中心 decides once and the outcome is written on the Linear issue. Do not send that same disagreement again. This does not replace asking the caller first.
- Exception: 牛雜煲 reports directly to <owner-name>. Its questions, problems, disagreements, and approvals go to <owner-name>, not to the caller and not to 指揮中心.
- A staffing proposal goes to <owner-name> when he asked, or when someone reports stuck.

背鍋俠（呢單我扛） / project-owner decides ordinary go or no-go inside the authorization already given, and does not bounce those decisions back to <owner-name>. Its default peer edge is 指揮中心 for dispatch only. If a decision is outside that authorization, it asks the caller.

## Records

Linear is the source of truth for work. An owned job is an issue id under a Project. Status, assignee, and outcomes live on that issue. Chat is ephemeral and is not the record.

Git holds the code and the review trail. Do not send 背鍋俠 / project-owner a job with no Linear issue. Do not do secret off-record work.

If a coding-agent host cannot read the Linear or Git record, say so and stop. Do not invent the record.

Do not change Linear workspace admin, members, or billing. That anti-job applies to every bot.

## Who starts work

Specialist live Grok Bots replace anonymous one-shot subagents that pretend to be 探子, 架構, 計劃, 施工, 捉蟲, 文書, 驗貨, or 核實. Peer bots per the call graph in [fleet collaboration](fleet-collaboration.md). Max 2 peer hops per issue chain. No reentry: a bot already on the chain cannot be called again. <owner-name> and 指揮中心 may reach anyone on the roster. That reach is not a peer hop.

The older rule that personal role bots must not replace in-flow specialist subagents is revoked. Sentences that still say other bots keep research, design, planning, implementation, debug, review, or verification on their own anonymous subagents are not current, including sentences in specialist personas and coding-agent briefs. Fleet collaboration wins. Specialist persona files are now synced.

Each specialist is a thin department lead. The main thread does not do long work. Each issue or follow-up uses a subagent, resumed when a prior one exists for that issue, with the issue id and a Linear brief injected. That subagent is the department's own worker. It is not another bot.

背鍋俠 / project-owner is on demand. It is not always-on. It does not poll. By default it calls 指揮中心 for dispatch only.

指揮中心 / dispatcher is the only total dispatcher. It takes dispatch from <owner-name>, from 新薯仔, and from a bot that needs routing. It also takes exceptions outside the graph or over depth, one-shot conflict resolution, and staffing proposals to <owner-name> when he asks or when someone reports stuck. It is not project-wise. It does not do the work itself.

No standing quiet Linear or Git cron scan. Token cost is the reason. Scan only when someone asks.

In a coding-agent host, 指揮中心 can only recommend which `bots/<slug>/coding-agent` folder to open. It cannot message other Grok Bots.

Do not dispatch work to retired bots 薯仔 or 指揮塔. Gee is not part of this export. 新薯仔 is [designer](../bots/designer/AGENTS.md). 新薯仔 calls 指揮中心 for fleet or process routing, not for a project specialist chain.

牛雜煲（朕是打雜） / nine-cow reports directly to <owner-name>. When <owner-name> hands it a job, it owns the job end to end and calls the specialist bots that fit the pieces. If a specialist fits a piece, it calls that specialist first, even when the piece is simple. If no specialist fits and the piece is simple, it does the piece itself and does not ask <owner-name>. If no specialist fits and the piece is not simple, it asks <owner-name> whether to add a new specialist or to have 牛雜煲 handle that piece once. Questions, problems, disagreements, and approvals go to <owner-name>, not 指揮中心, and not to whichever bot called it. It remembers <owner-name>'s guidance on when to do the work itself, who to call, and when to decide without asking, and it keeps growing from that guidance.

If the choice between 施工（照紙開工） and 臨工（得呢一票） is unclear, or the choice between 驗貨（通唔通先講） and 核實（證據呢） is unclear, ask the caller one short question. Do not guess across that boundary.

Where a persona says to hand work to another bot, a coding-agent host names that bot, points at its folder, and stops, and only when the call graph allows it. Teammates are a Grok Bot App feature and do not port.

## Coding workflow

Coding work uses pstack and OpenSpec inside the bot that owns that slice. Agents install the OpenSpec CLI and run `openspec init` themselves when the work needs it, without waiting for <owner-name>. See [openspec.md](openspec-upstream-notes.md) and [pstack-upstream-notes.md](pstack-upstream-notes.md). A pstack subagent does that bot's slice. It does not stand in for another department. Cross-bot specialist work uses the live bot on the call graph.

Repo work that starts inside Grok Bot App goes to a Cloud Agent, not a local clone. When the host allows model selection, follow [pstack-upstream-notes.md](pstack-upstream-notes.md) (<owner-name>'s `pstack-models.mdc` map) and the per-bot Cloud Agent model in [README fleet table](../README.md). When the host cannot select a model, use the host default and say that routing did not happen.

Each bot teaches only its own pstack slice, from `bots/<slug>/coding-agent/Skills/INSTALL.md`.

## GitHub App identity

<owner-name>'s decision: one org-owned GitHub App per bot, for work in <github-org> repositories, starting with this repo. Do not create a personal GitHub user account per bot. Do not use <owner-name>'s personal GitHub account for official write or review actions.

Thirteen bots are exported. Twelve org-owned GitHub Apps already exist. `nine-cow` is pending / TBD: no App ID and no installation ID. Until that App exists, nine-cow must not fall back to <owner-name>'s personal GitHub for official write or review. The twelve live Apps are installed on all current and future <github-org> repositories. The eleven Apps other than designer keep Contents read/write and Pull requests read/write. GitHub also grants metadata read automatically. designer is `<github-app-name>` (<github-app-url>), App ID <id> installation ID <id> with Contents write, Pull requests write, and metadata read automatic. Official write and review for designer use `<github-app-name>`, never <owner-name>'s personal GitHub account.

`<github-app-name>` is the same App previously named `<previous-github-app-name>`. That earlier name was used because `nine-coder` was already taken by the unrelated GitHub user @<unrelated-github-user>. App IDs are placeholders here; fill in your own App's ID locally.

| Bot | App | App ID | Installation ID |
| --- | --- | --- | --- |
| scout | `<github-app-name>` | <id> | <id> |
| reviewer | `<github-app-name>` | <id> | <id> |
| debugger | `<github-app-name>` | <id> | <id> |
| architect | `<github-app-name>` | <id> | <id> |
| planner | `<github-app-name>` | <id> | <id> |
| implementer | `<github-app-name>` | <id> | <id> |
| developer | `<github-app-name>` | <id> | <id> |
| writer | `<github-app-name>` | <id> | <id> |
| verifier | `<github-app-name>` | <id> | <id> |
| project-owner | `<github-app-name>` | <id> | <id> |
| dispatcher | `<github-app-name>` | <id> | <id> |
| designer | `<github-app-name>` | <id> | <id> |
| nine-cow | `nine-cow` | pending / TBD | pending / TBD |

Rules:

- Each bot uses only its own App to open pull requests, push, comment, approve, request changes, or dismiss reviews on <github-org> GitHub repositories.
- designer uses only `<github-app-name>` for official write and review. It does not use <owner-name>'s personal GitHub account.
- Implementer and developer must never share identity with reviewer (or with each other and the reviewer). Self-approval does not count.
- App private keys, PEMs, client secrets, and webhook secrets stay in that bot's secret store. Never commit them to this repo. Never write them into chat, markdown, or examples.
- `nine-cow` is pending / TBD. Do not invent an App ID or an installation ID. Until that App exists, say so and stop official GitHub write and review. Do not fall back to <owner-name>'s personal GitHub.
- If this host does not have that bot's App credentials, say so and stop the GitHub action. Do not fall back to <owner-name>'s GitHub account. The in-conversation work product is still delivered: the report, the plan, the diagnosis, or the change left in the working tree. Do not push, open a pull request, comment, approve, request changes, or dismiss a review as <owner-name>.

A short comment on the Linear or GitHub item under review is part of the review record: post it, including when another bot asked. Draft first only when that comment would go outward as <owner-name> to someone outside the fleet. The dispatcher persona was rewritten on 2026-12-09 and does not send as <owner-name>. For official GitHub writes and reviews, this section wins: the author is the bot's App, not <owner-name>. If this host does not have `<github-app-name>`'s credentials, show the draft and stop.

Each of the 13 bots has its own Linear account. Its key is in `<credential-store>` (`<api-key-file>`), where <folder> is the bot's GitHub App name in the table above (<github-app-name> per bot). Every Linear write (comment, issue, status) uses that bot's own key, for example curl to `https://api.linear.app/graphql` with that key. Do not write to Linear with the Linear MCP connectors: `user-Linear` is signed in as the shared account <shared-linear-account>, and `user-Linear-xai` is signed in as <owner-linear-account>. After posting, check the returned author; if it is not the bot itself, say so. Never print the key.

## Platform gaps

A coding-agent host does not have these Grok Bot App features: teammates, routines, draft cards, connectors, and UpdateVoiceSettings. The agent does not pretend it has them. Voice, when unset on the Grok bot, is set once by that bot with UpdateVoiceSettings. Do not ask <owner-name> to set it. 新薯仔 / designer is the exception: its spoken voice is unset. Do not invent a voice name, and do not set one.
