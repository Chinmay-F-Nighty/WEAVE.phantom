extends Node2D
@onready var lava_hitbox = $Lavahitbox
@onready var lava_anim: AnimatedSprite2D = $Lava

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	lava_anim.play("lavapour")
	lava_hitbox.enabled = false
	await get_tree().create_timer(1.2).timeout
	lava_hitbox.enabled = true
	await get_tree().create_timer(4.0).timeout
	queue_free()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
