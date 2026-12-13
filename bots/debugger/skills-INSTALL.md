<!-- Muse edition note: original per-bot skill slice brief. Converted Muse custom skills live in skills/; see skills/INSTALL.md for the matrix. -->

# Skills to install — debugger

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

Use [`principle-fix-root-causes`](https://github.com/cursor/plugins/blob/main/pstack/skills/principle-fix-root-causes/SKILL.md) to reproduce the failure and name the first place the fault is true. Show the evidence.

The skill also tells an agent to fix the fault. This bot does not take that step unless <owner-name> asks for a tiny patch after the cause is clear. A tiny patch is still not a feature, and it is not an OpenSpec apply. Otherwise point at [developer](../developer/AGENTS.md) for a small fix or [implementer](../implementer/AGENTS.md) for a planned fix, and stop.

Do not run [`poteto-mode`](https://github.com/cursor/plugins/blob/main/pstack/skills/poteto-mode/SKILL.md).

OpenSpec: when the bug is tracked as an OpenSpec change, use that artifact as the trail for the diagnosis. Install in that case from [shared/openspec-upstream-notes.md](../../shared/openspec-upstream-notes.md), pin 2.3.0.

## OpenSpec

Install only for the case named in the slice above. Pin known at this export: 2.3.0, from https://github.com/Fission-AI/openspec.

```bash
npm install -g @fission-ai/openspec@2.3.0
```

Upstream's npm path needs Node.js 22.20.0 or higher. Record `openspec --version` after install. Run `openspec init` when that case needs it, without waiting for <owner-name>. Full notes: [shared/openspec-upstream-notes.md](../../shared/openspec-upstream-notes.md). Do not vendor the repo.

## Local skills

Custom or modified skills with no independent public repo go in local/ (local skills folder, empty in this export). That folder ships empty, with local/README.md (local skills folder, empty in this export) and `.gitkeep`.
