# Checkpoint 1 — C6 Skill-Code Labelling — Grading

**Steven · commit `aa1769b` · graded 2026-08-11 · branch `checkpoint1`**

## How to use this branch

- **Do not merge it.** Read the `# FB[...]` comments and this doc, then make every fix
  **on `main`, in your own commits**. Your commit history is part of your authenticity
  evidence — keep it yours.
- FB convention: **REJECTED** · **WEAK** · **MISLABEL** · **PROVISIONAL** (correct
  reading of code that isn't yours yet — see below) · **note** · **opportunity**.
- **A `✓` at the end of a label line means the label is a correct reading of that
  code** — with the PROVISIONAL rule below still applying wherever the code is the
  course's, which is currently everywhere. Every claimed label is marked one way or
  the other: ✓ or an adjacent `FB[...]`.
- Line numbers refer to `main` as you submitted it.

## What is being graded — and the one thing that decides your result

This grade judges the labelled artefact against the criteria, regardless of what help
you used. AI help is allowed and logged. But there is a fact about your project that
matters more than any single label:

**25 of your 26 labels sit in `deck.gd`, `card.gd`, `board.gd` and `game.gd` — and
those four files are, character for character, the course reference project.** The only
code in this repo that is yours is `scenes/home.gd` (5 lines), and it is unlabelled.

Starting from the course project is legitimate — that is what it is for. But the
validation runs on a stripped copy of a feature *you* nominated, live, AI off. A label
on code you did not write and have not changed is a claim you will be asked to defend
about someone else's decisions. That is why every structurally-correct label below is
marked **PROVISIONAL**: it converts to real credit when the code it sits on carries a
modification you designed — or when you can explain it, live, as if it were yours.

## Score

| | |
|---|---|
| Cells claimed (34 codes × 3 features) | **26 / 102** — feature `a` only; `b` and `c` have no labels |
| Correct as a *reading* of the code | 15 |
| Weak / mislabelled | 6 |
| Rejected | 5 |
| **Owned** (labels on code that is yours) | **0** |
| Realistic ceiling after the improvement list | **~40+ and climbing with every file you write** |

## What earned genuine credit

- **Most of your placements read the code correctly.** C632a on the board's build loop,
  C636a on the dictionary rows in `deck.gd`, C644a on the CSV load — accurate readings.
  Understanding-by-reading is a real first step in Use–Modify–Create. The next two
  steps are the ones that count.
- **Your features table citations were verified clean** — every FR/NFR you cited exists
  in your SRS with matching wording (one missing `FR3:` label, noted there).

## Verdict grid — feature `a` (matching screen); `b` and `c` are empty

| Verdict | Codes |
|---|---|
| ✓ reading-correct, **provisional** | C612, C613, C614, C615, C621, C623, C624, C625, C626, C627, C632, C633, C636 (deck site), C641, C644 |
| ⚠ weak / relabel | C611 (declaration, not instruction) · C635 (format literal) · C651 (class is course-defined) · C652 (thin) · C653 (wrong site — the signal is the abstraction) · C654 (mislabelled on a public var; the real story is 10 lines down) |
| ✗ rejected | C631 & C634 (members/exports are not globals — you have no autoload yet) · C638 & C645 (these codes require a *written why*; a one-token label is not documentation) · C657 (whole-solution claim placed on one boolean line) |
| — | C622, C628, C629, C642, C643, C655, C658 unclaimed — and honestly so; most need code or documentation that doesn't exist yet |

## Improvement list, in order of value

1. **Write code that is yours.** Your Home screen promises `Wordbank` and `Setting`
   buttons that do nothing, and its main button says **"Paly"**. Build those two
   scenes. A wordbank viewer alone earns C621/C626/C627/C632/C633/C635/C641 in files
   nobody can dispute — and gives features `b` and `c` something real to label.
2. **Modify the deck system for a real need, then relabel it.** Your deck holds only
   8 pairs for a 4×4 board — no headroom. Also: `decks/spanish.csv` contains Chinese
   (rename it), **`house,马` is wrong — 马 is *horse*; house is 房子** (a vocabulary bug
   in a vocabulary game), and its `.import` is set to `csv_translation`, which the
   course warns silently breaks deck loading in exported builds — set *Keep File*.
   Each fix is a modification that starts converting PROVISIONAL to owned.
3. **A settings autoload** (dark mode? deck picker?) gives you honest C631/C634 —
   currently unclaimable anywhere in your project.
4. **Write the whys.** C629, C638, C645, and everything at the 7–10 band require
   documented reasoning in your comments. One-token labels earn nothing there.
5. **Apply the relabels** in the FB comments (C654 → the signal; C653 → same; C635 →
   a structure you build yourself).

## Beyond the list

Your own SRS scope lists **difficulty levels** as a Should Have with no requirement
and no code. Designing it — board size? pair count? flip-back delay? — is exactly the
kind of decision-making the top bands reward, and it touches data (deck selection),
control (validation that a deck can fill the board — the game already errors when it
can't; extend that thinking), and UI. It is also simply the next thing your game needs.

The score is meant to be true, not big. Code that exists only to catch a tick earns
nothing — but every real feature you build earns everywhere at once.
