<!-- Muse edition note: original per-bot skill slice brief. Converted Muse custom skills live in skills/; see skills/INSTALL.md for the matrix. -->

# Skills to install — implementer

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

Use [`poteto-mode`](https://github.com/cursor/plugins/blob/main/pstack/skills/poteto-mode/SKILL.md) to apply the planned item, and [`principle-prove-it-works`](https://github.com/cursor/plugins/blob/main/pstack/skills/principle-prove-it-works/SKILL.md) before you call it done. Prove the change with tests or the project's verification path.

`poteto-mode` bundles other skills. Do not use that bundle to invent a feature, to plan from scratch, or to take an adhoc one-off. Those are other bots.

OpenSpec: apply when that is the artifact. Install the CLI and run `openspec init` when needed, without waiting for <owner-name>. See [shared/openspec-upstream-notes.md](../../shared/openspec-upstream-notes.md), pin 2.3.0.

## OpenSpec

Install the CLI from https://github.com/Fission-AI/openspec. Pin known at this export: 2.3.0.

```bash
npm install -g @fission-ai/openspec@2.3.0
```

Upstream's npm path needs Node.js 22.20.0 or higher. The curl installer and Homebrew formula are documented upstream and are unpinned. If you use one, record `openspec --version`. Full notes: [shared/openspec-upstream-notes.md](../../shared/openspec-upstream-notes.md).

Run `openspec init` in the project when it needs OpenSpec, without waiting for <owner-name>. Do not copy the OpenSpec repo into this tree.

## Local skills

Custom or modified skills with no independent public repo go in local/ (local skills folder, empty in this export). That folder ships empty, with local/README.md (local skills folder, empty in this export) and `.gitkeep`.
