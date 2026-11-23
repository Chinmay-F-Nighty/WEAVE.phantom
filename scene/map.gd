extends TileMap

@export var cannon_scene: PackedScene = preload("res://scene/cannon.tscn")
@onready var tilemap: TileMap = self

const floor_layer = 0
const wall_layer = 1
const Dirs = [Vector2i.UP, Vector2i.DOWN, Vector2i.LEFT, Vector2i.RIGHT]

var has_spawned := false

func _ready() -> void:
	
	spawn_cannon()
	
func spawn_cannon() -> void:
	if has_spawned: 
		return
	has_spawned = true
	print("spawn_cannon called")
	var tileoptions: Array = []
	
	for cell in tilemap.get_used_cells(wall_layer):
		for dir in Dirs:
			if tilemap.get_cell_source_id(floor_layer, cell + dir) != -1:
				tileoptions.append({"cell": cell, "dir": dir})
				break
				
	if tileoptions.is_empty():
		return
			
	var pick = tileoptions[0]
	var cannon = cannon_scene.instantiate()
	
	cannon.position = tilemap.map_to_local(pick.cell)
	cannon.rotation = Vector2(pick.dir).angle()
	
	add_child(cannon)

	
