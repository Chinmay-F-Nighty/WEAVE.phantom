extends TileMap
#Cannon Var
@export var spawn_interval: float = 3.0 
@export var cannon_lifetime: float = 4.0 
@export var cannon_scene: PackedScene = preload("res://scene/cannon.tscn")
#Cannon Var end

@export var boulder_scene: PackedScene = preload("res://scene/falling_rock.tscn")
@export var boulder_lifetime: float = 1.80
@export var boulder_spawn_interval: float = 3.0


@onready var tilemap: TileMap = self
var timer: Timer
	
const WALL_LAYER = 1
const FLOOR_LAYER = 0
const DIRS = [Vector2i.UP, Vector2i.DOWN, Vector2i.LEFT, Vector2i.RIGHT]

 #ALL OF THIS IS FOR THE CANNON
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

func _timer() -> void:
	spawn_cannon()
	timer.wait_time = max(timer.wait_time * 0.95, 1)

func cannon_spawn() -> void:

	spawn_cannon()
	timer = Timer.new()
	spawn_interval = spawn_interval - 1
	timer.wait_time = spawn_interval
	timer.autostart = true
	timer.timeout.connect(_timer)
	add_child(timer)
	
#CANNON STUFF END
#BOULDER STUFF
func spawn_boulder() -> void:	
	
	var valid_cells: Array[Vector2i] = []	
	
	for cell in get_used_cells(FLOOR_LAYER):
		var is_wall = get_cell_source_id(WALL_LAYER,cell) != -1
		if not is_wall:
			valid_cells.append(cell)
			
	if valid_cells.is_empty():	
		return
		
	var chosen_cell = valid_cells.pick_random()
	print("cells: ", valid_cells.size(), " chosen: ", chosen_cell)
	var boulder = boulder_scene.instantiate()
	add_child(boulder)	
	boulder.global_position = tilemap.to_global(tilemap.map_to_local(chosen_cell))
	get_tree().create_timer(boulder_lifetime).timeout.connect(boulder.queue_free)
func boulder_spawn() -> void:
	await get_tree().create_timer(10.0).timeout
	spawn_boulder()
	timer = Timer.new()
	timer.wait_time = boulder_spawn_interval
	timer.autostart = true
	timer.timeout.connect(spawn_boulder)
	add_child(timer)
#BOULDEDR STUFF END

func _process(delta: float) -> void:
	pass
func _ready() -> void:
	cannon_spawn()
	boulder_spawn()
