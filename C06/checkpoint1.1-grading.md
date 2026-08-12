# Checkpoint 1.1 — C6 Skill-Code Labelling — Re-grade

**Steven · commit `fdcc9d0` ("Change2") · graded 2026-08-12 · branch `checkpoint1.1`**

Line numbers refer to `main` as you submitted it. As before: do not merge this branch —
make every fix on `main`, in your own commits.

## What changed since checkpoint 1 — the honest summary

You did real, responsive work overnight, and it shows in the reasoning codes:

- **C638 and C645 flip from REJECTED to EARNED.** Both were one-token labels last
  time; both now carry a written *why* in your own words. The array-of-dictionaries
  sentence in `deck.gd` answers exactly the question the feedback asked.
- **Mislabels moved to the right sites.** C654 now sits at the signal indirection the
  feedback pointed to; C657 came off the boolean line; C653's wrong claim was
  dropped rather than defended. All correct moves.
- **The deck is fixed.** `spanish.csv` → `chinese.csv`, and `house,马` → `house,房子`.

What did *not* change: **ownership.** The four gameplay files are still the course
project; your overnight commits added comments, labels, one type annotation and one
(unused) constant — no code you designed. Items 1 (build the Wordbank/Setting scenes)
and 3 (a settings autoload) from the checkpoint 1 list are untouched, the Home button
still says **"Paly"**, and `chinese.csv.import` is still `csv_translation` — the trap
the course warns will silently break deck loading in an exported build. So the
checkpoint 1 rule still applies: verdicts marked **†** below sit on unmodified course
code — correct *readings* that convert to owned credit when the code carries a change
you designed, or when you defend it live.

## One structural problem to fix before anything else: your suffixes

The suffix letter is the **feature**, not the attempt number: `a` = first nominated
feature, `b` = second, `c` = third. Your `b` labels in `home.gd` are fine *if* the
Home screen is your second nominated feature. But every `c` label (C612c, C613c,
C626c, C631c, C634c) sits in `game.gd` — feature `a`'s file — claiming a third
feature that does not exist. The evidence under most of them is good; re-suffix them
(most belong to `a`, replacing weaker `a` claims noted below).

Two labels are also malformed and invisible to a marker searching `# C6`:
`game.gd:51` (`#621a` — missing the C) and `board.gd:16` (`#C652a` — missing the
space). Fix both.

## Verdicts

† = unmodified course code: reading credit only until modified or defended live.

