# pstack Technical Writing

Adapted for Muse from pstack 0.15.51 in github.com/cursor/plugins at commit 67f6abcbeaa4b549c30f7fd7074424b3f747dcab (MIT). Upstream skill: `skills/technical-writing/SKILL.md`.

## Write for first-read understanding

- Cut every word that does no work. Use the short everyday word. Write the real symbol, file, flag, or command name, not a synonym.

- Do not invent jargon. Say what a named pattern means the first time. When a rule makes a sentence worse, fix the sentence another way or leave it alone.

- Mix sentence lengths. Be specific: not "schema changes can cause issues" but "a column rename fails the build".

## Pick one Diataxis mode

- Tutorial: learning by doing, every step produces a visible result. How-to: steps to a goal, action only, competence assumed.

- Reference: facts for lookup, dry and complete, mirroring the structure of the thing described. Explanation: one bounded topic with context and tradeoffs. Opinion lives here only.

- Do not mix modes in one document. Split and link instead.

## Sentences and statements

- Talk to the reader as "you" in the present tense. Say who does what. Write instructions as commands, condition before instruction, common case first.

- No buzzwords, figurative language, "please", or "simply", "easy", "quickly" in a procedure. Do not pre-announce. Link with words that say where the link goes.

- Headings carry the point in sentence case. Numbered lists for sequences, bullets otherwise, items parallel. Code in code font, user interface elements in bold, serial commas, no "etc.".

- One instruction per sentence. Split instructions longer than about 20 words and other sentences longer than about 25. Put the warning or condition before the step it guards.

- Keep "the" and "a". One meaning per word, one word per action. Avoid "-ing" words where you can.

- Keep "only" and "not" next to the word they change. Break up long noun strings. Make every pronoun point at one obvious thing. Repeat the article in a series when it prevents a misread.

- Use periods, not semicolons or em dashes. Skip idioms, colloquialisms, Latin abbreviations, and metaphors.

## Repo specifics

- Apply the `pstack_unslop` skill to every document this skill touches.

- Pull request descriptions and commit messages are writing too. Every layer except Diataxis applies. Keep a pull request body readable in under a minute and link logs instead of pasting them.

- Write real paths. Make every count or tree claim true at the commit that lands it, with the command that regenerates it.

## Fleet slice restriction

- Use this skill only when your bot slice names it. In this fleet that is writer, writing from an existing artifact. Do not implement, and do not emit a reviewer verdict or a verifier result.
