extends TileMap

@export var spawn_interval: float = 2.0 
@export var cannon_lifetime: float = 3.0 
@export var cannon_scene: PackedScene = preload("res://scene/cannon.tscn")
@onready var tilemap: TileMap = self
	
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
	get_tree(). create_timer(cannon_lifetime).timeout.connect(cannon.queue_free)
		

# spawn Cannon
func _ready() -> void:
	spawn_cannon()
	var timer = Timer.new()
	timer.wait_time = spawn_interval
	timer.autostart = true
	timer.timeout.connect(spawn_cannon)
	add_child(timer)
	
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
