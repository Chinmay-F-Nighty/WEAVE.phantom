extends Area2D
@onready var clam_hitbox =  $ShapeCast2D
@onready var clam_anim: AnimatedSprite2D = $Clam_anim
@onready var shapecast: ShapeCast2D = $ShapeCast2D
# Called when the node enters the scene tree for the first time.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if shapecast.is_colliding():
		clam_anim.play("Close")

	
