extends Node2D
@onready var rock_hitbox = $ShapeCast2D
@onready var falling_anim: AnimatedSprite2D = $FallingRock


func _ready() -> void:
	falling_anim.play("Falling_rock")
	rock_hitbox.enabled = false
	await get_tree().create_timer(1.2).timeout
	rock_hitbox.enabled = true
	await get_tree().create_timer(1.0).timeout
	queue_free()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
