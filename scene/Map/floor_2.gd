extends Node2D
@onready var floor2: TileMapLayer = $Floors2
@onready var wall2: TileMapLayer = $Walls2
#VARIABLES FOR ALL OBSTACLES.
@export var lava_interval: float = 2.5 
@export var lava_lifetime: float = 4.0 
var lava_path := "res://scene/LAVAFL2/llllava.tscn"
var lava_scene: PackedScene = load(lava_path)
var lava_timer: Timer

@export var dude_interval: float = 3
@export var dude_lifetime: float = 20
var running_dude_path := "res://scene/RunninDude/runnin_dude.tscn"
var running_dude: PackedScene = load(running_dude_path)
var dude_timer: Timer

@export var obelisk_interval: float = 20
@export var obelisk_lifetime: float = 10
var obelisk_path:= "res://scene/OBELISKfl2/obelisk.tscn"
var obelisk_scene: PackedScene = load(obelisk_path)
var obelisk_timer : Timer

@export var void_interval: float = 5
@export var void_lifetime: float = 10
var void_path := "res://scene/VOID/void.tscn"
var void_scene: PackedScene = load(void_path)
var void_timer : Timer


var floor1: bool = false
var Floor2: bool = true

#Score system, same as floor 1
func score_sys() -> void:
	if Floor2 and GlobalVar.score >= 50:
		Floor2 = false
		await get_tree().create_timer(4).timeout
		void_lifetime = 0
		lava_lifetime = 0
		obelisk_lifetime = 0


#Spawns void on random floor title.
func void_spawn():
	if void_timer == null:
		await get_tree().create_timer(1).timeout
		void_timer = Timer.new()
		void_timer.wait_time = void_interval
		void_timer.autostart = true
		void_timer.timeout.connect(void_spawn)
		add_child(void_timer)
	
	if not floor2:
		return
	#Locate Spawn Cells
	var valid_cells: Array[Vector2i] = floor2.get_used_cells()
	if valid_cells.is_empty():
		return
	var choosen_cell: Vector2i = valid_cells.pick_random()
	var voidhole = void_scene.instantiate()
	add_child(voidhole)
	voidhole.global_position = floor2.to_global(wall2.map_to_local(choosen_cell))
	get_tree().create_timer(void_lifetime).timeout.connect(voidhole.queue_free)	
	
#Spawn Obelisk at center of game.
func obelisk_spawn():

	if obelisk_timer == null:
		await get_tree().create_timer(10).timeout
		obelisk_timer = Timer.new()
		obelisk_timer.wait_time = obelisk_interval
		obelisk_timer.autostart = true
		obelisk_timer.timeout.connect(obelisk_spawn)
		add_child(obelisk_timer)
		
	if not floor2:
		return
	var obelisk = obelisk_scene.instantiate()
	var screen_center = get_viewport().get_visible_rect().size / 2.0
	obelisk.position = screen_center
	add_child(obelisk)
	get_tree().create_timer(obelisk_lifetime).timeout.connect(obelisk.queue_free)

#Spawn Lava on random floor tile at set intervals.
func lava_spawn():
	if not floor2:
		return
	var valid_cells: Array[Vector2i] = floor2.get_used_cells()	
	if valid_cells.is_empty():
		return
		
		
	#Locate Spawn Cells
	var center_cell: Vector2i = valid_cells.pick_random()
		
	#3x3 Grid Loop
	for x_offset in range(-1,2):
		for y_offset in range(-1,2):
			var offsetted_cell: Vector2i = center_cell + Vector2i(x_offset,y_offset)
			
			if offsetted_cell in valid_cells:
				var lava = lava_scene.instantiate()
				add_child(lava)	
				lava.global_position = floor2.to_global(floor2.map_to_local(offsetted_cell))
				get_tree().create_timer(lava_lifetime).timeout.connect(lava.queue_free)
func spawn_lava():
	await get_tree().create_timer(2).timeout
	lava_spawn()
	lava_timer = Timer.new()
	lava_timer.wait_time = lava_interval
	lava_timer.autostart = true
	lava_timer.timeout.connect(lava_spawn)
	add_child(lava_timer)
#spawn runnin_dude on random floor tile at set intervals
func dude_spawn():
	if not floor2:
		return
		
	#Locate Spawn Cells
	var valid_cells: Array[Vector2i] = wall2.get_used_cells()	
	if valid_cells.is_empty():
		return
	var dudes_spawn: Vector2i = valid_cells.pick_random()
	var Rdude = running_dude.instantiate()
	add_child(Rdude)
	Rdude.global_position = floor2.to_global(wall2.map_to_local(dudes_spawn))
	get_tree().create_timer(dude_lifetime).timeout.connect(Rdude.queue_free)	
func spawn_dude():
	await get_tree().create_timer(2).timeout
	dude_spawn()
	dude_timer = Timer.new()
	dude_timer.wait_time = dude_interval
	dude_timer.autostart = true
	dude_timer.timeout.connect(dude_spawn)
	add_child(dude_timer)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawn_lava()
	spawn_dude()
	obelisk_spawn()
	void_spawn()
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
