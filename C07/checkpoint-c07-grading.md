# Steven — C07 checkpoint feedback — 2026-08-16

**Graded at `2f7837a` ("C07-2.0") · branch `checkpoint-c07` · date 2026-08-16**

**Policy: accept-all.** The artefact is graded as submitted. No ownership discount, no
AI discount, no speculation about authorship — most students use assistance and it is
assumed equally for all. Building on the studied projects (`tile-matching-game`,
`club-ladder`, `connect-go-dots`) is explicitly legitimate. Authenticity is tested only
at the supervised Live Coding Validation, where every claim below must be defended live.

**Score: 24 labels across 15 codes → 8 EARNED + 7 SHORT + 0 NOT FOUND ·
formal cells claimed: 7/63** (`a` 4 · `b` 3 · `c` 0).

This is the first graded C07 round — there were no C7 labels before this weekend, so
there is no "what changed" section. Everything below is graded fresh.

---

## The one fact that frames this round

**Sixteen of the 24 labels carry no `a`/`b`/`c` suffix, so they cannot be entered on the
checkpoint sheet at all.**

The sheet has three boxes per code — `C711a` / `C711b` / `C711c`, one per nominated
feature, 63 marks. A bare `## C732:` or `# C742` names a code but not a box. Nine of the
fifteen codes claimed — **C711, C712, C731, C732, C733, C734, C735, C742, C753** — appear
*only* as bare labels, so nine codes have no mappable cell anywhere in the project, five
of them EARNED on substance.

That is the largest single gap in this submission and it is pure clerical work. The
verdicts below grade the *evidence*, on the assumption the suffixes get added; but as the
file stands today a marker walking the sheet has 7 cells to tick, not 24.

Separator style is also inconsistent — `## C711 —`, `## C712:`, `# C723a` (nothing),
`## C725b :` (space before the colon), `# C724a —`. Pick one form and use it everywhere.
One genuine improvement on the C06 round: **every label is findable by a plain `# C7`
grep.** No `#C7`-unspaced or missing-`C` labels this time. Keep that.

---

## Verdicts

One row per claimed code, graded at its **strongest** site. Where a code is claimed at
several sites, the weaker sites are named in the last column.

