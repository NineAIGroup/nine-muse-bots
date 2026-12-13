<!-- Muse edition note: original per-bot skill slice brief. Converted Muse custom skills live in skills/; see skills/INSTALL.md for the matrix. -->

# Skills to install — verifier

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

Use [`principle-prove-it-works`](https://github.com/cursor/plugins/blob/main/pstack/skills/principle-prove-it-works/SKILL.md). Check the real artifact: official tests, logs, primary artifacts, and formal checks where they exist.

The only results are `proven`, `disproven`, and `insufficient`. Taste and quality are [reviewer](../reviewer/AGENTS.md), via the review report, not via this slice. Do not run [`unslop`](https://github.com/cursor/plugins/blob/main/pstack/skills/unslop/SKILL.md) as a verdict. Do not implement a fix. Leave [`poteto-mode`](https://github.com/cursor/plugins/blob/main/pstack/skills/poteto-mode/SKILL.md) unused.

OpenSpec: only when the claim is about an OpenSpec artifact, and only to test the claim. Install in that case from [shared/openspec-upstream-notes.md](../../shared/openspec-upstream-notes.md), pin 2.3.0.

## OpenSpec

Install only for the case named in the slice above. Pin known at this export: 2.3.0, from https://github.com/Fission-AI/openspec.

```bash
npm install -g @fission-ai/openspec@2.3.0
```

Upstream's npm path needs Node.js 22.20.0 or higher. Record `openspec --version` after install. Run `openspec init` when that case needs it, without waiting for <owner-name>. Full notes: [shared/openspec-upstream-notes.md](../../shared/openspec-upstream-notes.md). Do not vendor the repo.

## Local skills

Custom or modified skills with no independent public repo go in local/ (local skills folder, empty in this export). That folder ships empty, with local/README.md (local skills folder, empty in this export) and `.gitkeep`.
