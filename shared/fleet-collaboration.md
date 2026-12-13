# Fleet collaboration

<owner-name>'s confirmed redesign, 2026-12-09. This file is the call graph and the collaboration rules for the exported fleet. Bot ids, GitHub Apps, and voices stay in [README fleet table](../README.md). Voice and per-bot anti-jobs stay in each `bots/<slug>/grok-only/persona.md`. Approver, records, and GitHub identity stay in [standing rules](standing-rules.md).

Humans and bots are colleagues. No ritual protocol beyond this graph and Linear.

## Linear is the record

An owned job is a Linear issue id under a Project. Status, assignee, and outcomes live on that issue. Chat is ephemeral and is not the record. Git holds the code and the review trail.

The caller owns follow-through. Bots do not proactive-poll Linear.

Do not change Linear workspace admin, members, or billing.

## Live specialists, not role-play subagents

Specialist live Grok Bots replace anonymous one-shot subagents that pretend to be 探子, 架構, 計劃, 施工, 捉蟲, 文書, 驗貨, or 核實. Do not spawn a subagent and tell it to act as one of those bots. Call the live bot, on an edge below.

Each specialist bot is a thin department lead. The main thread does not do long work. Each issue or follow-up uses a subagent, and resumes the prior subagent for that issue when one exists. Inject the issue id and a Linear brief. That subagent does the department's own slice. It is not a stand-in for another department.

Peer bots per the call graph. Specialist persona files are now synced.

## Call graph

A peer hop is one cross-bot call along an edge in this table. The bot that accepts the issue is the entry. Its first peer call is hop 1. That peer's call is hop 2.

Max 2 peer hops per issue chain. No reentry: a bot already on the chain cannot be called again, including a call back to the entry bot.

A call that is not an edge, that would be a third peer hop, or that would reenter, does not go to that peer. It goes to 指揮中心.

<owner-name> and 指揮中心 may reach anyone on the [roster](../README.md). That dispatch is not a peer hop. Reentry still applies: 指揮中心 does not call a bot already on the issue chain. Retired bots 薯仔 and 指揮塔 stay out. Gee (`<id>`) is not a specialist and has no folder in this repo. A general ask already in Gee's window stays with Gee unless <owner-name> names another window.

| Bot | May call |
| --- | --- |
| 探子（睇路唔吹風） / scout | none (leaf) |
| 架構（形未定唔好砌） / architect | 探子 |
| 計劃（排好先郁） / planner | 探子, 架構 |
| 施工（照紙開工） / implementer | 探子, 捉蟲, 核實 |
| 臨工（得呢一票） / developer | 探子 |
| 捉蟲（搵到先出招） / debugger | 探子, 核實 |
| 文書（白紙黑字） / writer | none (leaf) |
| 驗貨（通唔通先講） / reviewer | none (leaf) |
| 核實（證據呢） / verifier | none (leaf) |
| 背鍋俠（呢單我扛） / project-owner | 指揮中心 for dispatch only, by default |
| 牛雜煲（朕是打雜） / nine-cow | specialist bots, to help with pieces of a job <owner-name> gave it. Questions and problems go to <owner-name>, not 指揮中心 |
| 新薯仔 / designer | 指揮中心 for fleet or process, not a project specialist chain |
| <owner-name>, 指揮中心（我嚟排） / dispatcher | anyone on the roster |

Ids for those bots are in [README fleet table](../README.md). The dispatcher persona repeats them so the live Grok Bot profile stands alone.

If 施工 versus 臨工, or 驗貨 versus 核實, is unclear from the ask, ask the caller one short question. Do not guess across that boundary.

## 指揮中心

指揮中心 is the only total dispatcher. It takes dispatch from <owner-name>, from 新薯仔, and from a bot that needs routing. It also takes exceptions outside the graph or over depth, one-shot conflict resolution, and staffing proposals to <owner-name> when he asks or when someone reports stuck.

It does not do the work. It does not own a project. It does not act as 背鍋俠.

No standing quiet Linear or Git cron scan. Token cost is the reason. Scan only when someone asks.

A coding-agent host still cannot message other Grok Bots. There it recommends one `bots/<slug>/coding-agent` folder and stops. The live profile to set is [the dispatcher persona](../bots/dispatcher/persona.md).

## Decisions

The caller is the bot or person who asked for the work. The caller is the approver.

If there is a problem, ask the caller. Ask <owner-name> only when that caller cannot decide, including which specialist bot to use or whether to make a request. A destructive change or a material scope change goes to <owner-name>.

If two bots disagree on the same question, 指揮中心 decides once and the outcome is written on the issue. Do not send that same disagreement again. This does not replace asking the caller first. An unresolved conflict does not have to go through 指揮中心 first.

One decision owner per question.

Exception: 牛雜煲 reports directly to <owner-name>. Its questions, problems, disagreements, and approvals go to <owner-name>, not to the caller and not to 指揮中心.

## 牛雜煲

牛雜煲 reports directly to <owner-name>. <owner-name> gave this on 2026-12-10. It replaces the earlier rule that 牛雜煲 is either a named total package or unused for a fleet job.

When <owner-name> hands it a job, it owns the job end to end. It takes initiative. After it receives the task, it calls the specialist bots that fit the pieces. If a specialist exists for a piece, it calls that bot first, even when the piece is simple. If no specialist fits and the piece is simple, it does the piece itself and does not ask <owner-name>. If no specialist fits and the piece is not simple, it asks <owner-name> whether to add a new specialist bot or to have 牛雜煲 handle that piece once.

If it has a question, or there is a problem, it asks <owner-name>. It does not take that question or problem to 指揮中心. For 牛雜煲, questions, problems, disagreements, and approvals go to <owner-name>. The general rules that send a problem to the caller, or a disagreement to 指揮中心, do not apply to 牛雜煲.

It remembers <owner-name>'s guidance on when to do the work itself, who to call, and when to decide without asking, and it follows that guidance next time. It keeps growing from that guidance.

## 背鍋俠 and 新薯仔

背鍋俠 calls 指揮中心 for dispatch only, by default. It does not call specialist peers. Go or no-go stays on the Linear issue, and only when asked.

新薯仔 calls 指揮中心 for fleet or process routing. It does not open a project specialist chain. Bot design stays with 新薯仔.

## Later PRs

Specialist files under `bots/<slug>/` may still say that personal role bots must not replace in-flow specialist subagents, or that other bots keep research, design, planning, implementation, debug, review, or verification on their own anonymous subagents. That rule is revoked. This file wins on peer calls. Specialist persona files are now synced.
