extends Control # C611a # C741a\

const DEFAULT_FLIP_DELAY := 1.2 # C622

@export_file("*.csv") var deck_path := "res://decks/chinese.csv" # C721a
@export var rows := 4 # C614a 0
@export var columns := 4 # C631a
@export var flip_back_delay := 1.2

## Integer is appropriate because score is counted using whole numbers.
var score: int = 0 # C634
var turns := 0 # C631c
var pairs_to_find := 0

var first_card: Card = null # C634a Card
var second_card: Card = null
var is_busy := false  # C615a false

@onready var board: Board = %Board  # C651a Board
@onready var score_label: Label = %ScoreLabel  # C627a Label
@onready var turns_label: Label = %TurnsLabel # C731a
@onready var message_label: Label = %MessageLabel


func _ready() -> void:  # C641a _ready()
    board.card_flipped.connect(_on_card_flipped)
    %RestartButton.pressed.connect(start_new_game) # C633a %RestartButton
    start_new_game() # C625a


func start_new_game() -> void:
    score = 0 # C614a
    turns = 0 # C612c 0
    first_card = null
    second_card = null
    is_busy = false
    message_label.text = ""

    ## Integer is appropriate because the number of cards must always be a whole number.
    var total_cards := rows * columns # C628a
    if total_cards % 2 != 0: # C624a % / !=
        push_error("A %dx%d board has %d squares, which cannot be filled with pairs"
            % [rows, columns, total_cards]) # C635a [rows, columns, total_cards]
        return

    pairs_to_find = total_cards / 2 # C612a /
    # C732
    # Loads the available card data from the selected CSV file and creates
    # a deck containing the number of pairs required for the current board.
    var all_cards := Deck.load_csv(deck_path) # C644a CSV
    var deck := Deck.build(all_cards, pairs_to_find) #621a var deck
    pairs_to_find = deck.size() / 2

    board.build(deck, columns)
    update_labels()


func _on_card_flipped(card: Card) -> void:
    if is_busy or card.is_face_up or card.is_matched: # C623a or
        return

    card.flip_up()

    if first_card == null: # C626a if
        first_card = card # C652a card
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
    score += 1  # C612c +=
    _clear_selection()


func _handle_mismatch() -> void:
    is_busy = true
    await get_tree().create_timer(flip_back_delay).timeout
    if is_instance_valid(first_card): # C626a if 
        first_card.flip_down()
    if is_instance_valid(second_card):
        second_card.flip_down()
    _clear_selection()
    is_busy = false


func _clear_selection() -> void:
    first_card = null
    second_card = null


func _check_for_win() -> void:
    if pairs_to_find > 0 and score >= pairs_to_find: # C626c >=
        message_label.text = "All pairs found in %d turns!" % turns # C613a "All pairs found in %d turns!"


func update_labels() -> void:
    score_label.text = "Score: %d" % score # C613c "Score: %d"
    turns_label.text = "Turns Taken: %d" % turns
