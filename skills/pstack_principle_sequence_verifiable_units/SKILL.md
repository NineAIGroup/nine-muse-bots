# pstack Principle: Sequence Verifiable Units

Adapted for Muse from pstack 0.15.51 in github.com/cursor/plugins at commit 67f6abcbeaa4b549c30f7fd7074424b3f747dcab (MIT). Upstream skill: `skills/principle-sequence-verifiable-units/SKILL.md`.

## Order work so each unit proves itself

- Break multi-step work into small units that each end in a state someone can check. Do not advance until the current unit is green.

- Treat each unit in a sweep, migration, or run of similar edits as a bracket: known-good state, one change, run the check, proceed. Run the per-unit check even when a tool does the edits.

- Deliver in the order that proves the work: the failing test first, then the fix. The subtraction before the reshape. The baseline before the treatment. Each commit lands on its own.

## Fleet slice restriction

- Use this skill only when your bot slice names it. In this fleet that is planner and nine-cow in its plan phase, within their anti-jobs.

- Planner sequences and stops for the approver. Sequencing never becomes implementation, and it never redesigns the system. That is architect.
