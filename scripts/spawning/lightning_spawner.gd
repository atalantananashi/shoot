extends Node3D

@export var lightning_packed: PackedScene = preload("res://scenes/pickups/lightning.tscn")


func _ready() -> void:
	_on_timer_timeout()
	_on_timer_timeout()


func _on_timer_timeout() -> void:
	var free_points = []
	for point in $SpawnPoints.get_children():
		if point.get_child_count() == 0:
			free_points.append(point)
	if free_points.is_empty():
		return
	var random_point = free_points.pick_random()
	var lightning = lightning_packed.instantiate()
	random_point.add_child(lightning)
