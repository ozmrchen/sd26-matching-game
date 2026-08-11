extends Control  # C611b  # C741b



func _on_button_pressed() -> void: # C641b
    # C742
    # Changes the current scene to the main game scene when the
    # button is pressed.
    get_tree().change_scene_to_file("res://scenes/main.tscn") # C642b
