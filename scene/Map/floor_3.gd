extends Node2D
@onready var floor3: TileMapLayer = $floor3
@onready var wall3: TileMapLayer = $Wall3


@export var serp_interval: float = 0.75
@export var serp_lifetime: float = 4.0 
var serp_path := "res://scene/Serpent/serpent.tscn"
var serp_scene: PackedScene = load(serp_path)
var serp_timer: Timer
@export var margin_top: float = 32.0
@export var margin_bottom: float = 32.0

@export var current_interval: float = 5
@export var current_lifetime: float = 10
var current_path := "res://scene/Currentfl3/current.tscn"
var current_scene: PackedScene = load(current_path)
var current_timer : Timer

@export var squid_interval: float = 20
@export var squid_lifetime: float = 10
var squid_path := "res://scene/squid/squid.tscn"
var squid_scene: PackedScene = load(squid_path)
var squid_timer: Timer

@export var ink_interval: float = 1
@export var ink_lifetime: float = 1
var ink_path := "res://scene/squid/ink.tscn"
var ink_scene: PackedScene = load(ink_path)
var ink_timer: Timer

@export var clam_interval: float = 5
@export var clam_lifetime: float = 15
var clam_path := "res://scene/clam/clam.tscn"
var clam_scene: PackedScene = load(clam_path)
var clam_timer: Timer


#Parameters for floors.
var floor1: bool = false
var Floor2: bool = false
var Floor3: bool = true

#Score sys same as floor 1 n 2
func score_sys() -> void:
	
	if Floor3 and GlobalVar.score >= 50:
		Floor3 = false
		await get_tree().create_timer(4).timeout
		serp_lifetime = 0
#Spawns serpent at random y lvl off the leftside of screen.
func serpent() -> void:
	if not Floor3:
		return
	var serpent = serp_scene.instantiate()
	var screen_height = get_viewport_rect().size.y
	
	var y_spawn = randf_range(margin_top, screen_height - margin_bottom)
	
	serpent.position = Vector2(-50.0, y_spawn)
	add_child(serpent)
func serp_spawn():
	await get_tree().create_timer(2).timeout
	serpent()
	serp_timer = Timer.new()
	serp_timer.wait_time = serp_interval
	serp_timer.autostart = true
	serp_timer.timeout.connect(serpent)
	add_child(serp_timer)

func current_spawn():
	if current_timer == null:
		await get_tree().create_timer(1).timeout
		current_timer = Timer.new()
		current_timer.wait_time = current_interval
		current_timer.autostart = true
		current_timer.timeout.connect(current_spawn)
		add_child(current_timer)
		
	if not floor3:
		return
	#Locate cells for spawning
	var valid_cells: Array[Vector2i] = floor3.get_used_cells()
	if valid_cells.is_empty():
		return
	var choosen_cell: Vector2i = valid_cells.pick_random()
	var currenthole = current_scene.instantiate()
	add_child(currenthole)
	
	currenthole.global_position = floor3.to_global(wall3.map_to_local(choosen_cell))
	get_tree().create_timer(current_lifetime).timeout.connect(currenthole.queue_free)
		

func clam_spawn():
	if clam_timer == null:
		await get_tree().create_timer(1).timeout
		clam_timer = Timer.new()
		clam_timer.wait_time = clam_interval
		clam_timer.one_shot = false
		clam_timer.autostart = true
		clam_timer.timeout.connect(clam_spawn)
		add_child(clam_timer)
		
	if not floor3:
		return
	#locate cells for spawn
	var valid_cells: Array[Vector2i] = floor3.get_used_cells()
	if valid_cells.is_empty():
		return
	var choosen_cell: Vector2i = valid_cells.pick_random()
	var clampearl = clam_scene.instantiate()
	add_child(clampearl)
	
	clampearl.global_position = floor3.to_global(wall3.map_to_local(choosen_cell))
	get_tree().create_timer(clam_lifetime).timeout.connect(clampearl.queue_free)
		
		

func spawn_squid() -> void:
	if not Floor3:
		return
	#Locate Spawn cells
	var valid_cells: Array[Vector2i] = wall3.get_used_cells()
	if valid_cells.is_empty():
		return
	var squids_spawn: Vector2i = valid_cells.pick_random()
	var squid = squid_scene.instantiate()
	add_child(squid)
	squid.global_position = floor3.to_global(wall3.map_to_local(squids_spawn))
	rotation_to_center(squid, squids_spawn)
	get_tree().create_timer(squid_lifetime).timeout.connect(squid.queue_free)


func rotation_to_center(squid: Node2D, wall_cell: Vector2i) -> void:
	for neighbor in wall3.get_surrounding_cells(wall_cell):
		if floor3.get_cell_source_id(neighbor) != -1:
			var floor_global_pos: Vector2 = floor3.to_global(floor3.map_to_local(neighbor))
			squid.look_at(floor_global_pos)
			squid.rotation += PI / 2
			return
func squid_spawn() -> void:
	await get_tree().create_timer(2).timeout
	spawn_squid()
	squid_timer = Timer.new()
	squid_timer.wait_time = squid_interval
	squid_timer.autostart = true
	squid_timer.timeout.connect(spawn_squid)
	add_child(squid_timer)
	


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	serp_spawn()
	current_spawn()
	squid_spawn()
	clam_spawn()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
