extends Node2D

@onready var ray: RayCast2D = $RayCast2D
@onready var line: Line2D = $Line2D
@onready var timer: Timer = $Timer
func _ready() -> void:
	timer.timeout.connect(fire)
	timer.start(2.0)

func fire() -> void:
	print("target: ", ray.target_position, " ray rotation: ", ray.rotation_degrees, " cannon rotation: ", get_parent().name, " ", rotation_degrees)
	ray.force_raycast_update()
	
	var end := ray.target_position
	if ray.is_colliding():
		end = ray.to_local(ray.get_collision_point())
		
	line.points = [ray.position, end]
	line.z_index = 20
	line.width = 6
	line.default_color = Color.RED
	line.show()
	
	await get_tree().create_timer(0.2).timeout
	line.hide()