| Code | Skill | Verdict | Student's line (file:line) | What's missing |
|---|---|---|---|---|
| C611a | instructions | SHORT | `extends Control # C611a` (game.gd:1) | `extends` declares; it doesn't execute. Move to a real statement — `score = 0` (game.gd:32) is sitting right there. Same mistake repeated as C611b (home.gd:1); there, `get_tree().change_scene_to_file(...)` (home.gd:9) is your instruction. Also: the stray `\` at the end of game.gd:1 — delete it. |
| C612a | arithmetic operators | EARNED † | `pairs_to_find = total_cards / 2 # C612a /` (game.gd:46) | — |
| C612c | arithmetic operators | SHORT | `turns = 0 # C612c 0` (game.gd:33) | `=` is assignment — no arithmetic operator on this line. Your other C612c, `score += 1` (game.gd:83), is genuine; keep that one and re-suffix it. |
| C613a | text data | EARNED † | `message_label.text = "All pairs found in %d turns!" % turns` (game.gd:105) | — (C613c at game.gd:109 is the same evidence; re-suffix or drop) |
| C614a | numeric data | SHORT | `@export var rows := 4 # C614a 0` (game.gd:6) | The comment must name the type — "0" is not a type. Your clean site already exists: `var score: int = 0` (game.gd:11) states `int` explicitly. The duplicate C614a on game.gd:32 shows no type at all; drop it. |
| C615a | Boolean data | EARNED † | `var is_busy := false  # C615a false` (game.gd:17) | — |
| C621a | local variables | SHORT | `var deck := Deck.build(all_cards, pairs_to_find) #621a var deck` (game.gd:51) | Evidence fine (a local only `start_new_game()` can see); the label is malformed — write `# C621a`. |
| C622a | constants | SHORT | `const DEFAULT_FLIP_DELAY := 1.2 # C622a` (game.gd:3) | Nothing uses it — it duplicates `@export var flip_back_delay := 1.2` and is dead code. Wire it (`@export var flip_back_delay := DEFAULT_FLIP_DELAY`) and the tick is real — and it's your own line. |
| C623a | logical operators | EARNED † | `if is_busy or card.is_face_up or card.is_matched: # C623a or` (game.gd:59) | — |
| C624a | conditional operators | EARNED † | `if total_cards % 2 != 0: # C624a % / !=` (game.gd:41) | — |
| C625a | sequence | SHORT | `start_new_game() # C625a` (game.gd:28) | One line is not a sequence. Label the block whose *order matters* — connect signals *then* start (game.gd:26–28), marking start and end. |
| C626a | selection | EARNED † | `if first_card == null: # C626a if` (game.gd:64) | — (C626c at game.gd:104 is also sound selection — but the `>=` your comment cites is C624 evidence, and the `and` on that line is C623; re-suffix) |
| C627a | GUIs | EARNED † | `@onready var score_label: Label = %ScoreLabel  # C627a Label` (game.gd:20) | — Note: the game GUI is the course's. `Home.tscn` is *your* GUI — claim C627b there once its buttons work. |
| C628a | data types for locals | EARNED † | `var total_cards := rows * columns # C628a` + your `## Integer is appropriate…` comment (game.gd:39–40) | — (the why-comment is yours; the code line is the course's) |
| C631a | global variables | EARNED † | `@export var columns := 4 # C631a` (game.gd:7) | Meets the reference page's definition (script-level, every func sees it) — but checkpoint 1 rejected `@export` as per-scene configuration, and that judgement stands as the stronger reading. Your C631c, `var turns := 0` (game.gd:12), is the cleaner site — re-suffix it to `a`. An autoload is still the strong, undisputed site. |
| C632a | iteration | EARNED † | `for entry in deck: # C632a` (board.gd:15) | — |
| C633a | relevant GUI controls | EARNED † | `%RestartButton.pressed.connect(start_new_game) # C633a` (game.gd:27) | — (signal in code + Labels/Buttons fit the data + runtime property at game.gd:109 — all three evidence kinds present, all course-built) |
| C634c | data types for globals | EARNED | `var score: int = 0 #C634c` + your `## Integer is appropriate…` comment (game.gd:10–11) | Your best C634 — the type annotation and the why are your additions. Re-suffix to `a`. The current C634a (`var first_card: Card`, game.gd:15) states the type but has no why; demote or document it. |
| C635a | arrays | SHORT | `% [rows, columns, total_cards]) # C635a` (game.gd:43) | Unchanged from checkpoint 1: a format-argument literal is not a data structure you use. The page's own exemplar is in your repo — `var found: Array[Card] = []` (board.gd:36, course code) — or build an array of your own (wordbank list). |
| C636a | records | EARNED † | `cards.append({ # C636a Dictionary` (deck.gd:49) | — |
| C638a | why types & structures | **EARNED** | `## An array of dictionaries is used so each card's pair, text and image data stays together, avoiding the need to maintain separate parallel arrays.` (deck.gd:15–16) | — Your own words, answering exactly what checkpoint 1 asked. This is the standard the other reasoning codes need to meet. |
| C641a | functions | SHORT | `func _ready() -> void:  # C641a` (game.gd:25) | Binding non-example: Godot calls `_ready()` for you. The page's full tick is in your repo — `Deck.load_csv` (typed parameter, typed return, result used at game.gd:50) — course code, so better still: write a returning function of your own. C641b (`_on_button_pressed`, home.gd:5) is your file, but has no parameters and no return — pair it with a returning function for the full tick. |
| C642b | methods | SHORT | `get_tree().change_scene_to_file(...) # C642b` (home.gd:9) | The page names this exact call as the non-example — an engine method. The positive case is `first_card.mark_matched()` (game.gd:81) — your-class method called through an object, though the class is course code. |
| C644a | data sources (uses) | EARNED † | `var file := FileAccess.open(path, FileAccess.READ) # C644a` (deck.gd:24) | — (claimed twice; keep this site, drop game.gd:50 — one code, one best site) |
| C645a | why data sources | **EARNED** | `## The CSV is used as an external data source so card content can be changed without modifying the game logic.` (deck.gd:10) | — Genuine describes-level why, your words. Claimed twice (deck.gd:10 and :12) — keep one. |
| C651a | classes | SHORT † | `@onready var board: Board = %Board  # C651a` (game.gd:19) | The class is the course's, unmodified — your board.gd changes are comments only. Converts when Board (or better, a class you write) carries your design. |
| C652a | objects | EARNED † | `var card: Card = card_scene.instantiate() #C652a` (board.gd:16) | Fix the label format (`# C652a`). |
| C654a | encapsulation | SHORT | `func _ready() -> void: # C654a` (card.gd:16) | Right neighbourhood — this is where `pressed` becomes the Card's own `flipped` — but nothing on the page now *makes* that case: the course comment that explained it is one of the ones you deleted. Write the why in your own words, and for full marks underscore the state fields and add getters (the game currently reads them directly). |
| C656a | inheritance | SHORT | `extends Button # C656a` (card.gd:2) | Binding non-example: the page says Card-extends-Button "on its own does not earn C656" — the parent must be a class *you* wrote, with `super` and an override, both used by the running program. |
| C657a | range of types/structures/sources | SHORT | `## Card information is loaded from an external CSV data source. # C657a` (deck.gd:2) | Right kind of site now (whole-solution header) — but a *range* needs several **sources**, each doing a job the others could not, and the solution has one (CSV). A TXT best-score save in `user://` would be the cheapest second source. |
| C658a | why all of them (explains) | SHORT | `## Integers are used for quantities… the CSV provides editable external card data. # C658a` (deck.gd:6–8) | "Explains" means weighing alternatives — "CSV over XML because…". Your paragraph lists what each type does (identify-level, already credited at C638). And with one source, there is no alternative to weigh — this code unlocks after C657's second source exists. |

Unclaimed and honestly so: C613b/c families beyond the above, C622b/c, C629 (see below), C642a, C643, C653, C655 — most need code or documentation that doesn't exist yet.

## Unclaimed evidence — label these for free marks

- **game.gd:10 already earns C629** — your `## Integer is appropriate because score is
  counted using whole numbers.` is exactly an outline-level why. Add `# C629a` to it
  (and the total_cards comment at game.gd:39 is a second site). Zero new work.
- **board.gd:36** `var found: Array[Card] = []` earns C635 (typed array — the page's
  own exemplar). Course code, so † applies — but it beats the format-literal you
  labelled.
- **card.gd:48** `_on_pressed()` (with `flip_up()`/`mark_matched()` public beside it)
  earns C643 — add `# C643a — underscore marks it private by convention; other
  scripts use the public methods`.
- **card.gd:27** `image_path != "" and ResourceLoader.exists(image_path)` — spare
  C623/C624 evidence if you ever need a second site.

## Reasoning check (C629 / C638 / C645 / C658)

| Code | Verb | Verdict |
|---|---|---|
| C629 outlines | why data types | Evidence exists (two `## Integer…` comments) but **unclaimed** — label it |
| C638 identifies | why types & structures | **EARNED** — array-of-dictionaries vs parallel arrays, your words |
| C645 describes | why data sources | **EARNED** — CSV editable-without-code-changes, your words (keep one of the two sites) |
| C658 explains | why all, weighing alternatives | SHORT — lists rather than weighs; needs a second source (C657) before there is anything to weigh |

## Top 3 next actions (biggest marks for least work)

1. **Ten minutes of label hygiene, tonight.** Add `# C629a` to the score comment;
   fix `#621a` and `#C652a`; move C611 off the two `extends` lines onto real
   statements; re-suffix the five `c` labels; drop the duplicate C614a/C644a/C645a
   sites. That alone corrects ~8 cells without writing a line of code.
2. **Build the Wordbank scene — still the biggest lever on the board.** It was
   item 1 last time and it's item 2 only because hygiene is cheaper. A scrollable
   list built from `Deck.load_csv` gives you C621/C626/C627/C632/C633/C635/C641 in
   a file nobody can dispute, makes the Home screen honest (and fix **"Paly"** while
   you're in there), gives feature `b` real depth — and a Settings scene with a deck
   picker (`pictures.csv` and `times-tables.csv` are already sitting in `decks/`)
   plus an autoload unlocks the C631/C634 the feedback keeps pointing at.
3. **Disarm the import trap and wire your constant.** Select `chinese.csv` in Godot:
   Import tab → *Keep File (exported as is)* → Reimport (the current
   `csv_translation` import silently breaks deck loading in exported builds — and
   the stale `spanish.*.translation` files in `decks/` are its debris). Then make
   `DEFAULT_FLIP_DELAY` the actual default for `flip_back_delay` so C622a sits on
   live code.

**Note for the teacher:** all †-marked verdicts sit on character-for-character course
code (`tile-matching-game`); the overnight diff is comments, labels, one type
annotation, one unused `const`, and the CSV data fix. The reasoning documentation
(C638/C645/C629-ready) is Steven's own writing and is the genuine step forward this
round. C7 labels (C721/C731/C741…) now appear throughout the code — not assessed in
this C06 report.

*Advisory only — marks are awarded at the Live Coding Validation.*
