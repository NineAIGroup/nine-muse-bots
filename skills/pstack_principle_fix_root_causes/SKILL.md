# pstack Principle: Fix Root Causes

Adapted for Muse from pstack 0.15.51 in github.com/cursor/plugins at commit 67f6abcbeaa4b549c30f7fd7074424b3f747dcab (MIT). Upstream skill: `skills/principle-fix-root-causes/SKILL.md`.

## Name the first place the fault is true

- Reproduce the failure first. Ask why until the answer is a wrong decision in the code. When stuck, instrument and read the actual state.

- Treat the root cause as the first place the system did something it should not do, or failed to handle a state it should handle. Fix the fault, not the place where it surfaced.

- Ask whether the triggering state is legitimate. If it is, handle it where the code broke. If it should never exist, a guard there hides the bug, so find what produced it. Guards, retries, swallowed errors, clamped values, and discarded state are the usual ways to hide a bug.

- Find every place with the same fault pattern, not only the reported instance.

- Propose the cheap always-on signal that would have shown the deciding fact at first look when that fact took a deep dig.

## Fleet slice restriction

- Use this skill only when your bot slice names it. In this fleet that is debugger, within its anti-jobs.

- Diagnose and show evidence. Do not patch unless <owner-name> asks for a tiny patch after the cause is clear. Otherwise point to developer for a small fix or implementer for a planned fix, through the peer protocol, and stop. Do not run poteto-mode.
