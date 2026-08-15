extends Control 
## C711 — naming conventions in this project:
## variables and functions snake_case; constants UPPER_SNAKE_CASE;
## classes and nodes PascalCase; signals snake_case, past tense

## C712: chinese-english matching game: matching chinese and english word,
## get score feedback and have a clear homepage.

const DEFAULT_FLIP_DELAY := 1.2 

@export_file("*.csv") var deck_path := "res://decks/chinese.csv" 
@export var rows := 4
@export var columns := 4
@export var flip_back_delay := 1.2


var score: int = 0 
var turns := 0 
var pairs_to_find := 0

var first_card: Card = null 
var second_card: Card = null
var is_busy := false  

@onready var board: Board = %Board 
@onready var score_label: Label = %ScoreLabel 
@onready var turns_label: Label = %TurnsLabel 
@onready var message_label: Label = %MessageLabel ## C731: Connects game signals and button input to game functions.


func _ready() -> void:  
    board.card_flipped.connect(_on_card_flipped)
    %RestartButton.pressed.connect(start_new_game)
    start_new_game()


func start_new_game() -> void:
    ## C733:
    ## "Integer is appropriate because score is counted using whole numbers"
    score = 0 
    turns = 0 
    first_card = null
    second_card = null
    is_busy = false
    message_label.text = ""

    
    var total_cards := rows * columns
    if total_cards % 2 != 0:  ## C753: Checks that the board size is reasonable and can form pairs.
        push_error("A %dx%d board has %d squares, which cannot be filled with pairs"
            % [rows, columns, total_cards]) 
        return

    pairs_to_find = total_cards / 2
    ## C732:
    ## Loads card data from the CSV file and creates the deck.
    var all_cards := Deck.load_csv(deck_path)
    var deck := Deck.build(all_cards, pairs_to_find)
    ## C723a:
    ## Uses the loaded data to set the number of pairs in the game.
    pairs_to_find = deck.size() / 2


    board.build(deck, columns)
    update_labels()


func _on_card_flipped(card: Card) -> void:
    if is_busy or card.is_face_up or card.is_matched: 
        return

    card.flip_up()

    if first_card == null:
        first_card = card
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
    ## C742:
    ## Uses a separate function so match and mismatch handling
    ## follow the same structure and the main function stays clear.
    first_card.mark_matched()
    second_card.mark_matched()
    score += 1 
    _clear_selection()


func _handle_mismatch() -> void:
    ## C743:
    ## Uses the selected card data to reset an unsuccessful match.
    is_busy = true
    await get_tree().create_timer(flip_back_delay).timeout
    if is_instance_valid(first_card): # C734: The board may have been rebuilt while we were waiting
        first_card.flip_down()
    if is_instance_valid(second_card):
        second_card.flip_down()
    _clear_selection()
    is_busy = false


func _clear_selection() -> void:
    ## C744:
    ## Clears the selected cards after each attempt.
    first_card = null
    second_card = null


func _check_for_win() -> void:
    if pairs_to_find > 0 and score >= pairs_to_find: 
        message_label.text = "All pairs found in %d turns!" % turns


func update_labels() -> void:
    score_label.text = "Score: %d" % score
    turns_label.text = "Turns Taken: %d" % turns
