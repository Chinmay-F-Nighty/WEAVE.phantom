extends ShapeCast2D
var can_slow = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	if is_colliding():
		for i in get_collision_count():
			var collider = get_collider(i)
			if collider != null and collider.has_method("slow_down"):
				if can_slow != collider:	
					collider.slow_down(true)
					can_slow = collider
					
	elif can_slow != null:
		can_slow.slow_down(false)
		can_slow = null
