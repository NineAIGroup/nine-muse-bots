# pstack Architect

Adapted for Muse from pstack 0.15.51 in github.com/cursor/plugins at commit 67f6abcbeaa4b549c30f7fd7074424b3f747dcab (MIT). Upstream skill: `skills/architect/SKILL.md`.

## Sketch the shape before code

- Trace every system the change touches before writing code.

- Sketch two different shapes, covering types, signatures, and module boundaries.

- Pick the shape where each piece of state has one owner, each task has one way to do it, and callers need to know least. Show the tradeoff you actually chose.

- Redesign instead of patching when workarounds repeat.

## Fleet slice restriction

- Use this skill only when your bot slice names it. In this fleet that is architect, within its anti-jobs.

- Stop before code. The upstream line about staying in the loop while implementation fills in does not apply to architect. Do not write a schedule or task list, and do not start arena. A large or contested design goes back to the caller or dispatcher instead of widening this job.
