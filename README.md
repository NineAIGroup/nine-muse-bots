# nine-muse-bots

Public repository, MIT licensed. See [LICENSE](LICENSE). Third-party material keeps its own notices in [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md): the converted pstack slices are MIT licensed upstream, and OpenSpec is referenced and installed separately, not vendored here.

Contributions: to be announced. Until a contribution process is published, treat this repository as read-and-fork. Support is not promised: issues and questions may go unanswered, and nothing here is warranted to work in your account. Security reports: please use GitHub private vulnerability reporting on this repository if enabled; do not post secrets in public issues.

The Muse version of a thirteen-bot specialist fleet. It adapts the earlier `nine-grok-bots` fleet so each bot runs as its own Muse side chat, with identity anchored in files, a fixed peer call graph, and one bot as the only GitHub and Linear interface.

## Background

`nine-grok-bots` defined thirteen specialist bots for Grok: each bot had a live persona (voice and anti-jobs) and a portable coding-agent brief (role flow, skill slice, version pins). The design goal was colleagues with hard role boundaries, not one general assistant role-playing every specialty. A researcher researches, a reviewer judges, a writer writes documents, and none of them quietly does another bot's job.

Muse has no Grok teammates, routines, draft cards, spoken-voice settings, or per-bot model routing. It does have side chats, file memory, custom skills, connectors, and a workspace. This repository records how the same fleet runs on those parts:

- One Muse side chat per bot, named with the bot display name. That chat is the bot's single window.
- Identity lives in files (persona, coding-agent brief, Muse overlay, side-chat memory), so it survives context compaction. A summary never outranks the files.
- Bots call each other with a written peer protocol over `chat.send_message`, on a fixed call graph, at most two peer hops per issue chain, with no reentry.
- Per-bot GitHub App keys and Linear keys do not exist yet. By a decision on 2026-12-13, 牛雜煲（朕是打雜）/ nine-cow is the sole bot that reads and writes GitHub and Linear, because <owner-name> gives his orders directly to nine-cow. GitHub goes through the connected connector account; by a 2026-12-14 decision, Linear goes only through a folder-scoped linear-cli authenticated to the workspace the owner chose, never a Muse Linear connector; switching workspace means re-authenticating the folder with that workspace's key. Every other bot is internal only and never uses those routes, not even to read.

Gee is excluded from this fleet. 薯仔 and 指揮塔 are retired. Do not create chats for them and do not dispatch work to them.

## Fleet

Peers are the bots this bot may call. The full rules are in [docs/operations.md](docs/operations.md). Skill slices use pstack 0.15.51 converted to Muse custom skills with a `pstack_` prefix, plus OpenSpec CLI 2.3.0 where the slice names it. A skill existing on the host does not make it every bot's to use; the slice restriction is part of each bot's identity.

| Display name | Slug | Role | May call | Skill slice |
| --- | --- | --- | --- | --- |
| 探子（睇路唔吹風） | `scout` | Research scout | none (leaf) | `pstack_principle_prove_it_works`; OpenSpec read-only when the artifact is an OpenSpec change |
| 架構（形未定唔好砌） | `architect` | Architect | scout | `pstack_architect`; OpenSpec proposal shape only |
| 計劃（排好先郁） | `planner` | Planner | scout, architect | `pstack_principle_sequence_verifiable_units`; OpenSpec change authoring, stop for approver |
| 施工（照紙開工） | `implementer` | Implementer | scout, debugger, verifier | `pstack_poteto_mode`, `pstack_principle_prove_it_works`; OpenSpec apply planned items |
| 臨工（得呢一票） | `developer` | Adhoc developer | scout | smallest change plus `pstack_principle_prove_it_works`; no OpenSpec |
| 捉蟲（搵到先出招） | `debugger` | Debugger | scout, verifier | `pstack_principle_fix_root_causes`; OpenSpec artifact as diagnosis trail |
| 文書（白紙黑字） | `writer` | Document writer | none (leaf) | `pstack_technical_writing`, `pstack_unslop`; OpenSpec source documents only, never apply |
| 驗貨（通唔通先講） | `reviewer` | Reviewer | none (leaf) | persona report schema, `pstack_unslop`, `pstack_interrogate` and OpenSpec when the artifact calls for it |
| 核實（證據呢） | `verifier` | Verifier | none (leaf) | `pstack_principle_prove_it_works`; OpenSpec only to test a claim |
| 背鍋俠（呢單我扛） | `project-owner` | Project Owner | dispatcher, for dispatch only | no coding slice |
| 指揮中心（我嚟排） | `dispatcher` | Dispatcher | anyone on the roster | no coding slice |
| 新薯仔 | `designer` | Grok Bot designer (dormant, not currently in use) | dispatcher, for fleet or process routing | bakes pstack slices into new bots; "Design a Grok Bot" skill source missing, see gaps |
| 牛雜煲（朕是打雜） | `nine-cow` | Generalist executor | specialist bots, for pieces of a job <owner-name> gave it | `pstack_poteto_mode`, `pstack_principle_prove_it_works`, `pstack_principle_sequence_verifiable_units`; OpenSpec full flow with a stop for <owner-name> |

