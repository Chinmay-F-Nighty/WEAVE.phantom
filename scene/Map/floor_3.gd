extends Node2D
@onready var floor3: TileMapLayer = $floor3
@onready var wall3: TileMapLayer = $Wall3

@export var serp_interval: float = 2.5 
@export var serp_lifetime: float = 4.0 
var serp_path := "res://scene/Serpent/serpent.tscn"
var serp_scene: PackedScene = load(serp_path)
var serp_timer: Timer
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