| Code | Skill | Verdict | Student's line (file:line) | What's missing |
|---|---|---|---|---|
| C711 | identifies naming conventions | **EARNED** | `## C711 — naming conventions in this project:` / `## variables and functions snake_case; constants UPPER_SNAKE_CASE;` / `## classes and nodes PascalCase; signals snake_case, past tense` (game.gd:2–4) | — Standard is "the convention written down where the marker can find it", and it is. Audited it against the code: variables ✓, `const DEFAULT_FLIP_DELAY` ✓, `class_name Deck/Board/Card` ✓, `signal card_flipped` / `flipped` past tense ✓. Add the `a` suffix. This is also the sentence you open the live naming audit with — learn it |
| C712 | identifies functioning ✍️ | **EARNED** | `## C712: chinese-english matching game: matching chinese and english word,` / `## get score feedback and have a clear homepage.` (game.gd:6–7) | — a true sentence about your program's purpose = the page's tick line. ✍️ satisfied: real prose, not a bare label. Add the suffix |
| C723 | existence checking | **EARNED** | `if not FileAccess.file_exists(path):` (deck.gd:11) under `# C723a — Checks whether the specified CSV file exists before attempting to open and read the file.`; and `var has_image := image_path != "" and ResourceLoader.exists(image_path)` (card.gd:27) under `## C723b:` | — two live cells, both fire. **But the `C723a` label at game.gd:59 is on `pairs_to_find = deck.size() / 2` — that is not a validation check of any kind.** Two codes claiming to be `C723a`, one of which isn't validation, is the kind of thing a marker hits first. Delete the game.gd:59 claim |
| C724 | type checking | **SHORT** | `if child is Card: # C724a — type check: only Card nodes are counted` (board.gd:37) | **The check can never fire.** It lives inside `func cards()` (board.gd:34), and `cards()` is called from nowhere in the project — verified, the only occurrence of `cards()` is its own definition. The brief is explicit: "a validation that can never fire (dead code, unreachable branch) earns nothing". The line itself is textbook — it is the reference page's own named example — so the fix is to give `cards()` a job, not to rewrite it. See Top 3 |
| C725 | range checking | **EARNED** | `columns = maxi(1, column_count)` (board.gd:12) under `## C725b : Range validation` / `## Ensures column count is never less than 1 — prevents invalid layout.` | — the C725 page names `maxi(1, column_count)` by name as "the accept-and-correct cousin of reject-and-message". It fires (`build()` is called from game.gd:64). Two caveats that cap it when it feeds C745/C753: it enforces a **floor only, no ceiling**, and it **silently corrects** — the page's own line is "for user input, prefer the message". The limit `1` is also a bare literal where the page wants a named constant. Duplicate bare `# C725` on the same line — delete one |
| C731 | naming interface controls | **SHORT** | `@onready var message_label: Label = %MessageLabel ## C731:` (game.gd:28) | Standard: "**every** control in the picked feature's scene named purpose + type — the audit will open your scene tree and look." I opened it. **`Home.tscn` is 100% Godot defaults: `Control`, `ColorRect`, `Label`, `Button`, `Button2`, `Button3`** — the page's named anti-pattern, verbatim. `card.tscn` has `Word` (a Label), `Picture` (TextureRect), `Back` (Panel), `Face` (VBoxContainer) — PascalCase but no control type. `main.tscn`'s `ScoreLabel` / `TurnsLabel` / `MessageLabel` / `RestartButton` are exactly right — copy that pattern into the other two scenes. *(Side note: the prose on this label describes signal wiring, not naming. C731 isn't ✍️ so it doesn't change the verdict, but it will confuse a marker.)* |
| C732 | describes functionality ✍️ | **SHORT** | `## C732:` / `## Loads card data from the CSV file and creates the deck.` (game.gd:55–56) | The prose is real and accurate — but the tick is "**every function in the picked feature** has a doc line that describes its job accurately". Five of `game.gd`'s eight functions have no doc line at all: `_ready()` (:31), `start_new_game()` (:37), `_on_card_flipped()` (:68), `_check_for_win()` (:120), `update_labels()` (:125). This label also sits on two statements *inside* a function rather than on a function. One sentence above each of those five closes it |
| C733 | describes use of data ✍️ | **EARNED** | `## C733:` / `## "Integer is appropriate because score is counted using whole numbers"` above `score = 0` (game.gd:38–40) | — a why-this-type sentence, which the page names as C733 evidence directly ("the why-this-type comments C6 asked for are C733 evidence too"). **Move it to the declaration** `var score: int = 0` (game.gd:17), which is currently bare — that is where the page puts its example and where the audit will look. Drop the stray quotation marks; they read as a quote rather than your documentation |
| C734 | evidence of code maintenance ✍️ | **EARNED** | `if is_instance_valid(first_card): # C734: The board may have been rebuilt while we were waiting` (game.gd:105) | — a guarded edge case with the reason recorded = the page's tick line. Note this sentence is the reference page's worked example word for word; at Part B you will be asked *which* bug it guards against, so make sure you can answer "the timer awaits for 1.2s and the board can be rebuilt in that gap, leaving `first_card` freed" |
| C735 | two validation checks | **SHORT** | `if header.size() < 2:` (deck.gd:22) under `## C735:` / `## Validates CSV data using existence and completeness checks before it is used to create cards.` | C735 is **two of the three *named* checks** (existence, type, range) working on real inputs. `load_csv()` has existence (`file_exists`, `pair == ""`) and completeness (`header.size() < 2`, `row.size() < 2`) — and the reference page classifies `row.size() < 2` as a **completeness** check, a C753 ingredient, not one of the three. There is **no type check anywhere in `load_csv()`**. One line — `if not row[0].is_valid_int()` on a numeric field, or a `.is_valid_float()` guard — turns this into real C735 |
| C742 | explains functionality ✍️ | **EARNED** | `## C742:` / `## Uses a separate function so match and mismatch handling` / `## follow the same structure and the main function stays clear.` above `func _handle_match()` (game.gd:91–94) | — answers *why this shape*, not what it does: symmetry with `_handle_mismatch()` and keeping the caller readable. That is the 7–8 verb. **The second C742 claim, home.gd:6–8 ("Changes the current scene to the main game scene when the button is pressed"), is pure *what* — it sits at C732, not C742.** Relabel it |
| C743 | explains use of data ✍️ | **EARNED** | `# C743a` / `# The row data is checked before its values are accessed so that` / `# incomplete rows do not create invalid card records.` above `if row.size() < 2:` (deck.gd:30–33) | — explains why the check must precede access, by naming the failure it prevents. Clears the 7–8 verb. **Three weaker C743 sites say only *what*** and sit at the C733 rung: game.gd:101 ("Uses the selected card data to reset an unsuccessful match"), deck.gd:34 ("Skips incomplete CSV rows"), board.gd:18 ("Passes the pair identifier, text and image data … into the card object"). Relabel all three `C733b/c` and they earn instead of missing |
| C744 | explains use of code structures ✍️ | **SHORT** | `# C744a` / `# The shuffle operation randomises the order of available pair keys` / `# so that different pairs can be selected for each game.` above `keys.shuffle()` (deck.gd:58–61) | The comment explains, but **`keys.shuffle()` is a single library call, not a code structure.** C744 wants the *why* behind a function signature, a loop or a class. The near-miss is instructive: your other C744 (board.gd:26, `for child in get_children():`) targets a real structure but only *describes* it. Neither site closes both halves. `static func build(cards: Array, pairs_needed: int)` (deck.gd:49) is sitting right there — explain why the pair count is handed **in** rather than read from a global, and that is C744 |
| C745 | all three validation checks | **SHORT** | `## C745b: Validation before processing` / `## Rejects input if already face-up or already matched.` above `if is_face_up or is_matched:` (card.gd:50–52) | C745 is **all three named checks** — existence → type → range — on one real input. This is a single state guard on two booleans, and it is none of the three. The page's worked example is `validate_top_up()`: `text == ""` → `is_valid_float()` → `amount > MAX_TOP_UP`. Build one function like it on one real input and label it once |
| C753 | all inputs + reasonableness + completeness ✍️ | **SHORT** | `if total_cards % 2 != 0:  ## C753: Checks that the board size is reasonable and can form pairs.` (game.gd:49) | **The reasonableness rule is genuinely there** — `rows × columns` must be even or the board cannot be filled with pairs, a real cross-field rule, and that is the hardest of the three ingredients. What is missing is **all relevant inputs**: nothing validates `rows` (`columns` gets a floor, `rows` gets none — set `rows = 0` and you get a silent empty board), nothing validates `flip_back_delay`, no input is type-checked. Also fold in the completeness check you already have — `if row.size() < 2: continue` (deck.gd:33) is the page's *own* named completeness example, currently labelled C743 |

