# Setup in a new Muse account

Rebuild the thirteen-bot fleet from zero in a fresh Muse account. Follow the steps in order.

Honest scope: this procedure has not been tested end to end in a fresh account. It was written from one working fleet, so it is generic in structure but owner-shaped in detail. Placeholders such as `<owner-name>`, `<github-account>`, `<github-org>`, and `<linear-workspace>` mark values from the original fleet that you must replace with your own, locally, and never commit filled in. Chat language, standing rules, and the sole-interface design are the original owner's choices; change them deliberately in the files before bootstrap if they do not fit you, rather than discovering the mismatch after thirteen bots have memorised them.

Placeholders used below:

| Placeholder | Meaning |
| --- | --- |
| `<workspace>` | The account's persistent workspace folder |
| `<custom-skills>` | The account's custom-skills folder |
| `<github-account>` | GitHub account the connector signs in as |
| `<github-org>` | Organisation that owns the fleet repositories, if any |
| `<linear-workspace>` | Linear workspace the connector connects to |
| `<chat-id>` | One side chat's id, recorded in the local mapping only |
| `<slug>` | A bot slug, for example `writer` |
| `<display-name>` | A bot display name, for example 文書（白紙黑字） |
| `<role>` | A bot role, for example Document writer |
| `<owner-name>` | Name the bots use for the human owner; fill in your own |

Steps marked **human approval** need a person to click, grant, or confirm. An agent prepares everything around them and stops at the gate. Do not work around a declined approval.

## 0. Prerequisites

- A Muse account with side chats, a persistent workspace, custom skills, and connectors.
- This repository checked out or copied into `<workspace>/nine-muse-bots/`.
- A GitHub account (`<github-account>`) with access to the repositories the fleet will work on.
- A Linear workspace (`<linear-workspace>`) for the fleet record.
- Node.js 22.20.0 or higher, for the OpenSpec CLI.

Decide the order of bot creation before starting. Piloting one leaf bot first (scout is a good pilot: read-only, no peers), verifying it, then creating the other twelve is the proven path. Creating all thirteen at once also works if the verification checklist in step 9 is applied to each.

## 1. Connect GitHub and Linear

Only nine-cow will use GitHub and Linear. Connect GitHub once; set up linear-cli for Linear.

1. Open the GitHub connector setup and sign in as `<github-account>`. **Human approval:** OAuth sign-in and consent.
2. Select which repositories the connection may access. **Human approval:** repository selection. Grant the fleet repositories and the project repositories nine-cow must read and write. Repository access still depends on this selection later; a missing repository is reported, not worked around.
3. Install linear-cli and authenticate it, in a dedicated folder, to the Linear workspace the owner chose (`<linear-workspace>`) as the fleet agent account. **Human approval:** API key creation and entry through secure storage. Nine-cow must not use a Muse Linear connector; its only Linear route is this CLI, always invoked by explicit path from the authenticated folder (a bare `linear` on PATH may resolve to a connector).
4. Verify `linear-cli auth whoami` (explicit path, authenticated folder) shows the fleet agent account and workspace. Note the account names in the local mapping notes. Do not write tokens or keys into this repository.
6. If a fleet repository must be created under `<github-org>`, check organisation admin permission first. **Human approval:** organisation admin grant, or an admin creates the repository. Without it, repository creation fails with a permission error; stage files locally and report the block instead of retrying.

Write approvals stay on. Each GitHub write by nine-cow may need a human to approve it in the host interface. That is expected, not a setup failure.

## 2. Install skills

1. Copy every folder under `skills/` in this repository into `<custom-skills>/`, keeping folder names. Expected skills include the `pstack_*` conversions (prove-it-works, architect, fix-root-causes, sequence-verifiable-units, unslop, interrogate, technical-writing, make-bot-ui, poteto-mode) and `openspec_workflow`.
2. Verify each skill is findable with skill search by its name. A skill that cannot be found is not installed; fix the copy before continuing.
3. Read one converted skill and confirm it states its fleet slice restriction: which bots may use it, and that anti-jobs override it.
4. Install the OpenSpec CLI, pinned: `@fission-ai/openspec@2.3.0`. Run `scripts/install-openspec.sh` from this repository: it installs under `<workspace>/tools/openspec` and links `~/.local/bin/openspec`, so it survives machine replacement instead of a global prefix. Equivalent manual command: `npm install --prefix <workspace>/tools/openspec @fission-ai/openspec@2.3.0`.
5. Run `scripts/verify-openspec.sh` (or `~/.local/bin/openspec --version`) and confirm it prints `2.3.0`. Record the version in the local install notes.
6. Do not run `openspec init` in the home directory or an unrelated folder. It runs inside a real project, only when a job needs it.

