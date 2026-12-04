extends Node2D
@onready var floor2: TileMapLayer = $Floors2
@onready var wall2: TileMapLayer = $Walls2

@export var lava_interval: float = 2.5 
@export var lava_lifetime: float = 4.0 
var lava_path := "res://scene/LAVAFL2/llllava.tscn"
var lava_scene: PackedScene
var lava_timer: Timer

var floor1: bool = true


func lava_spawn():
	if not floor2:
		return
	var valid_cells: Array[Vector2i] = floor2.get_used_cells()	
	if valid_cells.is_empty():
		return
		
	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
