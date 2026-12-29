extends Control

var victorious: bool = false

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	z_index = 100
	if victorious:
		$VBoxContainer/Label.text = "ПОБЕДА!"
	else:
		$VBoxContainer/Label.text = "ПОРАЖЕНИЕ!"
	$Restart.pressed.connect(_on_restart_pressed)
	$MainMenu.pressed.connect(_on_main_menu_pressed)

func _on_restart_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()

func _on_main_menu_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/ui/main_menu.tscn")
