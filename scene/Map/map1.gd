extends TileMap

#Cannon Var
@export var spawn_interval: float = 2.5 
@export var cannon_lifetime: float = 4.0 
var cannon_path := "res://scene/Cannon/cannon.tscn"
var cannon_scene: PackedScene
var cannon_timer: Timer
#Cannon Var end
#Boulder Var
var boulder_path := "res://scene/Falling Rock/falling_rock.tscn" 
var boulder_scene: PackedScene
@export var boulder_lifetime: float = 1.80
@export var boulder_spawn_interval: float = 3.0
var boulder_timer: Timer
#Boulder Var End
#SPINNING SAW var
var saw_scene: PackedScene = load("res://scene/SpinningSaw/spinning_saw.tscn")
@export var saw_lifetime: float = 2.0
@export var saw_spawn_rate: float = 6.0
var saw_timer: Timer
#MUD
var mud_scene: PackedScene = preload("res://scene/MUD/mud.tscn")
var mud_timer: Timer
@export var mud_spawnrate: float = 3.0
@export var mud_lifetime: float = 10.0

#TILEMAP
@onready var tilemap: TileMap = self
	
	
const WALL_LAYER = 1
const FLOOR_LAYER = 0
const DIRS = [Vector2i.UP, Vector2i.DOWN, Vector2i.LEFT, Vector2i.RIGHT]

#TILEMAPEND
#SCORE SYSTEM
var floor1: bool = true
func score_sys() -> void:
	if floor1 and GlobalVar.score >= 50:
		floor1 = false
		await get_tree().create_timer(4).timeout
		cannon_lifetime = 0
		boulder_lifetime = 0
		saw_lifetime = 0
#CANNON STUFF STARt
#Code for rotating the cannon to face the center and spawning on Wall tiles.
func spawn_cannon() -> void:
	if not ResourceLoader.exists(cannon_path):
		push_error("FILE DOES NOT EXIST AT: " + cannon_path)
		return
	
	cannon_scene = load(cannon_path)
	if cannon_scene == null:
		push_error("FILE EXISTS BUT FAILED TO LOAD (Broken dependency inside cannon.tscn)")
		return
	if not floor1:
		return

	#Locate Spawn Cells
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
	get_tree().create_timer(cannon_lifetime).timeout.connect(cannon.queue_free)		
func get_open_direction(cell: Vector2i) -> Vector2i:
	var away : Vector2i = Vector2i.ZERO
	for dir in DIRS:
		var neighbor = cell + dir
		var wall = get_cell_source_id(WALL_LAYER, neighbor) != -1 or get_cell_source_id(FLOOR_LAYER, neighbor) == -1
		if wall:
			away -= dir
	return away
#Code for spawn duration and interval of cannon.
func _timer() -> void:
	spawn_cannon()
	cannon_timer.wait_time = max(cannon_timer.wait_time * 0.95, 1)
func cannon_spawn() -> void:
	spawn_cannon()
	cannon_timer = Timer.new()
	spawn_interval = spawn_interval - 1
	cannon_timer.wait_time = spawn_interval
	cannon_timer.autostart = true
	cannon_timer.timeout.connect(_timer)
	add_child(cannon_timer)
	
#CANNON STUFF END
#BOULDER STUFF
#Choose where to spawn 2 boulders among floor tiles.
func spawn_boulder() -> void:
	
	if not ResourceLoader.exists(boulder_path):
		push_error("BOULDER FILE DOES NOT EXIST AT: " + boulder_path)
		return
	
	boulder_scene = load(boulder_path)
	if boulder_scene == null:
		push_error("BOULDER FILE EXISTS BUT FAILED TO LOAD (Check falling_rock.tscn for broken sprites/scripts)")
		return
	if not floor1:
		return
	var valid_cells: Array[Vector2i] = []	
	
	#Locate Spawn Cells
	for cell in get_used_cells(FLOOR_LAYER):
		var is_wall = get_cell_source_id(WALL_LAYER,cell) != -1
		if not is_wall:
			valid_cells.append(cell)
			
	if valid_cells.is_empty():	
		return
		
	var chosen_cell = valid_cells.pick_random()
	var boulder = boulder_scene.instantiate()
	add_child(boulder)	
	boulder.global_position = tilemap.to_global(tilemap.map_to_local(chosen_cell))
	get_tree().create_timer(boulder_lifetime).timeout.connect(boulder.queue_free)

func boulder_spawn() -> void:
	await get_tree().create_timer(10.0).timeout
	spawn_two_boulder()
	boulder_timer = Timer.new()
	boulder_timer.wait_time = boulder_spawn_interval
	boulder_timer.autostart = true
	boulder_timer.timeout.connect(spawn_two_boulder)
	add_child(boulder_timer)
#Duplicates boulder into 2.
func spawn_two_boulder() -> void:
	for i in range (2):
		spawn_boulder()
#BOULDEDR STUFF END

#SPINNING SAW
#spawn saw on 1 of 4 markr positions.
func spawn_saw() -> void:
	if not floor1:
		return
	var saw = saw_scene.instantiate()
	add_child(saw)
	
func saw_spawn() -> void:
	
	if saw_timer != null:
		return
	await get_tree().create_timer(5.0).timeout
	spawn_saw()
	saw_timer = Timer.new()
	saw_timer.wait_time = saw_spawn_rate
	saw_timer.autostart = true
	saw_timer.timeout.connect(spawn_saw)
	add_child(saw_timer)
#MUD
#Spawns mud on random floor tile.
func spawn_mud() -> void:
	if mud_lifetime == null:
		return
	await get_tree().create_timer(0.1).timeout
	mud_spawn()
	mud_timer = Timer.new()
	mud_timer.wait_time = mud_spawnrate
	mud_timer.autostart = true
	mud_timer.timeout.connect(mud_spawn)
	add_child(mud_timer)
	
func mud_spawn()-> void:
	if not floor1:
		return
	var valid_cells: Array[Vector2i] = []	
	
	#Locate Spawn Cells
	for cell in get_used_cells(FLOOR_LAYER):
		var is_wall = get_cell_source_id(WALL_LAYER,cell) != -1
		if not is_wall:
			valid_cells.append(cell)
			
	if valid_cells.is_empty():	
		return
		
	var chosen_cell = valid_cells.pick_random()
	print("cells: ", valid_cells.size(), " chosen: ", chosen_cell)
	var mud = mud_scene.instantiate()
	add_child(mud)	
	mud.global_position = tilemap.to_global(tilemap.map_to_local(chosen_cell))
	get_tree().create_timer(mud_lifetime).timeout.connect(mud.queue_free)
func _process(_delta: float) -> void:
	score_sys()
	
func _ready() -> void:
	if floor1:
		cannon_spawn()
		boulder_spawn()
		saw_spawn()
		spawn_mud()
