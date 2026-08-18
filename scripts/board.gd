class_name Board
extends GridContainer

signal card_flipped(card: Card)

@export var card_scene: PackedScene
@export var card_size := Vector2(150, 140)

func build(deck: Array, column_count: int) -> void: 
	columns = maxi(1, column_count) # C725 range validation: Ensure the column count is at least 1.
	clear()
	for entry in deck:
		var card: Card = card_scene.instantiate()
		card.custom_minimum_size = card_size
		add_child(card)
		card.setup(entry["pair"], entry["text"], entry["image"])
		card.flipped.connect(_on_card_flipped)


func clear() -> void:
	for child in get_children():
		child.queue_free()
		remove_child(child)


func cards() -> Array[Card]: 
	var found: Array[Card] = []
	for child in get_children():
		if child is Card: # C724 type check: only card nodes is counted.
			found.append(child)
	return found


func _on_card_flipped(card: Card) -> void:
	card_flipped.emit(card)
