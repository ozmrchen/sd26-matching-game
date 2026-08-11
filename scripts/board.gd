class_name Board
extends GridContainer

signal card_flipped(card: Card)

@export var card_scene: PackedScene
@export var card_size := Vector2(150, 140)

func build(deck: Array, column_count: int) -> void:
    columns = maxi(1, column_count)
    clear()
# C744
# Iterates through every deck entry and creates a corresponding
# card object for the game board.
    for entry in deck: # C632a
        var card: Card = card_scene.instantiate()
        card.custom_minimum_size = card_size
        add_child(card)
        # C743
        # Passes the pair identifier, text and image data from the deck
        # record into the card object.
        card.setup(entry["pair"], entry["text"], entry["image"]) # C636a ["pair", "text", "image"]
        card.flipped.connect(_on_card_flipped)


func clear() -> void:
    # C744
    # Loops through all existing child nodes and removes them from
    # the board.
    for child in get_children():
        child.queue_free()
        remove_child(child)


func cards() -> Array[Card]:
    var found: Array[Card] = []
    for child in get_children():
        if child is Card:
            found.append(child)
    return found


func _on_card_flipped(card: Card) -> void:
    card_flipped.emit(card)
