extends RigidBody3D

const SMOKE_PUFF = preload("res://scenes/effects/smoke_puff.tscn")

var speed = randf_range(6.0, 9.5)
var hitpoint: int = 60
var damage: int = 30
var move_dir: Vector3 = Vector3.FORWARD

@onready var bat_model = %bat_model
@onready var generator = get_node_or_null("/root/game/Generator")


func _physics_process(delta: float) -> void:
	if not is_instance_valid(generator):
		return

	var to_gen = generator.global_position - global_position
	var dist_xz = Vector2(to_gen.x, to_gen.z).length()

	var desired_dir = Vector3(to_gen.x, 0.0, to_gen.z)
	if desired_dir.length() > 0.001:
		desired_dir = desired_dir.normalized()
		desired_dir = _avoid_walls(desired_dir)
		move_dir = move_dir.lerp(desired_dir, 6.0 * delta).normalized()
		bat_model.rotation.y = Vector3.FORWARD.signed_angle_to(move_dir, Vector3.UP) + PI

	# Летим высоко над препятствиями, а за 25 м до генератора пикируем вниз
	var target_y = 13.0 if dist_xz > 25.0 else generator.global_position.y + 1.5
	var target_y_vel = clamp((target_y - global_position.y) * 2.0, -5.0, 5.0)
	linear_velocity = Vector3(move_dir.x * speed, target_y_vel, move_dir.z * speed)


func _avoid_walls(dir: Vector3) -> Vector3:
	var space = get_world_3d().direct_space_state
	var from = global_position
	var hit = space.intersect_ray(PhysicsRayQueryParameters3D.create(from, from + dir * 7.0, 1, [get_rid()]))
	if not hit:
		return dir

	var left_dir = dir.rotated(Vector3.UP, 1.1)
	var right_dir = dir.rotated(Vector3.UP, -1.1)
	var hit_left = space.intersect_ray(PhysicsRayQueryParameters3D.create(from, from + left_dir * 8.0, 1, [get_rid()]))
	var hit_right = space.intersect_ray(PhysicsRayQueryParameters3D.create(from, from + right_dir * 8.0, 1, [get_rid()]))

	if not hit_left:
		return left_dir
	if not hit_right:
		return right_dir
	if from.distance_to(hit_left.position) > from.distance_to(hit_right.position):
		return left_dir
	return right_dir


func take_damage() -> void:
	if hitpoint <= 0:
		return
	hitpoint -= damage
	bat_model.hurt()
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