**Codes never claimed (6 of 21):** C713, C721, C722, C741, C751, C752. Two of those six —
**C721 and C741** — are already fully earned by the code as written and need nothing but
a comment. See below.

---

## Unclaimed evidence — label these for free marks

Every line below already exists and already meets its standard. Nothing needs writing
except the comment.

- **`scripts/game.gd:19` and `:23`, `scripts/card.gd:8–9`** earn **C721** — add
  `# C721a — descriptive snake_case; booleans read as is_/has_ questions`
  *(`pairs_to_find`, `is_busy`, `is_face_up`, `is_matched` — the page's tick line is "no
  single-letter names, booleans as `is_`/`has_` questions". You already do this
  everywhere. This is a 3–4 code sitting unclaimed while 7–8 codes are being attempted.)*
- **`scripts/deck.gd:1`, `scripts/board.gd:1`, `scripts/card.gd:1`** earn **C741** — add
  `# C741a — PascalCase noun class names; action-verb snake_case functions`
  *(`class_name Deck` / `Board` / `Card` are PascalCase nouns; `load_csv()`, `build()`,
  `flip_up()`, `flip_down()`, `mark_matched()`, `start_new_game()`, `update_labels()` are
  all action verbs. That is the C741 tick line, complete.* **One corner to fix first:**
  `func cards()` (board.gd:34) is a noun where every other function is a verb — rename it
  `get_cards()`. The brief caps C7-1 on a single inconsistent corner, and this is it.)
- **`scripts/deck.gd:37–38`** earns a further **C723** cell — add
  `# C723c — existence: strip the spaces first, then reject an empty pair id`
  *(`var pair := row[0].strip_edges()` then `if pair == "":` is the reference page's
  **literal** model, `strip_edges()` first and all. Your strongest existence check and it
  is unlabelled.)*
- **`scripts/deck.gd:16`** earns **C723** — `if file == null:` after `FileAccess.open()`,
  existence on the opened handle, with a message that names the error code.
- **`scripts/deck.gd:33`** is the page's own named **completeness** example
  (`if row.size() < 2: continue`) — move it under the **C753** claim, where completeness
  is a required ingredient, instead of leaving it as a weak C743.
- **`scripts/deck.gd:43`** — `row[2].strip_edges() if row.size() > 2 else ""` is a second
  completeness guard, unclaimed. Good C753 supporting evidence.
- **`scripts/deck.gd:63`** — `if keys.size() < pairs_needed:` checks the deck can actually
  fill the board and corrects rather than crashing. Unclaimed; strong C725/C753 material
  and a likely validation question ("what happens with a 6-word deck on a 4×4 board?").

