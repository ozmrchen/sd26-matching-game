# Steven — C06 FINAL checkpoint feedback — 2026-08-12

**Graded at `fdcc9d0` ("Change2") · branch `checkpoint-c06` · date 2026-08-12**

**Policy: accept-all.** The artefact is graded as submitted. No ownership discount, no
AI discount, no speculation about authorship — most students use assistance and it is
assumed equally for all. Authenticity is tested only at the supervised Live Coding
Validation, where every claim below must be defended live.

**Score: 42 labels across 30 codes → 19 EARNED + 11 SHORT + 0 NOT FOUND ·
formal cells claimed: 37/102** (`a` 29 · `b` 3 · `c` 5)

Per-cell: 23 EARNED + 14 SHORT + 0 NOT FOUND.

---

## The one fact that frames this round

**`checkpoint-c06` points at `fdcc9d0` — the identical commit graded at checkpoint 1.1.**
Verified: `git diff fdcc9d0 checkpoint1.1 -- '*.gd'` is empty; the only commits after
`fdcc9d0` on `checkpoint1.1` are the two grading reports themselves (`2aa5356`,
`bb89387`). Not one line of GDScript has changed since the checkpoint 1.1 feedback.

So every item on the checkpoint 1.1 "Top 3" list is untouched, and the claim count is
frozen at 37/102. Nothing here is a new failure — it is the same snapshot, re-verified
independently against the reference pages. One verdict moved, and that was my
correction, not his change (see **What flipped**).

This matters most for the thing that is not a labelling issue at all: the labels are
mostly sound, but there is still effectively **one built feature** to label. Features
`b` and `c` have no code of their own, so the ceiling is structural, not clerical.

---

## Verdicts

One row per claimed code, graded at its **strongest** site. Where a code is claimed at
several sites, the weaker sites are noted in the last column.

