extends Node2D

@onready var laser = $RayCast2D
@onready var canon_anim: AnimatedSprite2D = $Canon
#Plays animation
func _ready() -> void:
	canon_anim.play("charging")
	laser.is_casting = false
	await get_tree().create_timer(2.0).timeout
	
	
	if is_inside_tree():
		laser.is_casting = true
		
	
