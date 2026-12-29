extends Control

func _ready() -> void: 
	pass
# Called when the node enters the scene tree for the first time.
func update_hp_bar(new_value: int) -> void:
	%HitpointsBar/TextureProgressBar.value = new_value
func update_hp_player(new_value: int) -> void:
	%HitpointsPlayer/TextureProgressBar.value = new_value	
func update_points_generator(new_value:int )-> void: 
	$PointsGenerator/TextureProgressBar.value = new_value
