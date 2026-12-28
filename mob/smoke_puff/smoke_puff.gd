extends Node3D


func _ready() -> void:
	%Sound.play()
	%KOSound.play()
	await %AnimationPlayer.animation_finished
	queue_free()
