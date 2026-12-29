extends Control

func _ready() -> void:
	get_tree().paused = false
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

func _on_play_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/game/game.tscn")

func _on_texture_button_pressed() -> void:
	get_tree().quit()
