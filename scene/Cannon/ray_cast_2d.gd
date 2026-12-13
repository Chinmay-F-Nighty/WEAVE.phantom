@tool
extends RayCast2D

@export var cast_speed := 7000.0
@export var max_length := 1000.0
@export var start_offset := Vector2(6, 0)
@export var end_offset := Vector2(6, 5)
var can_dmg: bool = true

#Find target position, end position and Collisions and playerkill code.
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
		laser_end_position += end_offset
	if line_2d:
		line_2d.set_point_position(1, laser_end_position)
	

#ray cast casting script.
@export var is_casting := false: set = set_is_casting

func set_is_casting(new_value: bool) -> void:
	is_casting = new_value
	enabled = is_casting
	set_physics_process(is_casting)
	if is_casting:
		can_dmg = true
		
	else:
		target_position.x = 0.0
		if line_2d:
			line_2d.set_point_position(1,start_offset)
			
					
		
@export var color := Color.WHITE: set = set_color
@onready var line_2d: Line2D = $Line2D
#Line2d Color.
func set_color(new_color: Color) -> void:
	color = new_color
	if line_2d == null:
		return
	line_2d.modulate = new_color
	
		
func _ready() -> void:
	line_2d.points = [start_offset, start_offset]
	set_is_casting(is_casting)
	
	
	
