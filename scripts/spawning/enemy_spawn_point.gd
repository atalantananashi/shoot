extends Node3D

@export var mob_packed: PackedScene


func _on_timer_timeout() -> void:
	var mob = mob_packed.instantiate()
	var parent = get_tree().current_scene if get_tree().current_scene else get_parent().get_parent()
	parent.add_child(mob)
	mob.global_position = $Marker3D.global_position
	# Летающих мобов (без гравитации) спавним выше в небе
	if mob is RigidBody3D and mob.gravity_scale == 0.0:
		mob.global_position.y += 10.0
