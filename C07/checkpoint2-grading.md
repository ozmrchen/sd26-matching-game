# Steven — C07 checkpoint feedback — 2026-08-14

**Commit graded: `af9f8b0` ("C07") · branch `checkpoint2` · graded against the C07-Reference-Godot pages**

## How to use this branch

- **Do not merge it.** Same rules as `checkpoint1` and `checkpoint-c06`: read this doc,
  make every fix on `main` in your own commits.
- This branch grades **C7 codes only** (naming · internal documentation · validation).
  Your C6 grading lives on `checkpoint-c06` and is unchanged.

## Score

| | |
|---|---|
| Cells claimed | **14 / 63** |
| Confirmed | 6 |
| Short (label present, evidence off-target) | 7 |
| Not found | 1 |
| **Provisional standing** | **≈ 6 / 63** |
| Quick wins available (see below) | → **~13** without writing new code |

## The headline: right comments, wrong numbers — and you deleted your best writing

Two things happened in the `C07` commit:

1. **Most new labels don't match the skill their number names.** The comments
   themselves are mostly accurate one-line function descriptions — genuinely good
   C722/C732 material — but they're filed under validation, naming and explain
   codes. `C753` on a function that *displays the score* earns nothing; the marker
   checks the number against the [lookup table](../README.md) every time.
2. **You deleted your strongest C7-2 evidence.** The old `deck.gd` header — *"The
   CSV is used as an external data source so card content can be changed without
   modifying the game logic"* — and the array-of-dictionaries-why and
   integer-why comments were exactly the *explain use of data* prose C743/C733
   ask for. They're one `git show` away (next actions, item 1).

The good news: the reference pages cite **your own base project** three times. The
exact lines that earn C724, C725, C734 and the C753 completeness check are sitting
in your files right now, unlabelled — see the free-marks list.

One more housekeeping point: the checkpoint sheet has **three boxes per code**
(`a`/`b`/`c`, one per nominated feature). Only `deck.gd` uses a suffix. Decide your
three nominated features and suffix every label so the marker knows which box to tick.

## Verdicts

