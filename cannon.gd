extends Node2D

@onready var laser:RayCast2D = $RayCast2D

func _ready() -> void:
	laser.is_casting = false
	await get_tree().create_timer(2.0).timeout
	
	if is_inside_tree():
		laser.is_casting = true
	
	
