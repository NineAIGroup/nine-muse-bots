# OpenSpec Workflow

OpenSpec is a CLI, not a Muse plugin. Version 2.3.0 of `@fission-ai/openspec` is installed at `~/workspace/tools/openspec` and linked as `~/.local/bin/openspec`. Run `~/.local/bin/openspec --version` to confirm before relying on it, and use the full path because a fresh shell may not have `~/.local/bin` first on PATH.

## Use it inside a project

- Run `~/.local/bin/openspec init` inside the project that needs OpenSpec, only when the work needs it. Do not initialise OpenSpec in the home directory or in an unrelated folder.

- Follow the flow the artifact calls for: explore, then propose, then plan, then stop for the approver, then apply, then verify, then archive. The caller is the approver.

- Read `skills/INSTALL.md` for the fleet rules and version pin before starting OpenSpec work for a nine-grok-bots bot.

## Fleet slice restriction

- Planner writes the change and stops for the approver. Implementer applies planned items. Architect stops at architecture and the shape of a proposal.

- Scout, reviewer, debugger, writer, and verifier touch OpenSpec only when the artifact in front of them is an OpenSpec change, and only within their own anti-jobs. Scout reads it and does not apply it.

- Developer, project-owner, and dispatcher do not use OpenSpec for their roles. Designer and nine-cow use it only in the cases their `Skills/INSTALL.md` names.

- Let the persona anti-jobs override this skill. OpenSpec never widens a job into another bot's work.
