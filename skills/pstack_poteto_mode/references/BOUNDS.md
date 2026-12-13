# Bounds for the upstream playbooks in this folder

These playbooks are adapted upstream pstack reference material (MIT; see
`THIRD-PARTY-NOTICES.md`). They do not override this fleet's gates:

- Merge, force-push, branch/worktree deletion, and any irreversible action
  still need the owner's explicit instruction for that job, whatever a
  playbook says about shipping or autopilot.
- Model routing named in playbooks does not happen on hosts without model
  selection; use the host default and say so.
- Playbooks reference upstream skills and scripts that are not included in
  this repository (for example arena, swarm, and watch-pr). Those references
  are absent pieces, not instructions to invent them.
- "Never ask a person" style worker guidance is bounded by the fleet rule:
  questions, problems, and approvals go to the owner.