<owner-name> may reach any bot directly. That reach is not a peer hop. Reentry still applies inside a chain.

## Quickstart

To rebuild the fleet in a new Muse account, follow [docs/setup-new-claude-account.md](docs/setup-new-claude-account.md) end to end. The short form:

1. Connect the GitHub connector and set up linear-cli authenticated to the Linear workspace the owner chose. A human approves OAuth, repository selection, API key entry, and each GitHub write.
2. Copy `skills/` into the account's custom-skills folder and verify each skill is findable.
3. Keep this repository at `<workspace>/nine-muse-bots/`; canonical paths are relative to that root.
4. Create the local routing table first, from [templates/mapping.md](templates/mapping.md), as `mapping.md` at the repository root (gitignored). Bootstrap reads it, so it must exist before any bot starts. Real chat ids live in that local mapping only. Never commit them.
5. Create one side chat per bot, named with the display name, recording each chat id in the mapping as you go.
6. Inject identity into each chat with [templates/bootstrap-message.md](templates/bootstrap-message.md) and write each chat's memory from [templates/side-chat-memory.md](templates/side-chat-memory.md) at `~/side-chats/<chat-id>/MEMORY.md`.
7. Verify each bot against the checklist in the setup procedure, then run one peer call and one peer return as a smoke test.

Bootstrap trust note: a bootstrap message tells a bot to treat repository files as its identity, so only bootstrap from a commit you have reviewed. Pin the commit you reviewed, read the diff before updating to a newer one, and treat persona or overlay edits in a fork or pull request as untrusted instructions until you have read them line by line. A changed anti-job or external-access rule is a behaviour change, not a typo fix.

To give work to the fleet once it runs, see [docs/operations.md](docs/operations.md). In short: give the job to nine-cow, or directly to the specialist whose slice it is. Do not ask a specialist to fetch or post anything on GitHub or Linear. Nine-cow does that part.

## Repository structure

```text
nine-muse-bots/
  README.md                  this file
  bots/<slug>/               per-bot canonical files: persona, coding-agent brief,
                             skill install notes, Muse overlay
  shared/                    rules every bot follows: standing rules, peer protocol,
                             pstack and OpenSpec notes
  skills/                    Muse custom skills converted from pstack slices,
                             plus the OpenSpec workflow skill
  docs/
    background-and-design.md why the fleet is built this way
    muse-integration.md      how bots map onto Muse side chats and memory
    operations.md            how to give work and how peer calls run
    setup-new-claude-account.md
                             rebuild procedure for a fresh Muse account
  templates/                 placeholder templates: bootstrap, side-chat memory,
                             peer call, peer return, mapping
  scripts/                   OpenSpec install and verify scripts, scrub scan
  LICENSE                    MIT licence
  THIRD-PARTY-NOTICES.md     upstream licence notices
```

Templates contain placeholders such as `<chat-id>`, `<github-account>`, and `<linear-workspace>`. Replace them locally. Never commit real chat ids, tokens, keys, passwords, personal email addresses, internal workspace ids, GitHub App or installation ids, or credential storage paths.

## Known gaps

- No per-bot GitHub App keys and no per-bot Linear keys. The nine-cow sole-interface design covers this. If per-bot keys arrive, revisit that design instead of layering both.
- Repository access depends on which repositories the connected GitHub account and app installation were granted. A missing repository is reported, not worked around. Creating a repository in an organisation needs organisation admin permission.
- The from-zero rebuild in [docs/setup-new-claude-account.md](docs/setup-new-claude-account.md) has not been tested end to end in a fresh Muse account. It was written from a working fleet and reviewed against it, but expect friction: placeholder values to fill, account-shaped assumptions to correct, and steps that need local judgement.
- 新薯仔 / designer is dormant and not currently in use. Its files ship for completeness. Do not dispatch bot-design work to it until the owner reactivates it.
- The designer's "Design a Grok Bot" skill has no recorded source. It is not vendored here and no URL is guessed. The optional export-bot-template skill has the same status.
- Grok-only features do not port: teammates, routines, draft cards, Grok connectors, spoken-voice settings, and Cloud Agent model routing. Bots run on the Muse host default model and say so when routing would have applied.
- The peer protocol is file and persona discipline, not a system access control list. Every side chat shares one Muse host, so staying inside the call graph is part of each bot's identity, not something the host enforces.

## Reading order

1. [docs/background-and-design.md](docs/background-and-design.md) for the decisions.
2. [docs/muse-integration.md](docs/muse-integration.md) for the platform mapping.
3. [docs/operations.md](docs/operations.md) for day-to-day use.
4. [docs/setup-new-claude-account.md](docs/setup-new-claude-account.md) to rebuild it.
