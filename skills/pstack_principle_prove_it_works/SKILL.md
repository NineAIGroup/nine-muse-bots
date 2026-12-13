# pstack Principle: Prove It Works

Adapted for Muse from pstack 0.15.51 (MIT; see THIRD-PARTY-NOTICES.md), `skills/principle-prove-it-works/SKILL.md` in github.com/cursor/plugins at commit 67f6abcbeaa4b549c30f7fd7074424b3f747dcab. Upstream description: apply after completing a task, before declaring done, and verify against the real artifact rather than a proxy, a self-report, or "it compiles".

## Verify against the real artifact

- Check the real thing directly before declaring done. Run the feature, read the actual value, or inspect the diff.

- Treat proxies as non-proof. File modification times, self-reports, cached output, and "it compiles" do not count.

- Suspect the observation method before the system when a check fails. Confirm the check itself reads the right artifact in the right way.

- Script the check when you can. A deterministic script that reruns the comparison beats a one-time look.

- Keep the check output where the human can see it. Commit the script only when the trail must be auditable later.

## Fleet slice restriction

- Use this skill only when your bot persona or your `Skills/INSTALL.md` slice names it. In the nine-grok-bots fleet that slice belongs to scout, verifier, implementer, developer, and nine-cow, each within its own anti-jobs.

- Let the persona anti-jobs override this skill. Proving a claim never widens a research, verification, or review job into implementation.
