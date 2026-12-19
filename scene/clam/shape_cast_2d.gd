extends ShapeCast2D
var can_dmg: bool = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:

	if is_colliding() and can_dmg:
		for i in get_collision_count():
			var collider = get_collider(i)
			if collider != null and collider.has_method("take_damage"):
				if collider.has_method("dissapear"):
					collider.dissapear(false)
				collider.dissapear(false)
				can_dmg = false
	pass
