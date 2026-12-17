extends Area2D
@onready var clam_hitbox =  $ShapeCast2D
@onready var clam_anim: AnimatedSprite2D = $Clam_anim

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	clam_anim.play("Close")
	clam_hitbox.enabled = false
	await get_tree().create_timer(0.5).timeout
	clam_hitbox.enabled = true
	queue_free()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