Known gap: the designer's "Design a Grok Bot" skill has no recorded source and is not in `skills/`. Do not guess a URL or substitute another skill. Designer works from its persona, standing rules, and overlay, and says the source is missing when it matters.

## 3. Place bot files and overlays

1. Keep this repository at one stable root: `<workspace>/nine-muse-bots/`. All canonical paths in overlays and templates are relative to that root (`bots/<slug>/...`, `shared/...`). Do not copy `bots/` or `shared/` to a second location; two copies drift. The only copies are the skills in step 2, which the host loads from `<custom-skills>/` (typically `~/workspace/custom-skills/`).
2. Confirm the shared files are present: standing rules, fleet collaboration (call graph), peer protocol, pstack upstream notes, OpenSpec upstream notes.
3. Confirm each overlay names its eight canonical files in read order and carries the dated sole-interface amendment (nine-cow only for GitHub and Linear). An overlay without that amendment will teach the bot the old credential-stop rule; fix the file before bootstrap. Warning: persona and standing-rules files still contain older per-bot-key sentences from the Grok original. The amendment overrides them. If a bot quotes the old rule during bootstrap, that is a verification failure, not a second rule to layer.
4. Keep originals and overlays separate. Do not edit persona or brief files to record Muse platform facts; that belongs in the overlay.

## 4. Create the side chats

First create the local mapping file, before any bootstrap: copy `templates/mapping.md` to `<workspace>/nine-muse-bots/mapping.md` (gitignored, local only). Bootstrap reads it as canonical file 7, so it must exist first; fill each row as its chat is created.

Then create one side chat per bot (host UI or the chat-creation tool), named with the exact display name. Creating a chat returns its chat id; record it in the mapping immediately. If the tool does not return an id, read it from the host chat list by exact chat name. Never guess an id.

探子（睇路唔吹風）, 架構（形未定唔好砌）, 計劃（排好先郁）, 施工（照紙開工）, 臨工（得呢一票）, 捉蟲（搵到先出招）, 文書（白紙黑字）, 驗貨（通唔通先講）, 核實（證據呢）, 背鍋俠（呢單我扛）, 指揮中心（我嚟排）, 新薯仔, 牛雜煲（朕是打雜）.

Do not create chats for Gee (excluded), 薯仔, or 指揮塔 (retired). 新薯仔 / designer is dormant and not currently in use: create its chat only if you want the full roster present, verify it the same way, and do not dispatch work to it. Skipping it leaves a twelve-bot active fleet; note the skip in the mapping.

Record each new chat's id immediately in the local mapping created above. A chat id that is not recorded forces a search later, and a guessed chat id sends peer calls to the wrong window.

## 5. Bootstrap each bot

For each bot, fill in [../templates/bootstrap-message.md](../templates/bootstrap-message.md) with that bot's display name, slug, role, chat id, and canonical paths, then send it as the first instruction in the bot's chat. The bootstrap tells the bot to:

1. Read its eight canonical files in order. Identity comes from the files, not from the bootstrap message.
2. Verify its skill slice: read each named skill file, and run `openspec --version` if its slice uses OpenSpec.
3. Write its side-chat memory (step 6).
4. Reply with a confirmation checklist: name and role, anti-jobs, allowed peers and the return rule, skill slice and versions, the external-interface rule, memory path, and compaction recovery. The reply also states which Grok features and model routing did not port.
5. Do no job, check no external service, and start nothing unsolicited during bootstrap.

Bootstrap one bot, verify it (step 9), then continue with the rest. If the pilot's checklist is wrong, fix the files or the template before multiplying the error across thirteen chats.

## 6. Write side-chat memory

Each bot writes its own memory file at `~/side-chats/<chat-id>/MEMORY.md` (create the directory if the host has not), from [../templates/side-chat-memory.md](../templates/side-chat-memory.md), filled with its identity: name, slug, role, anti-jobs, voice, wake, method, peer limits, skill slice, external-interface rule, canonical paths, and the compaction recovery rule.

Check the written file by reading it back. Confirm it contains no token, key, password, personal email address, or credential path. The chat id may appear in the bot's own local memory; it must never be copied into a repository.

## 7. Complete the mapping

The mapping file was created in step 4, before bootstrap. By now every row should carry display name, slug, side chat id, overlay path, and status (created, bootstrap pending, bootstrap verified, with date).

Keep the filled mapping in the workspace, outside version control. The repository holds only the placeholder template. Update a row's status only after that bot passes step 9.

