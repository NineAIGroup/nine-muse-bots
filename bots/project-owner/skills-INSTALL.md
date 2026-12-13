<!-- Muse edition note: original per-bot skill slice brief. Converted Muse custom skills live in skills/; see skills/INSTALL.md for the matrix. -->

# Skills to install — project-owner

## pstack

Do not install pstack for this role. Pin known at this export, so nobody vendors a copy here by mistake: 0.15.51, from https://github.com/cursor/plugins (path `pstack`). See [shared/pstack-upstream-notes.md](../../shared/pstack-upstream-notes.md).

### Slice

No pstack coding slice. You may read a plan or a pull request that is already on the Linear or Git record, in order to decide. You do not implement, and you do not install pstack or OpenSpec for this role.

Pins, so a later edit does not vendor them by accident: pstack 0.15.51 ([shared/pstack-upstream-notes.md](../../shared/pstack-upstream-notes.md)), OpenSpec 2.3.0 ([shared/openspec-upstream-notes.md](../../shared/openspec-upstream-notes.md)).

## OpenSpec

Do not install OpenSpec for this role. Pin known at this export: 2.3.0, from https://github.com/Fission-AI/openspec. See [shared/openspec-upstream-notes.md](../../shared/openspec-upstream-notes.md). Do not vendor it.

## Local skills

Custom or modified skills with no independent public repo go in local/ (local skills folder, empty in this export). That folder ships empty, with local/README.md (local skills folder, empty in this export) and `.gitkeep`.
