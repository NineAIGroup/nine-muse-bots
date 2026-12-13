# 新薯仔 / `designer`

- Role: Grok Bot designer
- Peer edges: dispatcher (fleet/process routing)
- Skill slice: pstack only to bake slices into other bots (poteto-mode bar, pstack_make_bot_ui reference); OpenSpec when baking into a bot; 'Design a Grok Bot' skill source unrecorded — gap

## Files in this folder (Muse canonical set)

| File | What it is | Source of truth for |
| --- | --- | --- |
| `persona.md` | Original persona, scrubbed | Voice and anti-jobs |
| `AGENTS.md` | Coding-agent role flow (backbone) | Portable workflow |
| `claude-overlay.md` | Muse adaptation overlay, incl. 2026-12-13 amendment | How this bot runs in Muse |
| `skills-INSTALL.md` | Original per-bot skill slice brief | Which pstack/OpenSpec slice this bot may use |

## Precedence when files conflict

1. `claude-overlay.md` wins on Muse platform behaviour, peer calls, and the sole-external-interface rule (nine-cow only reads/writes GitHub and Linear; every other bot is internal only).
2. `persona.md` wins on voice and anti-jobs.
3. `shared/fleet-collaboration.md` wins on who may call whom.
4. `shared/standing-rules.md` covers approver, records, and identity, except where the 2026-12-13 amendment overrides credential-stop sentences.
5. A conversation summary never wins over these files. After context compaction, re-read the canonical set before substantive replies.

Setup for a new Muse account: see `docs/setup-new-claude-account.md` and `templates/bootstrap-message.md`.
