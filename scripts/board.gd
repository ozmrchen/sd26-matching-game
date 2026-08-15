class_name Board
extends GridContainer

signal card_flipped(card: Card)

@export var card_scene: PackedScene
@export var card_size := Vector2(150, 140)

func build(deck: Array, column_count: int) -> void:
    ## C725b : Range validation
    ## Ensures column count is never less than 1 — prevents invalid layout.
    columns = maxi(1, column_count)# C725 Ensures the column count is at least 1.
    clear()
    for entry in deck:
        var card: Card = card_scene.instantiate()
        card.custom_minimum_size = card_size
        add_child(card)
        # C743
        # Passes the pair identifier, text and image data from the deck
        # record into the card object.
        card.setup(entry["pair"], entry["text"], entry["image"])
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
        if child is Card: # C724a — type check: only Card nodes are counted
            found.append(child)
    return found


func _on_card_flipped(card: Card) -> void:
    card_flipped.emit(card)
