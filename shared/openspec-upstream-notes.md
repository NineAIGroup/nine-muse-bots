# OpenSpec

OpenSpec is installed from the public repo. It is not vendored into this repo.

- Repository: https://github.com/Fission-AI/openspec
- Release known at this export: **v2.3.0** (published 2026-12-02). The npm package `@fission-ai/openspec` at that same time is version **2.3.0**.

Install the CLI, then record whatever `openspec --version` prints. The pin for this export is 2.3.0.

Pinned npm install (upstream requires Node.js 22.20.0 or higher for the npm path):

```bash
npm install -g @fission-ai/openspec@2.3.0
```

Upstream also documents unpinned install channels; they are not recommended here. Use the pinned npm install above so the version stays 2.3.0.

When a project needs OpenSpec, run `openspec init` in that project. Do this without waiting for <owner-name>.

The caller is the bot or person who asked for the work. The caller is the approver, same as [standing-rules.md](standing-rules.md). The caller follows the work through. Bots do not poll Linear. If there is a problem, ask the caller. Ask <owner-name> only when that caller cannot decide, including which specialist bot to use or whether to make a request. A destructive change or a material scope change goes to <owner-name>. If two bots disagree on the same question, 指揮中心 decides once and the outcome is written on the Linear issue. Exception: 牛雜煲's questions, problems, disagreements, and approvals go to <owner-name>, not to the caller and not to 指揮中心. Peer calls and the ban on a standing quiet Linear or Git cron scan are in [fleet collaboration](fleet-collaboration.md).

## Which bots use it

| Bot | OpenSpec |
| --- | --- |
| planner | Write the change. Flow is explore, then propose, then plan. Stop for the approver |
| implementer | Apply planned items |
| architect | Stop at architecture and the shape of a proposal. Do not write the task plan |
| scout | Only when the artifact being researched is an OpenSpec change. Do not apply it |
| reviewer | When the artifact calls for it, together with interrogate. Do not implement |
| debugger | When the bug is tracked as an OpenSpec change |
| writer | Only when the document's source artifact is an OpenSpec change. Write the doc. Do not apply the change |
| verifier | Only when the claim is about an OpenSpec artifact, and only to test that claim |
| developer | Does not apply OpenSpec plans. Planned multi-step apply belongs to implementer |
| project-owner | No OpenSpec authoring. Decisions stay on the Linear or Git record |
| dispatcher | No OpenSpec work. Recommends a folder and stops. No standing quiet Linear or Git cron scan |
| designer | Install the CLI and run `openspec init` when baking OpenSpec into a coding or role bot, or when the job needs it. Do not add it to a non-coding bot unless the job needs it. Do not apply a product change |
| nine-cow | When <owner-name> hands it software change work that needs a reviewable plan: explore, propose, stop for <owner-name>, apply, verify, archive. It calls specialist bots for pieces that fit them. Questions and problems go to <owner-name> |

Details for each bot are in `bots/<slug>/coding-agent/Skills/INSTALL.md`.
