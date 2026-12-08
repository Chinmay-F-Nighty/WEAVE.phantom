extends RayCast2D
@export var cast_speed := 7000.0
@export var max_length := 1000.0


@onready var line_1: Line2D = $Line2D

var can_dmg: bool = true


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	target_position.x = move_toward(
		target_position.x,
		max_length,
		cast_speed * delta
	)
	
	var laser_end_position := target_position
	force_raycast_update()
	
	if is_colliding() and can_dmg:
		var collider = get_collider()
		if can_dmg and collider != null and collider.has_method("take_damage"):
			collider.take_damage(100)
			can_dmg = false
		
	if is_colliding():
		laser_end_position = to_local(get_collision_point())
		if line_1:
			line_1.set_point_position(1,laser_end_position)
				
		
