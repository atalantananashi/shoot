extends Area3D
const SPEED = 100.0 
const RANGE = 400.0 

var travelled_distane = 0.0 


func _physics_process(delta: float) -> void:
	position += -transform.basis.z * SPEED * delta
	travelled_distane += SPEED * delta 
	if travelled_distane > RANGE:
		queue_free()


func _on_body_entered(body: Node3D) -> void:
	queue_free()
	if body.has_method("take_damage"):
		body.take_damage()