| Code | Skill | Verdict | Student's line (file:line) | What's missing |
|---|---|---|---|---|
| C611 | instructions | **SHORT** | `extends Control # C611a` (game.gd:1); `extends Control  # C611b` (home.gd:1) | Standard: "any labelled statement that **executes and has an effect**." `extends` is a declaration. Move to `score = 0` (game.gd:32) or `get_tree().change_scene_to_file(…)` (home.gd:9) |
| C612 | arithmetic operators | **EARNED** | `pairs_to_find = total_cards / 2 # C612a /` (game.gd:46) | — (also `score += 1` game.gd:83. `turns = 0 # C612c` game.gd:33 has no arithmetic operator — drop that one) |
| C613 | text data | **EARNED** | `message_label.text = "All pairs found in %d turns!" % turns # C613a` (game.gd:105) | — (also game.gd:109) |
| C614 | numeric data | **SHORT** | `@export var rows := 4 # C614a 0` (game.gd:6) | The comment must **name the type**, not the value: `# C614a — numeric: int`. "0" names neither the type nor the actual value (4). Same at game.gd:32 |
| C615 | Boolean data | **EARNED** | `var is_busy := false  # C615a false` (game.gd:17) | — (`false` names the family unambiguously) |
| C621 | local variables | **SHORT** | `var deck := Deck.build(all_cards, pairs_to_find) #621a var deck` (game.gd:51) | **Malformed label — the `C` is missing**, so `621a` is not a valid code. The *code* qualifies (a real local inside `start_new_game()`). Write `# C621a — local variable: only start_new_game() can see it` and this is EARNED |
| C622 | constants | **EARNED** | `const DEFAULT_FLIP_DELAY := 1.2 # C622a` (game.gd:3) | — `const` ✓ CAPITALS ✓ value never changes ✓ = the page's three ingredients. **See grader-correction note below** — it is dead code, and that is a validation risk, not a rubric failure |
| C623 | logical operators | **EARNED** | `if is_busy or card.is_face_up or card.is_matched: # C623a or` (game.gd:59) | — two `or`s combining three expressions |
| C624 | conditional operators | **EARNED** | `if total_cards % 2 != 0: # C624a % / !=` (game.gd:41) | — `!=` is the conditional operator (`%` is the C612 half) |
| C625 | sequence | **SHORT** | `start_new_game() # C625a` (game.gd:28) | The page's named non-example: "**Doesn't:** one isolated statement (that's C611)." Needs a labelled block of ≥2 lines whose order matters — game.gd:50–55 (load → build → board.build → update_labels) is sitting right there |
| C626 | selection | **EARNED** | `if first_card == null: # C626a if` (game.gd:64) | — (stronger site available: game.gd:71–74 `if … else`, both outcomes demonstrated) |
| C627 | GUIs | **EARNED** | `@onready var score_label: Label = %ScoreLabel  # C627a Label` (game.gd:20) | — `main.tscn` is a real Control tree: MarginContainer → HBoxContainer → GridContainer + 3 Labels + Button |
| C628 | types for locals | **EARNED** | `## Integer is appropriate because the number of cards must always be a whole number.` + `var total_cards := rows * columns # C628a` (game.gd:39–40) | — inferred type **named in the comment above**, exactly as the page permits |
| C631 | global variables | **EARNED** | `var turns := 0 # C631c` (game.gd:12) | — script-level, read/written by four functions = the page's definition. (`@export var columns # C631a` game.gd:7 is per-scene config — weaker reading.) There is still **no autoload**, which is the strong evidence |
| C632 | iteration | **EARNED** | `for entry in deck: # C632a` (board.gd:15) | — a `for` over real CSV-derived data |
| C633 | relevant GUI controls | **EARNED** | `%RestartButton.pressed.connect(start_new_game) # C633a %RestartButton` (game.gd:27) | — signal connected in code ✓, property set at runtime ✓ (game.gd:109), relevant control ✓ |
| C634 | types for globals | **EARNED** | `## Integer is appropriate because score is counted using whole numbers.` + `var score: int = 0 #C634c` (game.gd:10–11) | — type stated **and** the why written. Two defects that cost nothing to fix: **wrong suffix** (`c` in feature `a`'s file) and **no space after `#`**. The `C634a` cell (game.gd:15, `var first_card: Card`) is SHORT — type ✓, why missing |
| C635 | arrays | **SHORT** | `% [rows, columns, total_cards]) # C635a` (game.gd:43) | An untyped literal inside a `push_error()` format argument. Standard: "Typed (`Array[float]`) earns it." **`board.gd:36 var found: Array[Card] = []` is the page's own worked example, already in your project, unclaimed** |
| C636 | records | **EARNED** | `cards.append({ # C636a Dictionary` + `"pair"/"text"/"image"` (deck.gd:49–53) | — one key per field |
| C638 | why types & structures | **EARNED** | `## An array of dictionaries is used so each card's pair, text and image data stays together, avoiding the need to maintain separate parallel arrays.` (deck.gd:15–16) | — **identifies** the reason and names the rejected alternative. Meets the 5–6 verb |
| C641 | functions | **SHORT** | `func _ready() -> void:  # C641a _ready()` (game.gd:25); `func _on_button_pressed()` (home.gd:5) | Both are engine-called. The page's binding non-example: "A `func` that Godot calls for you (`_ready`, `_process`) shows the syntax but not the skill." Needs parameters + return + a call from elsewhere. **`deck.gd:11 static func load_csv(path: String) -> Array` is exactly that, unclaimed** |
| C642 | methods | **SHORT** | `get_tree().change_scene_to_file("res://scenes/main.tscn") # C642b` (home.gd:9) | The page's named non-example — a built-in call on an engine object. Needs a method on **your own class** called through an object. **`card.flip_up()` (game.gd:62), `card.setup(…)` (board.gd:22), `first_card.mark_matched()` (game.gd:81) all qualify, all unclaimed** |
| C644 | types, structures, sources | **EARNED** | `var file := FileAccess.open(path, FileAccess.READ) # C644a FileAccess` (deck.gd:24) | — CSV (in scope) → `Array[Dictionary]` → typed fields. All three layers |
| C645 | why data sources | **EARNED** | `## The CSV is used as an external data source so card content can be changed without modifying the game logic. # C645a` (deck.gd:10) | — a full sentence **describing** the reason. Meets the 7–8 verb. (Duplicate claim at deck.gd:12 — keep one) |
| C651 | classes | **EARNED** | `@onready var board: Board = %Board  # C651a Board` (game.gd:19) → template at `class_name Board` (board.gd:1) with fields + methods | — **Placement note:** the label sits on a *use* of the class, not the template. Move it to board.gd:1. At validation you will be asked to point at the template |
| C652 | objects | **EARNED** | `var card: Card = card_scene.instantiate() #C652a` (board.gd:16) | — the page blesses `instantiate()` as constructing a Card object. **Malformed label** (no space after `#`) — cosmetic, fix it |
| C654 | encapsulation | **SHORT** | `func _ready() -> void: # C654a` (card.gd:16) | The page explicitly excludes this: "`_ready()` also starts with `_`, but that is Godot's callback naming, not privacy." Standard: "data behind `_`, changed only through methods that validate." `pair_id`, `is_face_up`, `is_matched` are public and read directly by game.gd:59 |
| C656 | inheritance | **SHORT** | `extends Button # C656a` (card.gd:2) | The page's named non-example verbatim: inheriting an **engine** class. Needs `extends` on a class you wrote, `super` used, one override, both classes running |
| C657 | range of types/structures/sources | **SHORT** | `## Card information is loaded from an external CSV data source. # C657a` (deck.gd:2) | Types ✓ and structures ✓, but **one** source is not a range. Needs a second in-scope source — TXT or XML only |
| C658 | explains why all of them | **SHORT** | `## Integers are used for quantities…and the CSV provides editable external card data. # C658a` (deck.gd:6–8) | It **lists** what each type is for; C658 needs reasons that **weigh alternatives** ("CSV over XML because…"). Currently reads at the C638 "identifies" level |

**Codes never claimed (4 of 34):** C629, C643, C653, C655. Three of the four are
already sitting in the code — see below.

---

## Unclaimed evidence — label these for free marks

Every line below already exists in the project and already meets its standard. Nothing
needs writing except the comment.

- **`scripts/game.gd:10`** earns **C629** — add `# C629a — int: score counts whole numbers`
  *(`## Integer is appropriate because score is counted using whole numbers.` is a
  textbook "outlines why this data type". Flagged at checkpoint 1.1 and still free.)*
- **`scripts/game.gd:39`** earns **C629** (second site) — same comment pattern.
- **`scripts/board.gd:36`** earns **C635** — add `# C635a — Array[Card]: only cards can get in`
  *(`var found: Array[Card] = []` is the reference page's own worked example.)*
- **`scripts/card.gd:48`** earns **C643** — add `# C643a — "private": the underscore marks this internal; other scripts go through flip_up()/mark_matched()`
  *(The convention is applied consistently across all four scripts — `_on_pressed`,
  `_on_card_flipped`, `_handle_match`, `_clear_selection`. The standard asks for it to
  be applied **and named**; only the naming is missing.)*
- **`scripts/deck.gd:11`** earns **C641** — add `# C641a — function: typed parameter and typed return, called from game.gd:50`
  *(`static func load_csv(path: String) -> Array` — parameters ✓ return ✓ result used ✓.)*
- **`scripts/deck.gd:58`** earns **C641** (second site) — `static func build(cards: Array, pairs_needed: int) -> Array`.
- **`scripts/card.gd:33`** earns **C642** — add `# C642a — method: my Card method, called through the card object at game.gd:62`
  *(`func flip_up()` in your own class, called as `card.flip_up()`.)*
- **`scripts/card.gd:4`** earns stronger **C633** — add `# C633a — custom signal`
  *(The page: "Custom signals count as strong C633 evidence.")*
- **`scripts/deck.gd:36`** earns a second **C632** — `while not file.eof_reached():` is the
  page's own named `while` example whose termination is guaranteed. Good b/c-cell material
  and a validation favourite ("why does the loop end?").
- **`scripts/card.gd:33–45` + `scripts/game.gd:62`** is a reachable **C653** (abstraction) —
  the game calls `flip_up()`/`mark_matched()` and never touches how a card draws itself.
  The reference page makes this exact argument about this exact project. It needs the
  sentence written, so it is not quite free — but it is the cheapest 9–10 code available.

That is **C629, C635, C641, C642, C643** — five codes, ~10 minutes, no new code.

---

## Reasoning check (C629 / C638 / C645 / C658)

| Code | Verb required | Verdict | Why |
|---|---|---|---|
| **C629** | outlines | **unclaimed — free mark** | game.gd:10 and game.gd:39 already outline why `int` was chosen. Label them. |
| **C638** | identifies | **EARNED** | deck.gd:15–16 identifies why array-of-dictionaries **and** names the alternative it rejects (parallel arrays). Clears the 5–6 bar. |
| **C645** | describes | **EARNED** | deck.gd:10 gives a full sentence on why CSV — "card content can be changed without modifying the game logic". A description, not a token. Clears 7–8. |
| **C658** | explains | **SHORT** | deck.gd:6–8 enumerates what each type stores. Enumeration is the *identifies* verb. C658 needs alternatives weighed. It also cannot fully land until a second data source exists — with one source there is no choice to explain. |

The ladder is intact from 3–4 up to 7–8 and stops exactly where the project stops.

---

## What flipped since checkpoint 1.1

- **Nothing the student changed.** `checkpoint-c06` = `fdcc9d0` = the checkpoint 1.1
  snapshot, byte-identical in every `.gd` file. The 37 claimed cells are the same 37.
- **C622: SHORT → EARNED — my correction, not his work.** Checkpoint 1.1 marked it SHORT
  for being dead code. Re-reading the binding page, the C622 "Earns the tick" line asks
  for three things — `const`, a CAPITALS name, a value that genuinely never changes — and
  `DEFAULT_FLIP_DELAY := 1.2` has all three. "Must be referenced elsewhere" is a clause
  the C641 page carries and the C622 page does not, and the brief forbids substituting
  grader judgment for the page. So the tick stands. **The dead-code problem is real but
  it is a validation risk, not a rubric failure:** he will be asked what it is for, and
  "nothing, it duplicates `flip_back_delay`" is a bad answer. Wiring it costs one line.
  *Flagged explicitly so it can be overruled if the house reading differs.*
- **Everything else re-verified identically** — same 18 EARNED `a`-cells, same SHORT list
  minus C622. The independent re-grade reproduced checkpoint 1.1 almost exactly, which is
  at least good news about consistency.

---

## Still outstanding

Carried from the checkpoint 1 and 1.1 lists — all still open at this final checkpoint.

- **No Wordbank scene, no Setting scene.** `Home.tscn` still has `Button2` ("Wordbank")
  and `Button3` ("Setting") with **no signal connections at all** — the only
  `[connection]` in the file is the Play button. Features `b` and `c` still have no code
  of their own, which is the single structural cap on this whole criterion.
- **`"Paly"` is still on the button** (`scenes/Home.tscn:63`). Flagged in all three
  previous rounds. It is a two-character fix on the first screen a marker sees.
- **`decks/chinese.csv.import` is still `importer="csv_translation"`.** `pictures.csv`
  and `times-tables.csv` are both `importer="keep"`. The deck will silently fail to load
  in an exported build. Stale `spanish.en.translation` / `spanish.text.translation`
  debris is still in `decks/`.
- **No autoload** (`project.godot` has no `[autoload]` section), so the strong C631/C634
  evidence remains unavailable.
- **`DEFAULT_FLIP_DELAY` still unused** — duplicates `@export var flip_back_delay := 1.2`
  (game.gd:8), which is what `_handle_mismatch()` actually reads.
- **Suffix misuse uncorrected.** All five `c` cells (C612c, C613c, C626c, C631c, C634c)
  sit in `game.gd` — feature `a`'s file. Suffixes are meant to be nominated features, not
  attempts.
- **Both malformed labels uncorrected** — `#621a` (game.gd:51) and `#C652a` (board.gd:16).

---

## New problems this round

No new code, so no new code defects. Three observations that are new to *this* report:

- **A third label misses a standard `# C6` sweep:** `#C634c` (game.gd:11). Prior rounds
  named two malformed labels; there are three. Ironically this one carries his single
  best C634 evidence, so a marker grepping normally would miss his strongest claim.
  Full list of labels a `# C6` grep misses: `game.gd:11`, `game.gd:51`, `board.gd:16`.
- **`C645a` is claimed twice** (deck.gd:10 and deck.gd:12) with two different sentences.
  One code, one best site — keep deck.gd:10, delete the deck.gd:12 duplicate. Same issue
  with `C614a` (game.gd:6 and :32), `C626a` (game.gd:64 and :90) and `C612c`
  (game.gd:33 and :83).
- **`C651a` labels a class *use*, not the class *template*.** It earns the tick because
  `class_name Board` genuinely exists at board.gd:1, but at validation the question is
  "show me your class" — and the label points at a variable. Cheap to move.
- **Two `chinese.csv` rows are short a trailing comma** — `house,房子` (line 6) and
  `moon,月亮` (line 14) have two fields where the others have three. The loader survives
  it (`row.size() > 2` guards `row[2]`), so this is cosmetic, not a bug. Worth knowing if
  he is asked to explain his own defensive checks.

---

## Condensed verdicts

| Verdict | Codes |
|---|---|
| **EARNED (19)** | C612 · C613 · C615 · **C622** (grader correction — see above) · C623 · C624 · C626 · C627 · C628 · C631 (page-definition; `turns` the clean site, autoload still the strong one) · C632 · C633 · C634 (at the `C634c` site, game.gd:10–11 — re-suffix to `a`) · C636 · C638 · C644 · C645 · C651 (move label to the template) · C652 (malformed label) |
| **SHORT (11)** | C611 — on `extends`, a declaration not an instruction · C614 — comment names "0", not a type · C621 — label malformed (`#621a`, no `C`); code qualifies · C625 — one isolated statement, the page's named non-example · C635 — untyped literal inside `push_error()` · C641 — `_ready()`/signal handler, both engine-called non-examples · C642 — `change_scene_to_file()`, the page's named non-example · C654 — `_ready()` is callback naming, not privacy; fields still public · C656 — `extends Button` is an engine parent · C657 — one source is not a range · C658 — lists rather than weighs alternatives |
| **NOT FOUND (0)** | — every label points at code that exists |
| **Free marks flagged (5 codes)** | **C629** — game.gd:10 and :39 already outline the why · **C635** — board.gd:36 `Array[Card]` · **C641** — deck.gd:11 `load_csv(path: String) -> Array` · **C642** — card.gd:33 `flip_up()` called at game.gd:62 · **C643** — card.gd:48 underscore convention, needs naming. *(Plus C653 at card.gd:33–45 — one sentence away.)* |

---

## Top 3 next actions

Ranked by marks per unit of work, at his current frontier.

1. **Fifteen minutes of pure label hygiene — no new code, ~7 cells.** Claim C629
   (game.gd:10), C635 (board.gd:36), C641 (deck.gd:11), C642 (card.gd:33) and C643
   (card.gd:48); fix the three labels a `# C6` grep misses (`#621a` → `# C621a`,
   `#C652a` → `# C652a`, `#C634c` → `# C634a`); move C611 off `extends` onto
   `score = 0`; move C625 onto the game.gd:50–55 block; move C651 onto `class_name
   Board`. This is the highest marks-per-minute action available and it has been
   available for three rounds.

2. **Build the Wordbank scene.** Still the biggest lever, and now the *only* thing that
   lifts the ceiling. One new file earns C621/C626/C627/C632/C633/C635/C641 in code he
   designed, makes feature `b` real, and gives the five mis-suffixed `c` labels somewhere
   legitimate to live. Add a Settings scene with a deck picker (`pictures.csv` and
   `times-tables.csv` are already sitting in `decks/`) plus a settings autoload, and
   C631/C634 become defensible rather than definitional. It is also the feature he will
   defend most comfortably at validation, because he will have written it.

3. **Twenty minutes on the three known traps.** Re-import `chinese.csv` as *Keep File*
   (`importer="keep"`) and delete the stale `spanish.*.translation` files; wire
   `DEFAULT_FLIP_DELAY` into `_handle_mismatch()` so it stops being dead; fix `"Paly"`
   and either connect or remove the Wordbank/Setting buttons. None of these earn a code
   directly, but the `.import` trap breaks the exported build and the other two are the
   first things a marker's eye lands on.

**A note for the validation, not a mark:** the labelling is in good shape and the reading
of the code is accurate throughout. What the checkpoint cannot show is whether he can
find and re-label these lines without notes — that is precisely what the Live Coding
Validation tests. The codes to rehearse hardest are the ones where his label sits away
from the evidence (C651, C634, C621), because the live task is to *point at* the skill.

---

*Advisory only — marks are awarded at the Live Coding Validation.*
