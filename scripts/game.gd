extends Control # C611a
# FB[C611a] WEAK - `extends` is a declaration, not an instruction the program
#   executes. Claim C611 on a real statement you can trace - e.g. `score = 0`
#   in start_new_game().
# My game
## The rules. Holds the score, decides whether two flipped cards match, and
## flips them back when they do not.

@export_file("*.csv") var deck_path := "res://decks/spanish.csv"
@export var rows := 4 # C614a 0  ✓
@export var columns := 4 # C631a
# FB[C631a] REJECTED - an @export var is per-scene configuration, not a global.
#   Your project currently has NO true global state (no autoload). Building a
#   settings autoload - real work your Home screen's dead Setting button is
#   already promising - would earn C631/C634 honestly.
## How long a mismatched pair stays visible, in seconds.
@export var flip_back_delay := 1.2

var score := 0
var turns := 0
var pairs_to_find := 0

var first_card: Card = null # C634a Card
# FB[C634a] REJECTED - a typed member variable is not a global variable.
#   Same fix as C631a: an autoload would give you an honest site.
var second_card: Card = null
## True while a mismatched pair is being shown, so extra clicks are ignored.
var is_busy := false  # C615a false  ✓

@onready var board: Board = %Board  # C651a Board
# FB[C651a] PROVISIONAL - the label reads the code correctly: Board IS a class.
#   But it is defined in board.gd, which is course-provided code you have not
#   modified. Reading credit now; it becomes YOUR claim when the class carries
#   a change you designed. Same applies to every label in deck/card/board.
@onready var score_label: Label = %ScoreLabel  # C627a Label  ✓
@onready var turns_label: Label = %TurnsLabel
@onready var message_label: Label = %MessageLabel


func _ready() -> void:  # C641a _ready()  ✓
    board.card_flipped.connect(_on_card_flipped)
    %RestartButton.pressed.connect(start_new_game) # C633a %RestartButton  ✓
    start_new_game() # C625a  ✓


func start_new_game() -> void:
    score = 0 # C614a  ✓
    turns = 0
    first_card = null
    second_card = null
    is_busy = false
    message_label.text = ""

    var total_cards := rows * columns # C621a  ✓
    if total_cards % 2 != 0: # C624a % / !=  ✓
        push_error("A %dx%d board has %d squares, which cannot be filled with pairs"
            % [rows, columns, total_cards]) # C635a [rows, columns, total_cards]
# FB[C635a] WEAK - an array literal inside push_error() is incidental. The real
#   array work is in deck.gd (cards, groups, deck) - course code. An array YOU
#   build - e.g. a wordbank list for that dead button - would be a stronger site.
        return

    pairs_to_find = total_cards / 2 # C612a /  ✓
    var all_cards := Deck.load_csv(deck_path) # C644a CSV  ✓
    var deck := Deck.build(all_cards, pairs_to_find)
    pairs_to_find = deck.size() / 2

    board.build(deck, columns)
    update_labels()


func _on_card_flipped(card: Card) -> void:
    if is_busy or card.is_face_up or card.is_matched: # C623a or  ✓
        return

    card.flip_up()

    if first_card == null: # C626a if  ✓
        first_card = card # C652a card
# FB[C652a] WEAK - assigning a reference is the thinnest possible 'objects'
#   evidence. The strong site is board.gd's card_scene.instantiate() - an
#   object actually being created - though that is course code (PROVISIONAL
#   applies, as everywhere).
        return

    second_card = card
    turns += 1

    if first_card.pair_id == second_card.pair_id:
        _handle_match()
    else:
        await _handle_mismatch()

    update_labels()
    _check_for_win()


func _handle_match() -> void:
    first_card.mark_matched()
    second_card.mark_matched()
    score += 1
    _clear_selection()


func _handle_mismatch() -> void:
    is_busy = true
    await get_tree().create_timer(flip_back_delay).timeout
    # The board may have been rebuilt while we were waiting.
    if is_instance_valid(first_card):
        first_card.flip_down()
    if is_instance_valid(second_card):
        second_card.flip_down()
    _clear_selection()
    is_busy = false


func _clear_selection() -> void:
    first_card = null
    second_card = null


func _check_for_win() -> void:
    if pairs_to_find > 0 and score >= pairs_to_find: # C626a if  ✓
        message_label.text = "All pairs found in %d turns!" % turns # C613a "All pairs found in %d turns!"  ✓


func update_labels() -> void:
    score_label.text = "Score: %d" % score
    turns_label.text = "Turns Taken: %d" % turns