| Code | Skill | Verdict | Student's line (file:line) | What's missing |
|---|---|---|---|---|
| C711 | identifies naming conventions | **EARNED** | "variables and functions snake_case; constants UPPER_SNAKE_CASE…" (game.gd:2–4) | — and it's true of the project: `flipped`/`card_flipped` past-tense signals, PascalCase classes, snake_case files |
| C712 | identifies functioning | **EARNED** | "chinese-english matching game: matching chinese and english word, get score feedback…" (game.gd:6–7) | true sentence; tidy the grammar before validation |
| C713 | identifies input data | **SHORT** | "Checks that the board can be filled with complete pairs." (game.gd:51–52) | that's a *check*, not the input list — the standard wants every input *named*: the CSV deck file and its rows, the `rows`/`columns` exports, card clicks |
| C723 | existence checking | **EARNED** | `if not FileAccess.file_exists(path):` (deck.gd:11) | the second C723 label (game.gd:63–65, on `pairs_to_find = deck.size() / 2`) is not an existence check — drop it, keep the deck.gd site |
| C731 | naming of interface controls | **SHORT** | "Connects game signals and button input to game functions." (game.gd:32–33) | comment is about signal wiring, not naming. Your evidence is `%ScoreLabel` `%TurnsLabel` `%MessageLabel` `%RestartButton` (game.gd:25–28) — purpose + type, PascalCase. Move the label there and say that |
| C732 | describes functionality | **EARNED** | "Loads card data from the CSV file and creates the deck." (game.gd:59–61) | nearly every function now carries an accurate one-liner — file those under C722/C732, because that's what they are |
| C733 | describes use of data | **SHORT** | "Resets the game, loads the CSV data, and builds the deck." (game.gd:40–41) | describes *behaviour* (C732), not what data stores or means. The deleted "Integer is appropriate because score is counted using whole numbers" was the real thing — restore it |
| C734 | evidence of code maintenance | **SHORT** | "Early returns prevent invalid card selections and make the code easier to maintain." (game.gd:73–75) | design rationale, not a recorded change. The reference page's own C734 example is in your file: the `is_instance_valid(first_card)` guard (game.gd:111) — the board-rebuilt-while-waiting fix. Label that line and restore its comment |
| C741a | naming of code structures | **SHORT** | "Repeatedly reads CSV rows until all available card data has been processed." (deck.gd:25–26) | comment describes a loop (C722 material), not naming. Point at `class_name Deck` (deck.gd:1) and the verb-named `load_csv` / `build` |
| C742 | explains functionality | **SHORT** | "Uses a separate function to handle successful matches." (game.gd:98–99); also home.gd:6–8 | says *what*, never *why* — that's describe, not explain. Why a separate function? (it mirrors `_handle_mismatch`, so match and mismatch stay symmetrical and the timer/await lives in one place) |
| C743a | explains use of data | **EARNED** | "The row data is checked before its values are accessed so that incomplete rows do not create invalid card records." (deck.gd:29–31) | your best comment — a real why. (board.gd:16–18 also claims C743 but only *describes* the pass-through — that's C733 material) |
| C744a | explains use of code structures | **EARNED** | "The shuffle operation randomises the order of available pair keys so that different pairs can be selected for each game." (deck.gd:55–57) | secure it by naming the alternative (without the shuffle, the same first N pairs appear every game). board.gd:24–26 claims C744 but "Loops through all existing child nodes and removes them" is pure *what* |
| C751 | naming on ALL elements | **SHORT** | "Clear names such as score and pairs_to_find make the win condition easy to understand." (game.gd:127–129) | praising two variables ≠ ALL elements — and the home scene fails the audit: `Home.tscn` (PascalCase file beside `main.tscn`/`card.tscn`) contains `Control`, `ColorRect`, `Label`, `Button`, `Button2`, `Button3` — all Godot defaults, the reference's named anti-pattern. `main.tscn` and `card.tscn` are exemplary; bring `Home.tscn` to their standard first |
| C753 | validates ALL inputs + reasonableness + completeness ✍️ | **NOT FOUND** | "Displays the current score and number of turns to the player." (game.gd:135–136) | the labelled function is *output display* — nothing to do with validation. You are much closer than this label suggests — see next actions |

## Unclaimed evidence — label these for free marks

The validation reference cites your base project by name; these are your lines:

- board.gd:35 `if child is Card:` earns **C724** (type check) — the reference's own
  real-world example of the `is` keyword. Add `# C724a — type check: only Card
  nodes are counted`.
- board.gd:10 `columns = maxi(1, column_count)` earns **C725** (range, clamp
  style) — the same pattern the reference cites from club-ladder. deck.gd:60–62
  (capping `pairs_needed` to `keys.size()`) is a second site.
- game.gd:111 `if is_instance_valid(first_card):` earns **C734** — restore the
  original "the board may have been rebuilt while we were waiting" comment.
- deck.gd:32 `if row.size() < 2: continue` is the reference's own **completeness**
  example (C753 material) — your C743a prose already sits on it; add the word
  *completeness*.
- game.gd:53 `if total_cards % 2 != 0:` is a genuine **reasonableness** rule
  (rows × columns must be even or pairs are impossible) — C753 material.
- card.gd:27 `image_path != "" and ResourceLoader.exists(image_path)` — existence
  checking on the image resource; a second C723 site.
- With C723 earned and C724/C725 labelled as above, **C735 and C745 become
  claimable** — you currently claim neither.

## Verb-ladder check (C7-2) and combination check (C7-3)

- **Ladder:** only deck.gd:29 and deck.gd:55 sit at *explain* (they answer why).
  Everything else labelled C742/C743/C744 currently sits at *describe* or below —
  at the 7–8 standard those claims are SHORT, though the same comments are solid
  C722/C732 evidence. C7-2 is 40% of the criterion; this is your biggest gap.
- **Combination:** no C735/C745 claimed, but the parts exist — existence (labelled),
  type and range (unlabelled, above). Consistency note: your checks reject via
  `push_error` (editor console) — the player never sees a message. One on-screen
  message via `message_label` would lift the standard.

## Top 3 next actions (biggest marks for least work)

1. **Restore the deleted why-comments** — zero new writing:
   `git show af9f8b0^:scripts/deck.gd` and `git show af9f8b0^:scripts/game.gd`,
   copy back the CSV-why, array-of-dictionaries-why and integer-why lines, label
   them C743/C733. They were your strongest C7-2 evidence.
2. **Re-aim every label so the number matches the skill** (use the README lookup
   table): C731 → the `%` control lines · C734 → the `is_instance_valid` guard ·
   C741 → `class_name Deck` / `load_csv` · C724 → `if child is Card` · C725 →
   `maxi(1, column_count)` · function one-liners → C722/C732. Suffix everything
   `a`/`b`/`c` by nominated feature.
3. **Write the sentences that open the top bands:** a real *why* on
   `_handle_match`/`_clear_selection` (C742/C744), and the C753 ✍️ reasonableness
   rule you already enforce — "a rows×columns board must hold complete pairs, so
   total cards must be even; half-empty CSV rows are skipped so a bad file cannot
   create broken cards" — written beside the checks. Then claim C735/C745, and
   rename `Home.tscn`'s default nodes before any C751 claim.

*Advisory only — marks are awarded live in Part B of the Live Coding Validation,
on a comment-stripped copy of one feature. Every claim here must be defendable
there, from memory.*
