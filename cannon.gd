extends Node2D

@onready var laser:RayCast2D = $RayCast2D

func _ready() -> void:
	laser.is_casting = true
