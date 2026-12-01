extends Node2D
@onready var mud_hitbox = $Mudhitbox
@onready var mud_anim: AnimatedSprite2D =$Mud

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	mud_anim.play("mudspread")
	mud_hitbox.enabled = true
	await get_tree().create_timer(10.0).timeout
	queue_free()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
