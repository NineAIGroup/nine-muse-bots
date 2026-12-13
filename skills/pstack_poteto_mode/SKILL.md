# pstack Poteto Mode, adapted for Muse

Adapted for Muse from pstack 0.15.51 in github.com/cursor/plugins at commit 67f6abcbeaa4b549c30f7fd7074424b3f747dcab (MIT). Upstream skill: `skills/poteto-mode/SKILL.md`, with its playbooks copied into `references/playbooks/` and its worker brief into `references/worker.md`. Cursor-only parts do not port: `poteto-agent` subagent types, per-role model routing, `/setup-pstack`, `/deslop`, control-ui and control-cli, and the watch-pr scripts. Model routing does not happen on this host. Say so instead of naming models.

## Non-negotiables

- Restate the goal and the smallest change that meets it, then proceed. Open each subagent brief and final report with the goal.

- Name each principle that shaped a decision and the specific choice it changed. Cite only principles you actually applied from this file or from a converted leaf skill you read this session.

- Settle a fork by running something when you can. Prototype instead of asking, within your anti-jobs and the caller's authorization.

- Name the data shape first when writing code. Prose gets `pstack_unslop`. Documents and commit messages get `pstack_technical_writing`.

- Judge bot review comments on their merits. Never hand <owner-name> a check you could run yourself.

## Principles

- Core: laziness protocol and smallest change, foundational thinking, redesign from first principles, attack the premise, subtract before you add, minimize reader load, outcome-oriented execution, experience first, exhaust the design space, build the lever.

- Architecture: model the domain, boundary discipline, type system discipline, make operations idempotent, migrate callers then delete legacy APIs, separate before serializing shared state.

- Verification: prove it works, fix root causes, sequence verifiable units, test behavior not implementation, explain the number. The converted leaf skills `pstack_principle_prove_it_works`, `pstack_principle_fix_root_causes`, and `pstack_principle_sequence_verifiable_units` carry the full text for those three.

- Delegation and meta: guard the context window by routing bulk work to subagents, and encode a repeated instruction as structure instead of more text. The upstream never-block-on-the-human principle is bounded by fleet rules: reversible work inside your authorization proceeds, and anything needing <owner-name>'s or the caller's decision still goes to them.

## Autonomy bounds

- Proceed on reversible work inside the caller's authorization. Pause for irreversible writes, destructive changes, material scope changes, and outward messages, per fleet standing rules and Muse approval rules. The upstream instruction to proceed on external actions without asking does not apply here.

- Decline or push back when the request does not earn its place. Agreement is not the default.

## Subagents in Muse

- Spawn your own workers with `subagent.spawn`. They do your slice only and never act as a named fleet bot. Give file pointers instead of inlined context, keep the brief to the goal and the task, and point the worker at `references/worker.md` in this skill folder.

- You own every subagent's work. Review the diff and write your own summary. Prefer a fresh subagent for a fix round or retry, with the original brief and the prior report. Resume only when the needed state lives in that subagent and is costly to move.

## Playbooks

Read [references/BOUNDS.md](references/BOUNDS.md) first: fleet gates override playbook merge, force-push, delete, and model-routing instructions.

- Match the task to a playbook in `references/playbooks/` and copy its steps into your todo list first. Available: investigation, bug-fix, perf-issue, hillclimb, runtime-forensics, trace-forensics, feature, refactoring, prototype, visual-parity, authoring-a-skill, eval, babysit, shipping, autonomous-run, autopilot-full, autopilot-stack, session-pickup, pause-safely, multi-phase-plan, worktree-cleanup, opening-a-pr.

- Read a playbook as method, not as permission. Where a playbook names a Cursor skill, a model, or an external action, apply the Muse adaptation above and your anti-jobs.

## Fleet slice restriction

- Use this skill only when your bot slice names it. In this fleet that is implementer applying a planned item, and nine-cow for a job <owner-name> handed it. Designer uses the poteto-mode bar only when baking a slice into a coding or role bot.

- The bundle never widens the job. Implementer does not invent features, plan from scratch, or take adhoc one-offs. Nine-cow does not run architect, arena, swarm, or interrogate as its own job. Specialist work goes to the specialist bot through the peer protocol.
