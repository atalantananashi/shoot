extends Node3D

@export var mob_scenes: Array[PackedScene] = [
	preload("res://scenes/enemies/bat/bat.tscn"),
	preload("res://scenes/enemies/insect/insect.tscn")
]


func _on_timer_timeout() -> void:
	var spawners = get_children()
	if spawners.is_empty() or mob_scenes.is_empty():
		return
	var random_spawner = spawners.pick_random()
	random_spawner.mob_packed = mob_scenes.pick_random()
	random_spawner._on_timer_timeout()
