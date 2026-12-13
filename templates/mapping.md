# Template: fleet mapping (routing table)

Copy this file into the workspace and fill it in locally. The filled mapping is the address book for peer calls. Keep it outside version control: real chat ids never enter a repository. This template ships with placeholders only.

Rules:

- One row per bot. Display name is the exact side chat name; slug is the stable identifier used in chains and file paths.
- Before any peer call, look up the peer's side chat id here. If a bot has no row or no chat id, say so to the caller and stop. Do not invent a chat id.
- Status moves from created, to bootstrap pending, to bootstrap verified with a date, only after the bot passes the verification checklist in `docs/setup-new-claude-account.md`.
- No rows for Gee (excluded), 薯仔, or 指揮塔 (retired).
- Record connected account names if useful (`<github-account>`, `<linear-workspace>`). Never record tokens, keys, passwords, or credential paths.

| Display name | Slug | Side chat id | Overlay | Status |
| --- | --- | --- | --- | --- |
| 探子（睇路唔吹風） | `scout` | `<chat-id>` | `bots/scout/claude-overlay.md` | created / bootstrap pending / verified <YYYY-MM-DD> |
| 架構（形未定唔好砌） | `architect` | `<chat-id>` | `bots/architect/claude-overlay.md` | created / bootstrap pending / verified <YYYY-MM-DD> |
| 計劃（排好先郁） | `planner` | `<chat-id>` | `bots/planner/claude-overlay.md` | created / bootstrap pending / verified <YYYY-MM-DD> |
| 施工（照紙開工） | `implementer` | `<chat-id>` | `bots/implementer/claude-overlay.md` | created / bootstrap pending / verified <YYYY-MM-DD> |
| 臨工（得呢一票） | `developer` | `<chat-id>` | `bots/developer/claude-overlay.md` | created / bootstrap pending / verified <YYYY-MM-DD> |
| 捉蟲（搵到先出招） | `debugger` | `<chat-id>` | `bots/debugger/claude-overlay.md` | created / bootstrap pending / verified <YYYY-MM-DD> |
| 文書（白紙黑字） | `writer` | `<chat-id>` | `bots/writer/claude-overlay.md` | created / bootstrap pending / verified <YYYY-MM-DD> |
| 驗貨（通唔通先講） | `reviewer` | `<chat-id>` | `bots/reviewer/claude-overlay.md` | created / bootstrap pending / verified <YYYY-MM-DD> |
| 核實（證據呢） | `verifier` | `<chat-id>` | `bots/verifier/claude-overlay.md` | created / bootstrap pending / verified <YYYY-MM-DD> |
| 背鍋俠（呢單我扛） | `project-owner` | `<chat-id>` | `bots/project-owner/claude-overlay.md` | created / bootstrap pending / verified <YYYY-MM-DD> |
| 指揮中心（我嚟排） | `dispatcher` | `<chat-id>` | `bots/dispatcher/claude-overlay.md` | created / bootstrap pending / verified <YYYY-MM-DD> |
| 新薯仔 (dormant) | `designer` | `<chat-id>` or `skipped` | `bots/designer/claude-overlay.md` | dormant / created / bootstrap pending / verified <YYYY-MM-DD> |
| 牛雜煲（朕是打雜） | `nine-cow` | `<chat-id>` | `bots/nine-cow/claude-overlay.md` | created / bootstrap pending / verified <YYYY-MM-DD> |

Local notes (accounts, install versions, dates). Placeholders only in the template; real values stay local:

- GitHub connector account: `<github-account>`
- Linear workspace: `<linear-workspace>`
- OpenSpec CLI version verified: `<version>` on `<YYYY-MM-DD>`
- pstack version converted: `<version>`
