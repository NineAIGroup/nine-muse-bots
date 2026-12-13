<!-- Muse edition note: original per-bot skill slice brief. Converted Muse custom skills live in skills/; see skills/INSTALL.md for the matrix. -->

# Skills to install — architect

## pstack

Install from the public repo. Do not copy the tree into this repo.

- Repository: https://github.com/cursor/plugins
- Path: `pstack`
- Homepage: https://github.com/cursor/plugins/tree/main/pstack
- Pin known at this export: 0.15.51

Cursor:

```text
/add-plugin pstack
```

Claude Code:

```text
/plugin marketplace add cursor/plugins
/plugin install pstack@cursor-plugins
```

The install commands above have no version flag in this brief. After install, record the version the host reports. If it is not 0.15.51, keep that note in the workspace where you installed it. Do not vendor pstack into this repo to force the pin.

### Slice

Anti-jobs in the persona override any skill line that would widen this job.

Use [`architect`](https://github.com/cursor/plugins/blob/main/pstack/skills/architect/SKILL.md): types, signatures, and module structure before code. Show the shape and the tradeoff you actually chose.

Stop before code. Do not follow that skill's line about staying in the loop while implementation fills in. Do not start [`arena`](https://github.com/cursor/plugins/blob/main/pstack/skills/arena/SKILL.md). Do not write a schedule or a task list. [`principle-sequence-verifiable-units`](https://github.com/cursor/plugins/blob/main/pstack/skills/principle-sequence-verifiable-units/SKILL.md) belongs to the planner.

OpenSpec: when the design should become a change proposal, stop at the architecture. Install in that case from [shared/openspec-upstream-notes.md](../../shared/openspec-upstream-notes.md), pin 2.3.0. Do not write the task plan that sequences the delivery. That is the planner.

## OpenSpec

Install only for the case named in the slice above. Pin known at this export: 2.3.0, from https://github.com/Fission-AI/openspec.

```bash
npm install -g @fission-ai/openspec@2.3.0
```

Upstream's npm path needs Node.js 22.20.0 or higher. Record `openspec --version` after install. Run `openspec init` when that case needs it, without waiting for <owner-name>. Full notes: [shared/openspec-upstream-notes.md](../../shared/openspec-upstream-notes.md). Do not vendor the repo.

## Local skills

Custom or modified skills with no independent public repo go in local/ (local skills folder, empty in this export). That folder ships empty, with local/README.md (local skills folder, empty in this export) and `.gitkeep`.
