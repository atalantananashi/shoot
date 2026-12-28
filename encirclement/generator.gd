extends RigidBody3D

@onready var sketchfab_model: Node3D = $Sketchfab_Scene/Sketchfab_model
@onready var animation_tree: AnimationTree = %AnimationTree
@onready var arrow_beacon: Node3D = $ArrowBeacon

var hitpoint: int = 100
var damage: int = 30
var hitpoints_max: int
var point_max: float = 180.0
var point: float = 0.0
var _arrow_time: float = 0.0
var _arrow_base_y: float = 0.0

signal update_hp_bar(hp_bar_value: int)
signal update_points_generator(hp_bar_value: int)
signal game_over(victorious: bool)

func _ready() -> void:
	hitpoints_max = hitpoint
	_arrow_base_y = arrow_beacon.position.y


func _process(delta: float) -> void:
	_arrow_time += delta
	arrow_beacon.rotate_y(2.0 * delta)
	arrow_beacon.position.y = _arrow_base_y + sin(_arrow_time * 3.0) * 2.5

func take_damage() -> void:
	if hitpoint <= 0:
		return
	hitpoint -= damage
	animation_tree.set("parameters/OneShot/request", AnimationNodeOneShot.ONE_SHOT_REQUEST_FIRE)
	update_hp_bar.emit(max(0, (hitpoint * 100) / hitpoints_max))
	if hitpoint <= 0:
		game_over.emit(false)

func add_points(extra: float) -> void:
	if hitpoint <= 0 or point >= point_max:
		return
	point = min(point + extra, point_max)
	update_points_generator.emit(int((point * 100.0) / point_max))
	if point >= point_max:
		game_over.emit(true)


func _on_timer_generator_timeout() -> void:
	if hitpoint <= 0:
		return
	if point < point_max:
		point = min(point + 2.5, point_max)
		update_points_generator.emit(int((point * 100.0) / point_max))
	if point >= point_max:
		game_over.emit(true)
