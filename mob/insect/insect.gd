extends RigidBody3D

const SMOKE_PUFF = preload("res://mob/smoke_puff/smoke_puff.tscn")

var speed = randf_range(14.0, 22.0)
var hitpoint: int = 90
var damage: int = 30
var move_dir: Vector3 = Vector3.FORWARD

@onready var insect_model: Node3D = %Insect_model
@onready var nav_agent: NavigationAgent3D = $NavigationAgent3D
@onready var target = get_node_or_null("/root/game/Player")


func _physics_process(delta: float) -> void:
	if not is_instance_valid(target):
		return

	nav_agent.target_position = target.global_position
	var next_pos: Vector3 = nav_agent.get_next_path_position()
	var dir: Vector3 = global_position.direction_to(next_pos)
	dir.y = 0.0

	if dir.length() > 0.001:
		dir = dir.normalized()
		move_dir = move_dir.lerp(dir, 8.0 * delta).normalized()
		insect_model.rotation.y = Vector3.FORWARD.signed_angle_to(move_dir, Vector3.UP) + PI

	linear_velocity = Vector3(move_dir.x * speed, linear_velocity.y, move_dir.z * speed)


func take_damage() -> void:
	if hitpoint <= 0:
		return
	hitpoint -= damage
	$HurtSound.play()
	if hitpoint <= 0:
		var puff = SMOKE_PUFF.instantiate()
		get_parent().add_child(puff)
		puff.global_position = global_position
		queue_free()


func _on_body_entered(body: Node3D) -> void:
	if body == self:
		return
	if body.has_method("take_damage"):
		body.take_damage()
		queue_free()
