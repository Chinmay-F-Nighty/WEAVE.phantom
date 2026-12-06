extends ShapeCast2D
var can_dmg: bool = true
var can_dmgE: bool = true
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _physics_process(delta: float) -> void:
	if is_colliding() and can_dmg:
		for i in get_collision_count():
			var collider = get_collider(i)
			if can_dmg and collider != null and collider.has_method("take_damage"):
				collider.take_damage(100)
				can_dmg = false
				
	if is_colliding() and can_dmgE:
		for j in get_collision_count():
			var enemycollider = get_collider(j)
			if can_dmgE and enemycollider != null and enemycollider.has_method("enemy_take_damage"):
				enemycollider.enemy_take_damage(100)
				can_dmgE = false 
	pass