## 8. Smoke-test peer calls

After at least nine-cow and one leaf bot are verified:

1. Give nine-cow a small real job that needs one specialist piece, with the external artifact included or fetched by nine-cow first.
2. Confirm the peer call follows [../templates/peer-call.md](../templates/peer-call.md): caller, entry bot, chain, hop 1 of 2, job inside the receiver's slice, record or "no record yet" with reason, context with paths, report-back address, limits.
3. Confirm the specialist returns to nine-cow's chat with the peer return marker, following [../templates/peer-return.md](../templates/peer-return.md), and does not only reply in its own chat.
4. Confirm the specialist did not touch GitHub or Linear, and that any posting is done by nine-cow, labelled with the originating bot. **Human approval:** the write approval prompt, if the host shows one.
5. Confirm the chain stops: no third hop, no reentry, no leaf bot placing a peer call.

## 9. Per-bot verification checklist

A bot is verified only when every line holds. Record the result in the mapping status.

- [ ] Chat name is the exact display name; slug and role match the overlay.
- [ ] The bot read all eight canonical files and can name them in order.
- [ ] Anti-jobs are stated correctly, including what it refuses and where it points that work.
- [ ] Allowed peers match the call graph. Leaf bots state none.
- [ ] The return rule is stated: results go back to the caller chat with the peer return marker.
- [ ] Skill slice matches the overlay and install notes; skill files were read; `openspec --version` prints `2.3.0` where the slice uses OpenSpec.
- [ ] External-interface rule is the amended one: nine-cow only reads and writes GitHub and Linear; this bot is internal only, not even reads. Nine-cow states the reverse for itself, plus labelling and the merge gate.
- [ ] Side-chat memory exists, was read back, and matches the files.
- [ ] Compaction recovery is stated: re-read canonical files before substantive replies; files win over summaries.
- [ ] Non-ported Grok features are acknowledged: teammates, routines, draft cards, spoken voice, model routing. The bot does not claim a routed model.
- [ ] Standing rules are acknowledged: Cantonese chat with apt emoji, address <owner-name> by name, no proactive checking, no proactive reminders, no standing scan.
- [ ] Bootstrap did no job and checked no external service.

## 10. Common failures and handling

| Failure | Cause | Handling |
| --- | --- | --- |
| Bot states the old credential-stop rule | Overlay lacks the sole-interface amendment, or bootstrap read a stale file | Fix the overlay, re-send bootstrap, re-verify. Do not layer both rules |
| Bot claims a routed model or a spoken voice | Persona text copied without the platform adaptation | Point at the overlay's non-ported list; correct side-chat memory |
| Peer call sent to the wrong chat | Mapping row missing or chat id guessed | Stop, fix the mapping from the real chat list, resend once with the correct address |
| Specialist reads a pull request or issue itself | Internal-only rule not in memory or not verified | Correct memory, re-verify, and route the fetch through nine-cow |
| Result posted without an originating-bot label | Nine-cow posted before the return named its source | Edit or follow up the post with the label; tighten the return template use |
| Skill not findable | Copy landed in the wrong folder or name changed | Recopy from `skills/`, keep folder names, re-run skill search |
| `openspec --version` missing or wrong | CLI not installed, or path link broken | Re-run scripts/install-openspec.sh (pinned version under <workspace>/tools/openspec); use the full path until the link is fixed |
| Repository not visible to the connector | Repository selection did not grant it | **Human approval:** extend the selection. Report the gap meanwhile; do not use another account |
| Repository creation refused | No organisation admin permission | **Human approval:** admin grants permission or creates it. Stage locally and report |
| Linear write refused | Write scope not granted, or approval declined | **Human approval:** grant scope or approve the write. Do not post from a specialist chat instead |
| Bot does another bot's job | Anti-jobs not read, or skill line widened the slice | Stop the job, return it to the caller, re-verify anti-jobs against the persona |
| Identity drift after compaction | Bot acted from the summary | Trigger recovery: re-read canonical files, fix memory, restate limits before continuing |
| Designer asks for its missing skill | "Design a Grok Bot" source unrecorded | State the gap. Design from persona, standing rules, and overlay. Never guess a URL |

## 11. Finish

The fleet is set up when every active row in the local mapping reads bootstrap verified (thirteen rows, or twelve plus a noted designer skip), the peer smoke test passed, and nine-cow has completed one labelled external post under human write approval. From there, day-to-day use follows [operations.md](operations.md): orders go to nine-cow or directly to a specialist, peer calls stay inside the graph, and merge waits for <owner-name> to explicitly ask.
