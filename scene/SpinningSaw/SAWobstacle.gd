extends Node2D
@onready var path_2d: Path2D = $Path2D
@onready var spawn_points = $SpawnPoints.get_children()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("SCRIPT RUnning")
	var chosen_spawn = spawn_points.pick_random()
	path_2d.global_position = chosen_spawn.global_position
	path_2d.global_rotation = chosen_spawn.global_rotation
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
