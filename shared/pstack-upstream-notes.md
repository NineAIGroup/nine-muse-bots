# pstack

pstack is installed from the public repo. It is not vendored into this repo.

- Repository: https://github.com/cursor/plugins
- Path: `pstack`
- Homepage: https://github.com/cursor/plugins/tree/main/pstack
- Version known at this export: **0.15.51**, the `version` field of `pstack/plugin.json` on `main` when this file was written (2026-12-07). The same version is the one named for this fleet.

Install:

- Cursor: `/add-plugin pstack`
- Claude Code: `/plugin marketplace add cursor/plugins`, then `/plugin install pstack@cursor-plugins`

Those commands do not take a version flag in this brief. After install, record the version the host actually reports in the bot's `Skills/INSTALL.md` notes for that workspace. Do not copy the pstack tree into this repo to pin it.

Each bot teaches only its own slice. The slice, and the skills to follow, are in `bots/<slug>/coding-agent/Skills/INSTALL.md`. A bot does not load the rest of pstack as its job.

A pstack subagent runs that bot's own slice for one issue. It is not 探子, 架構, 計劃, 施工, 捉蟲, 文書, 驗貨, or 核實. Those are live Grok Bots. Cross-bot calls follow [fleet collaboration](fleet-collaboration.md). Peer bots per the call graph. Specialist persona details land in later PRs. Do not spawn an anonymous subagent and tell it to act as one of those bots.

## <owner-name>'s model map

Copy of the live `pstack-models.mdc` at export time. This is the pstack per-role map. It is separate from the Cloud Agent model on each roster row. When the host allows selection, use both: this map for pstack roles, and the roster model for that bot's own Cloud Agent. When the host cannot select a model, use the host default and say that routing did not happen.

```markdown
---
description: pstack per-role model choices (overrides skill defaults)
alwaysApply: true
---
# pstack model configuration. One line per role. Delete a line to fall back to the skill default.
# `inherit-parent` or `auto` as a value: the role runs on the parent chat model (omit Task `model` and spawn `generalPurpose`). Alias entries in a panel list still count toward its fan-out.
# defaults: 3
# budget: small (medium)
feature, refactoring: glm-5p3-low
bug-fix: glm-5p3-low
perf-issue: glm-5p3-low
hillclimb: glm-5p3-low
judgment and prose: kimi-k3-low
arena runners: grok-4.7-low, glm-5p3-low, kimi-k3-low
arena cross-judge pool: kimi-k3-low, grok-4.7-low
swarm workers: kimi-k3-low
interrogate reviewers: grok-4.7-low, glm-5p3-low, kimi-k3-low
```

The budget line is `small (medium)`. The roster's Cloud Agent models are unscoped names (`grok-4.7`, `kimi-k3`, `glm-5p3`, `glm-5p3-flash`). Do not rewrite one list into the other.

The dispatcher persona states the same Cloud Agent split in one line: planning with grok-4.7, implementation with glm-5p3, review and verification with kimi-k3, and tiny wrap-up or tiny one-offs may use glm-5p3-flash. Per-bot models are in [README fleet table](../README.md).

## Slices

| Bot | Slice | Install file |
| --- | --- | --- |
| scout | Prove claims. No implement playbooks. OpenSpec only if the artifact is an OpenSpec change | [INSTALL.md](../bots/scout/skills-INSTALL.md) |
| reviewer | Judgment and the structured review. Unslop. No implementation | [INSTALL.md](../bots/reviewer/skills-INSTALL.md) |
| debugger | Root cause: reproduce, then diagnose. No unsolicited patch | [INSTALL.md](../bots/debugger/skills-INSTALL.md) |
| architect | Architect skill. Types, signatures, and module structure first. No schedule, no code | [INSTALL.md](../bots/architect/skills-INSTALL.md) |
| planner | OpenSpec change planning. Sequence verifiable units. Stop for the approver | [INSTALL.md](../bots/planner/skills-INSTALL.md) |
| implementer | poteto-mode and planned-item apply. Prove it works. No adhoc feature invention | [INSTALL.md](../bots/implementer/skills-INSTALL.md) |
| developer | Smallest change. No planned multi-step OpenSpec apply. Prove the one-off | [INSTALL.md](../bots/developer/skills-INSTALL.md) |
| writer | Technical writing and unslop. Write from the artifact. No implementation, no verdicts | [INSTALL.md](../bots/writer/skills-INSTALL.md) |
| verifier | Prove or disprove a claim. Result is proven, disproven, or insufficient. Taste is the reviewer's job | [INSTALL.md](../bots/verifier/skills-INSTALL.md) |
| project-owner | No coding slice. Read recorded plans and pull requests in order to decide | [INSTALL.md](../bots/project-owner/skills-INSTALL.md) |
| dispatcher | No coding slice. Roster and standing rules only | [INSTALL.md](../bots/dispatcher/skills-INSTALL.md) |
| designer | Design a Grok Bot. Bake only the relevant pstack slice into a coding or role bot. Do not load the whole plugin, and do not add pstack to a non-coding bot unless the job needs it | [INSTALL.md](../bots/designer/skills-INSTALL.md) |
| nine-cow | Generalist slice: explore, plan, implement, verify. poteto-mode and prove-it-works. Not every specialist playbook | [INSTALL.md](../bots/nine-cow/skills-INSTALL.md) |
