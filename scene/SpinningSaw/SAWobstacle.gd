extends Node2D
@onready var spawn_points = $SpawnPoints.get_children()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var chosen_spawn = spawn_points.pick_random()
	global_position = chosen_spawn.global_position
	global_rotation = chosen_spawn.global_rotation
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