**C713** and **C722** are the two cheapest codes in the whole criterion and neither is
free — both need you to type sentences:

- **C713** (1–2, validation) — a written list of the inputs, three lines at the top of
  `game.gd`: `deck_path` (CSV file), `rows` / `columns` (whole numbers), each CSV row
  (pair, text, image). The page's example is exactly this shape.
- **C722** (3–4, documentation) — a header comment on each of the five scripts: file
  name, purpose, author, date. **`deck.gd` — the file doing all your validation work —
  has no header at all.** The 3–4 rung of a 40% indicator is currently empty.

---

## Verb-ladder check (C7-2) and combination check (C7-3)

### C7-2 — identifies → outlines → describes → explains

| Rung | Code | Status |
|---|---|---|
| identifies (1–2) | C712 | **EARNED** — game.gd:6 |
| outlines (3–4) | C722 | **empty rung — never claimed.** No header comment on any of the five scripts |
| describes (5–6) | C732 / C733 / C734 | C733 ✓, C734 ✓, C732 SHORT on coverage |
| explains (7–8) | C742 / C743 / C744 | C742 ✓, C743 ✓, C744 SHORT |
| explains all (9–10) | C752 | correctly not claimed |

**The finding that matters most in this indicator:** you have roughly six sites of solid
*describe*-level prose currently flying under 7–8 labels — game.gd:101, game.gd:114,
board.gd:18, board.gd:26, deck.gd:34, home.gd:6. Every one of them is an accurate
sentence about what the code does. As labelled (C742/C743/C744) they miss the *explains*
verb and earn nothing. Relabelled as **C732/C733**, they earn at 5–6 immediately. That is
six sentences of your own writing going to waste on a technicality.

The upgrade to *explains* is one move: name the alternative you rejected. `board.gd:26`
"Loops through all existing child nodes and removes them" becomes C744 the moment it
reads "…rather than reusing the cards, because a new deck may need a different number of
them." Same length, one rung higher.

### C7-3 — the combination ladder

| Check | Live in the project? | Where |
|---|---|---|
| existence | **yes, three sites** | deck.gd:11, deck.gd:16, deck.gd:38, card.gd:27 |
| type | **no live site** | board.gd:37 is the only one and it never runs |
| range | **one, floor only** | board.gd:12 `maxi(1, column_count)` |

**The type check is the missing rung, and it blocks three codes at once.** C724 fails on
dead code, C735 fails for want of a second *named* check, C745 fails for want of all
three. Land one firing type check and all three become reachable from work you have
already done.

Combination codes as claimed: **C735 SHORT** (existence + completeness, not two of the
three), **C745 SHORT** (a state guard, none of the three), **C753 SHORT** (reasonableness
rule present and good; all-inputs coverage absent).

Two of your checks have never been *seen* to fire: `total_cards % 2 != 0` (game.gd:49) is
false at the shipped 4×4, and `header.size() < 2` (deck.gd:22) is false for all three
decks in `decks/`. Both are reachable — set `rows = 3` once, and hand-edit a copy of a CSV
header once, and you will have watched them work. The validation task asks for exactly
that test run.

---

## Carried over from the C06 round — now C7-1 problems

These were flagged as C6 issues. Under C7 they read differently, because C7-1 is audited
across the whole solution.

- **`DEFAULT_FLIP_DELAY` (game.gd:9) is still dead** and still duplicates
  `@export var flip_back_delay := 1.2` (game.gd:14) — the one `_handle_mismatch()`
  actually reads. Two names for one value is a naming inconsistency now, not just dead
  code. Wire it or delete it; one line either way.
- **`Home.tscn` is PascalCase** among `card.tscn` and `main.tscn`. The C711 block you
  wrote says "files and scenes snake_case". That is a C751 corner in a file you named
  yourself.
- **`Button2` and `Button3` are still unconnected**, and the Play button still reads
  **`"Paly"`** (Home.tscn:63) — flagged in four rounds now. It is the first word a marker
  reads and it is a two-character fix.
- **Heads-up, not a mark:** this branch strips almost all the C6 labels — only
  `# C644a FileAccess` (deck.gd:15) survives. Your C06 evidence exists solely on the
  `checkpoint-c06` branch. If `checkpoint-c07` is what gets merged forward, that work
  disappears. C6 and C7 labels coexist happily on the same line; put them back.

---

## Condensed verdicts

