extends PathFollow2D
@onready var saw_anim: AnimatedSprite2D = $Saw_anim
var speed = 0.1


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	saw_anim.play("spinning_saw")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	progress_ratio += delta * speed
	if progress_ratio >= 0.99:
		queue_free()
