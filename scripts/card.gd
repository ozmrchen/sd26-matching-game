class_name Card
extends Button 

signal flipped(card: Card)

var pair_id := ""

var is_face_up := false
var is_matched := false

@onready var word_label: Label = $Face/Word
@onready var picture: TextureRect = $Face/Picture
@onready var back: Panel = $Back


func _ready() -> void: 
    pressed.connect(_on_pressed)
    flip_down()


func setup(id: String, text: String, image_path: String) -> void:
    pair_id = id

    word_label.text = text
    word_label.visible = text != ""

    var has_image := image_path != "" and ResourceLoader.exists(image_path)
    ## C723b: Checks that the image resource exists before loading it.
    if has_image:
        picture.texture = load(image_path)
    picture.visible = has_image


func flip_up() -> void:
    is_face_up = true
    back.hide()


func flip_down() -> void:
    is_face_up = false
    back.show()


func mark_matched() -> void:
    is_matched = true
    disabled = true


func _on_pressed() -> void:
    ## C745b: Validation before processing
    ## Rejects input if already face-up or already matched.
    if is_face_up or is_matched:
        return
    flipped.emit(self)
