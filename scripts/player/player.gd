extends CharacterBody3D

signal game_over(victorious: bool)
signal update_hp_player(hp_bar_value: int)
signal lightning_collected(amount: int)

@export var bullet: PackedScene

var hitpoint: int = 100
var hitpoints_max: int
var damage: int = 30


func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	hitpoints_max = hitpoint
	update_hp_player.emit(100)


func _unhandled_input(event) -> void:
	if event is InputEventMouseMotion:
		rotation_degrees.y -= event.relative.x * 0.5
		%Camera3D.rotation_degrees.x -= event.relative.y * 0.2
		%Camera3D.rotation_degrees.x = clamp(%Camera3D.rotation_degrees.x, -60.0, 60.0)
	elif event.is_action_pressed("shoot"):
		if Input.get_mouse_mode() != Input.MOUSE_MODE_CAPTURED:
			Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
			return
		_shoot()
	elif event.is_action_pressed("ui_cancel"):
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)


func _physics_process(delta: float) -> void:
	const SPEED = 30.0

	var input_direction_2D = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	var input_direction_3D = Vector3(input_direction_2D.x, 0.0, input_direction_2D.y)
	var direction = transform.basis * input_direction_3D

	var accel: float = 10.0 if is_on_floor() else 2.5
	velocity.x = lerp(velocity.x, direction.x * SPEED, accel * delta)
	velocity.z = lerp(velocity.z, direction.z * SPEED, accel * delta)

	velocity.y -= 20.0 * delta
	if Input.is_action_just_pressed("+jump") and is_on_floor():
		velocity.y += 35.0
	elif Input.is_action_just_released("+jump") and velocity.y > 0.0:
		velocity.y = 0.0

	move_and_slide()


func _shoot() -> void:
	const BULLET_3D = preload("res://scenes/weapons/bullet_3d.tscn")
	var new_bullet = BULLET_3D.instantiate()
	%Marker3D.add_child(new_bullet)
	new_bullet.global_transform = %Marker3D.global_transform
	$ShootSound.play()


func collect_lightning() -> void:
	lightning_collected.emit(10)


func take_damage() -> void:
	if hitpoint <= 0:
		return
	hitpoint -= damage
	update_hp_player.emit(max(0, (hitpoint * 100) / hitpoints_max))
	if hitpoint <= 0:
		game_over.emit(false)