| Verdict | Codes |
|---|---|
| **EARNED (8)** | C711 · C712 · C723 (two live cells) · C725 (floor only, silent correction) · C733 (move to the declaration) · C734 · C742 (game.gd:91 site only) · C743 (deck.gd:30 site only) |
| **SHORT (7)** | C724 — the check is in `cards()`, which nothing calls · C731 — `Home.tscn` is entirely Godot defaults · C732 — five of eight `game.gd` functions undocumented · C735 — completeness is not one of the three named checks · C744 — target is a library call, not a code structure · C745 — a state guard, none of the three checks · C753 — reasonableness ✓ but not all inputs |
| **NOT FOUND (0)** | — every label points at code that exists |
| **Free marks flagged (2 codes)** | **C721** — game.gd:19/:23, card.gd:8–9 · **C741** — the three `class_name` lines and every function name *(rename `cards()` → `get_cards()` first)*. Plus a third C723 cell at deck.gd:37–38 |
| **Empty rungs (2 codes)** | **C713** — no input list · **C722** — no header comment on any script |

---

## Top 3 next actions

Ranked by marks per unit of work. C7-2 is 40% of the criterion and every code in it is
✍️, so documentation gaps outrank everything else.

1. **One hour on C7-2, no new code — the biggest block of marks available.**
   (a) **Add the `a`/`b`/`c` suffix to all sixteen bare labels** — nine EARNED-on-substance
   codes currently have no box to be ticked in, which is the single largest loss in this
   submission. (b) **Relabel the six describe-level comments** (game.gd:101, game.gd:114,
   board.gd:18, board.gd:26, deck.gd:34, home.gd:6) from C742/C743/C744 down to
   **C732/C733** — they are accurate sentences earning nothing at 7–8 and earning at 5–6
   the moment the number changes. (c) **Write the five missing header comments (C722)** —
   file, purpose, author, date; the 3–4 rung of the heaviest indicator is empty, and
   `deck.gd` in particular has no header at all. (d) **Add a doc line to the five bare
   `game.gd` functions** to close C732. No new logic anywhere in this item.

2. **Make the type check fire — it unblocks C724, C735 and C745 together.**
   `if child is Card:` (board.gd:37) is the reference page's own C724 example and it is
   perfect, but `func cards()` is called from nowhere, so it never runs and earns nothing.
   Call it from `_check_for_win()` — count matched cards instead of trusting `score` —
   and the dead code becomes live evidence in the same edit. Then add **one** real type
   check in `load_csv()` (`is_valid_int()` / `is_valid_float()` on a CSV field) so
   `load_csv` holds existence **and** type, which is C735 properly. Finally write one
   `validate_*()` function on one real input in the page's order — existence → type →
   range, each rung labelled — and C745 lands too. That is roughly thirty lines for three
   codes.

3. **Fix the naming corners, then claim C721 and C741 — and finish C753.**
   Rename `Home.tscn`'s six default nodes (`Button` → `PlayButton`, `Button2` →
   `WordbankButton`, `Button3` → `SettingsButton`, `Label` → `TitleLabel`, `ColorRect` →
   `Background`), give `card.tscn`'s `Word`/`Picture`/`Back` their control types, rename
   `func cards()` → `get_cards()`, and rename `Home.tscn` → `home.tscn`. That unblocks
   **C731** and makes **C741** and **C721** safe to claim — three codes, one of them 7–8,
   for pure renaming. While in there, fix `"Paly"`, and delete or wire
   `DEFAULT_FLIP_DELAY`. For **C753**, you are closer than any other 9–10 code in the
   criterion: the reasonableness rule at game.gd:49 is real and it is the hard part. Add
   a floor check on `rows` to match the one `columns` has, fold deck.gd:33 in as the
   completeness ingredient, and write the rule down properly — "a board of `rows ×
   columns` squares can only be filled if that product is even, and the deck must hold at
   least half that many distinct pairs."

**A note for the validation, not a mark:** your reading of your own code is accurate — the
prose describes what the code really does, everywhere I checked, and the C753 reasonableness
rule shows you understand what validation is *for* rather than just pattern-matching the
three checks. The gap this checkpoint exposes is not comprehension, it is the gap between
5–6 *describe* and 7–8 *explain*: your comments say what, and the marks are in why. The
single sentence pattern to rehearse before Part B is "…rather than X, because Y." Practise
writing internal documentation on a stripped copy without notes — that is precisely the
live task, and it is where 40% of this criterion is decided.

---

*Advisory only — marks are awarded live in Part B of the Live Coding Validation
(naming audit, internal documentation from scratch, input validation on the stripped
copy). Nothing above is a final band.*
