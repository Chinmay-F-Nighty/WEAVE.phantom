extends RayCast2D
@export var cast_speed := 7000.0
@export var max_length := 1000.0
@export var rotation_speed: = 0.25
@export var start_offset := Vector2(15, 0)
@export var end_offset := Vector2(6, 5)
@onready var line_1: Line2D = $Line2D
@export var is_casting := true: set = set_is_casting
var can_dmg: bool = true
@export var color := Color.WHITE: set = set_color


func set_color(new_color: Color) -> void:
	color = new_color
	if line_1 == null:
		return
	line_1.modulate = new_color

func _ready() -> void:
	set_physics_process(is_casting)
	if line_1:
		line_1.points = [start_offset, start_offset]
		
	line_1.points = [start_offset, start_offset]
	set_is_casting(is_casting)
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	
	rotation += rotation_speed * delta
	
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
		line_1.set_point_position(0, start_offset)
		line_1.set_point_position(1,laser_end_position)
			
func set_is_casting(new_value: bool) -> void:
	is_casting = new_value
	enabled = is_casting
	set_physics_process(is_casting)
	if is_casting:
		can_dmg = true
		
	else:
		target_position.x = 0.0
		if line_1:
			line_1.set_point_position(0, start_offset)
			line_1.set_point_position(1,start_offset)

	
			
