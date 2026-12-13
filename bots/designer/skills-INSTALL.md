<!-- Muse edition note: original per-bot skill slice brief. Converted Muse custom skills live in skills/; see skills/INSTALL.md for the matrix. -->

# Skills to install — designer

Install only this bot's slice. Do not copy pstack or OpenSpec into this repo.

## Design a Grok Bot

Install the Design a Grok Bot skill before designing a bot. This export does not vendor that skill, and it does not record a separate public repository path for it. Do not guess a URL.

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

The install commands above have no version flag in this brief. After install, record the version the host reports. If it is not 0.15.51, keep that note in the workspace where you installed it.

### Slice

Use pstack only to bake the relevant slice into a coding bot or a role bot. Coding bots get the poteto-mode bar: one job, unslopped, verified. Do not load the rest of pstack as this bot's own playbook. Do not add pstack to a non-coding bot unless the job needs it.

## OpenSpec

Install the CLI when a coding bot, a role bot, or the job needs it. Pin known at this export: 2.3.0, from https://github.com/Fission-AI/openspec.

```bash
npm install -g @fission-ai/openspec@2.3.0
```

Upstream's npm path needs Node.js 22.20.0 or higher. Record `openspec --version` after install. Run `openspec init` when that case needs it, without waiting for <owner-name>. Full notes: [shared/openspec-upstream-notes.md](../../shared/openspec-upstream-notes.md). Do not vendor the repo. Do not add OpenSpec to a non-coding bot unless the job needs it.

## Optional, not required for every restore

These are related to this designer role. Do not treat them as required installs.

- Make Bot UI, in pstack: [`make-bot-ui`](https://github.com/cursor/plugins/blob/main/pstack/skills/make-bot-ui/SKILL.md)
- export-bot-template. This export does not record a public path for it. Do not guess one.

## Local skills

Custom or modified skills with no independent public repo go in local/ (local skills folder, empty in this export). That folder ships empty, with local/README.md (local skills folder, empty in this export) and `.gitkeep`.
