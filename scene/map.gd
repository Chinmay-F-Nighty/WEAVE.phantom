extends TileMap

@export var spawn_interval: float = 3.0 
@export var cannon_lifetime: float = 3.0 
@export var cannon_scene: PackedScene = preload("res://scene/cannon.tscn")
@onready var tilemap: TileMap = self
var timer: Timer
	
const WALL_LAYER = 1
const FLOOR_LAYER = 0
const DIRS = [Vector2i.UP, Vector2i.DOWN, Vector2i.LEFT, Vector2i.RIGHT]

func spawn_cannon() -> void:
	
	var valid_cells: Array[Vector2i] = []	
	
	for cell in get_used_cells(FLOOR_LAYER):
		var data = get_cell_tile_data(FLOOR_LAYER,cell)
		if data and data.get_custom_data("can_spawn"):
			valid_cells.append(cell)
			
	if valid_cells.is_empty():
		return
		
	var chosen_cell = valid_cells.pick_random()
	
	var cannon = cannon_scene.instantiate()
	add_child(cannon)	
	cannon.global_position = tilemap.to_global(tilemap.map_to_local(chosen_cell))
	var dir = get_open_direction(chosen_cell)
	if dir != Vector2i.ZERO:
		cannon.rotation = Vector2(dir).angle()
	get_tree(). create_timer(cannon_lifetime).timeout.connect(cannon.queue_free)
		
func get_open_direction(cell: Vector2i) -> Vector2i:
	var away : Vector2i = Vector2i.ZERO
	for dir in DIRS:
		var neighbor = cell + dir
		var wall = get_cell_source_id(WALL_LAYER, neighbor) != -1 or get_cell_source_id(FLOOR_LAYER, neighbor) == -1
		if wall:
			away -= dir
	return away
# spawn Cannon
func _timer() -> void:
	spawn_cannon()
	timer.wait_time = max(timer.wait_time * 0.95, 0.1)

func _ready() -> void:
	spawn_cannon()
	timer = Timer.new()
	timer.wait_time = spawn_interval
	timer.autostart = true
	timer.timeout.connect(_timer)
	add_child(timer)
	spawn_interval = spawn_interval - 1
	
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
