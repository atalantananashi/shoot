extends Node3D

const END_GAME_SCREEN = preload("res://scenes/ui/end_game_screen.tscn")

var is_game_over: bool = false
var spawn_stage: int = 0


func _ready() -> void:
	$Generator.update_hp_bar.connect($Player/UI.update_hp_bar)
	$Player.update_hp_player.connect($Player/UI.update_hp_player)
	$Player.lightning_collected.connect(_on_lightning_collected)
	$Generator.update_points_generator.connect($Player/UI.update_points_generator)
	$Generator.update_points_generator.connect(_on_points_updated)
	$Generator.game_over.connect(_on_game_over)
	$Player.game_over.connect(_on_game_over)


func _on_lightning_collected(amount: int) -> void:
	$Generator.add_points(float(amount))


func _on_points_updated(percent: int) -> void:
	var new_stage: int = 0
	var new_time: float = 6.0
	if percent >= 75:
		new_stage = 3
		new_time = 1.3
	elif percent >= 50:
		new_stage = 2
		new_time = 2.5
	elif percent >= 25:
		new_stage = 1
		new_time = 4.0

	if new_stage > spawn_stage:
		spawn_stage = new_stage
		$Timer.start(new_time)


func _on_game_over(victorious: bool) -> void:
	if is_game_over:
		return
	is_game_over = true
	var screen = END_GAME_SCREEN.instantiate()
	screen.victorious = victorious
	add_child(screen)
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	get_tree().paused = true
