# Skills — install and modification record

This folder holds the Muse custom skills the fleet actually uses, as real files. Copy them into a new Muse account; do not re-derive them from upstream unless you are deliberately upgrading.

Licence: this repository is MIT licensed (see `../LICENSE`). The `pstack_*` skills are adapted from pstack, MIT licensed upstream (Copyright (c) 2026 Lauren Tan); the full notice is in `../THIRD-PARTY-NOTICES.md` and must travel with copies. OpenSpec is MIT licensed upstream (Copyright (c) 2025 FISSION AI INC) and is referenced and installed separately, not vendored here; `openspec_workflow` is a fleet-authored wrapper with no OpenSpec source in it.

Bounds on the poteto-mode playbooks: `pstack_poteto_mode/references/playbooks/` and `references/worker.md` are upstream reference material, kept close to the original so upgrades stay diffable. They are not fleet orders. Where a playbook instruction conflicts with fleet rules, fleet rules win: merge still needs the owner to explicitly ask, force-push and delete operations still need the approvals fleet rules require, model-routing instructions do not apply on the Muse host, and no playbook widens a bot past its anti-jobs or lets a specialist touch GitHub or Linear directly. Playbooks also reference upstream skills and scripts that are not included in this repository; a reference to an absent skill is a dead reference, not an instruction to invent or fetch it.

## Upstream sources and pins

| Piece | Upstream | Pin |
| --- | --- | --- |
| pstack | github.com/cursor/plugins, path `pstack` | version 0.15.51, commit `67f6abcbeaa4b549c30f7fd7074424b3f747dcab` (MIT, see `../THIRD-PARTY-NOTICES.md`) |
| OpenSpec CLI | github.com/Fission-AI/openspec, npm `@fission-ai/openspec` | 2.3.0 (MIT upstream, referenced not vendored) |
| openspec_workflow | Fleet-authored thin skill in this repo | records CLI location and per-bot slice rules |
| "Design a Grok Bot" (designer) | **Source unrecorded** | **Gap: not installed, do not guess a URL.** Designer designs from persona, standing rules, and its overlay until the source is recorded. The optional export-bot-template skill has the same missing-source status. |

## Converted pstack slices

Cursor `/add-plugin` and Claude Code `/plugin install` do not exist in Muse, so each needed slice was converted to a Muse custom skill with a `pstack_` prefix, `include_in_prompt: false`, and the fleet slice restriction written into the skill:

- `pstack_principle_prove_it_works`
- `pstack_architect`
- `pstack_principle_fix_root_causes`
- `pstack_principle_sequence_verifiable_units`
- `pstack_unslop`
- `pstack_interrogate`
- `pstack_technical_writing`
- `pstack_make_bot_ui`
- `pstack_poteto_mode` (with `references/playbooks/` and `references/worker.md`)

There is no `principle-explore` skill in pstack 0.15.51; do not invent one. Explore is OpenSpec explore.

## What was changed or dropped in conversion

- Model routing (per-role Cloud Agent models) does not port. Bots run the Muse host default model and say routing did not happen instead of pretending it did.
- Cursor-only parts dropped/adapted: `poteto-agent` subagent types, `/setup-pstack`, `/deslop`, control-ui/control-cli, watch-pr scripts, arena panel, webhook sender key.
- Each skill gained a "Fleet slice restriction" section: skills are shared across chats in Muse, so the slice restriction is identity discipline, not host enforcement. A skill existing on the host does not make it every bot's to use.
- Persona anti-jobs override any skill line that would widen a bot's job. Upstream autonomy lines (proceed on external actions without asking) are bounded by fleet rules and Muse write approvals.

## Per-bot slice matrix

| Bot | pstack slice | OpenSpec |
| --- | --- | --- |
| scout 探子 | prove-it-works | read-only, only when artifact is an OpenSpec change |
| architect 架構 | architect | stop at architecture / proposal shape |
| planner 計劃 | sequence-verifiable-units | explore → propose → plan → stop for approver |
| implementer 施工 | poteto-mode + prove-it-works | apply planned items |
| developer 臨工 | prove-it-works (no poteto-mode) | none |
| debugger 捉蟲 | fix-root-causes | only as diagnosis trail |
| writer 文書 | technical-writing + unslop | only when source is an OpenSpec change |
| reviewer 驗貨 | unslop + interrogate (when called for) | when artifact calls for it |
| verifier 核實 | prove-it-works | only to test a claim about an OpenSpec artifact |
| project-owner 背鍋俠 | none | none |
| dispatcher 指揮中心 | none | none |
| designer 新薯仔 (dormant) | bake slices into other bots only (poteto-mode bar; make-bot-ui reference) | when baking into a bot / job needs it |
| nine-cow 牛雜煲 | poteto-mode + prove-it-works + sequence-verifiable-units (generalist explore/plan/implement/verify) | explore → propose → stop for <owner-name> → apply → verify → archive |

Full per-bot wording: `bots/<slug>/skills-INSTALL.md` and the skill-slice section of `bots/<slug>/claude-overlay.md`.

## Install into a new Muse account

1. Copy each folder in `skills/` (except this file) into the account's custom-skills directory, e.g. `~/workspace/custom-skills/<skill-name>/`, keeping `SKILL.md`, `skill.yaml`, and `references/` together.
2. Verify each skill is findable (skill search by its name) before bootstrapping bots that name it.
3. Install the OpenSpec CLI pinned: `scripts/install-openspec.sh` (npm into `~/workspace/tools/openspec`, linked as `~/.local/bin/openspec`; needs Node.js 22.20.0+). Verify with `scripts/verify-openspec.sh` — it must print `2.3.0`.
4. Run `openspec init` only inside a real project that needs OpenSpec, never in the home directory.

See `docs/setup-new-claude-account.md` for the full order of operations and which steps need human approval.
