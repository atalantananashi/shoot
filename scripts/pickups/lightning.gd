extends Area3D


func _process(delta: float) -> void:
	rotate_y(2.0 * delta)


func _on_body_entered(body: Node3D) -> void:
	if body.has_method("collect_lightning"):
		body.collect_lightning()
		queue_free()
