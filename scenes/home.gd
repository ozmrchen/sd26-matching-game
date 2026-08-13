extends Control  



func _on_button_pressed() -> void: 
    # C742
    # Changes the current scene to the main game scene when the
    # button is pressed.
    get_tree().change_scene_to_file("res://scenes/main.tscn") 
