extends Control # C611

const DEFAULT_FLIP_DELAY := 1.2 # C622 constants

@export_file("*.csv") var deck_path := "res://decks/chinese.csv"
@export var rows := 4
@export var columns := 4
@export var flip_back_delay := 1.2

var score: int = 0 # C629 integer is an approprate because the score is counted using whole number.
var turns := 0 # C614 integer: turns should be whole number
var pairs_to_find := 0 # C631 global variables: all the where can use it in this Script.

var first_card: Card = null
var second_card: Card = null
var is_busy := false # C615 Boolean

@onready var board: Board = %Board # C651
@onready var score_label: Label = %ScoreLabel
@onready var turns_label: Label = %TurnsLabel
@onready var message_label: Label = %MessageLabel # C627 GUI: %MessageLabel


func _ready() -> void:
	board.card_flipped.connect(_on_card_flipped)
	%RestartButton.pressed.connect(start_new_game) # C633 GUI controls : %RestarButton
	start_new_game()


func start_new_game() -> void:
	score = 0 # C621 local variables: only in the function can use it.
	turns = 0 # C628 integer: turn need be whole number.
	first_card = null
	second_card = null
	is_busy = false
	message_label.text = ""

	var total_cards := rows * columns
	if total_cards % 2 != 0:
		push_error("A %dx%d board has %d squares, which cannot be filled with pairs"
			% [rows, columns, total_cards])
		return

	pairs_to_find = total_cards / 2 # C612 /
	var all_cards := Deck.load_csv(deck_path)
	var deck := Deck.build(all_cards, pairs_to_find)
	pairs_to_find = deck.size() / 2

	board.build(deck, columns)
	update_labels()


func _on_card_flipped(card: Card) -> void:
	if is_busy or card.is_face_up or card.is_matched: # C623 logical: or
		return

	card.flip_up()

	if first_card == null: # C626 selection: if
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
	first_card.mark_matched()
	second_card.mark_matched()
	score += 1
	_clear_selection() # C625 sequence


func _handle_mismatch() -> void:
	is_busy = true
	await get_tree().create_timer(flip_back_delay).timeout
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
	if pairs_to_find > 0 and score >= pairs_to_find: # C624 conditional operators: >=
		message_label.text = "All pairs found in %d turns!" % turns #C613 text : string "All pairs found in %d turns!"


func update_labels() -> void:
	score_label.text = "Score: %d" % score
	turns_label.text = "Turns Taken: %d" % turns 
