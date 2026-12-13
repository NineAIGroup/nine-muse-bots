<!-- Muse edition note: original per-bot skill slice brief. Converted Muse custom skills live in skills/; see skills/INSTALL.md for the matrix. -->

# Skills to install — developer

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

The slice is the smallest change that does the job, then [`principle-prove-it-works`](https://github.com/cursor/plugins/blob/main/pstack/skills/principle-prove-it-works/SKILL.md) on that one-off.

Do not run [`poteto-mode`](https://github.com/cursor/plugins/blob/main/pstack/skills/poteto-mode/SKILL.md). Do not install OpenSpec to apply a plan. Planned multi-step apply belongs to [implementer](../implementer/AGENTS.md). Pin notes, if you are only reading them: pstack 0.15.51, OpenSpec 2.3.0, in [shared/pstack-upstream-notes.md](../../shared/pstack-upstream-notes.md) and [shared/openspec-upstream-notes.md](../../shared/openspec-upstream-notes.md).

## OpenSpec

Do not install OpenSpec for this role. Pin known at this export: 2.3.0, from https://github.com/Fission-AI/openspec. See [shared/openspec-upstream-notes.md](../../shared/openspec-upstream-notes.md). Do not vendor it.

## Local skills

Custom or modified skills with no independent public repo go in local/ (local skills folder, empty in this export). That folder ships empty, with local/README.md (local skills folder, empty in this export) and `.gitkeep`.
