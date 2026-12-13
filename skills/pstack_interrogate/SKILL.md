# pstack Interrogate

Adapted for Muse from pstack 0.15.51 in github.com/cursor/plugins at commit 67f6abcbeaa4b549c30f7fd7074424b3f747dcab (MIT). Upstream skill: `skills/interrogate/SKILL.md`. The upstream arena dependency and multi-model reviewer panel do not port to Muse. This adaptation keeps the method and drops model routing.

## Frame the scope

- Use the scope the caller names. Otherwise use the branch diff from its merge base with the base branch, through the working tree.

- Restate the intent in your own words from the caller's message, the commits, and the pull request description. Ask the caller when the intent is unclear.

## Fan out adversaries

- Spawn adversary subagents with `subagent.spawn`. Each adversary is your own review worker, never a named fleet bot. Model routing does not happen on this host, so say so instead of naming panel models.

- Give each adversary the scope, the intent, and this brief: break this change, prove each finding with a run against the real code such as a failing test, a repro script, or command output that shows the wrong behavior, and for a design or plan run a prototype or probe the current tree. Report each finding with a title, the exact command, the output it printed, and the output the intent requires. Leave out anything not run. No findings is a valid result.

- Keep repros out of the shared working tree when they would pollute it. Use a scratch folder and clean it up.

## Verify and report

- Rerun each finding's command yourself. Keep a finding only when the output shows the failure and the failure breaks the intent. Drop the rest and merge findings that share a root cause.

- Report the intent, the verified findings with command and outputs, and the dropped count per adversary with reasons. Say "no verified findings" when none survive.

- Report findings only. Do not apply fixes.

## Fleet slice restriction

- Use this skill only when your bot slice names it and the artifact calls for it. In this fleet that is reviewer. Interrogate never becomes implementation.
