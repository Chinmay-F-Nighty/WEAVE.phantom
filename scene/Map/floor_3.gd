extends Node2D
@onready var floor3: TileMapLayer = $floor3
@onready var wall3: TileMapLayer = $Wall3

@export var serp_interval: float = 1
@export var serp_lifetime: float = 4.0 
var serp_path := "res://scene/Serpent/serpent.tscn"
var serp_scene: PackedScene = load(serp_path)
var serp_timer: Timer
@export var margin_top: float = 32.0
@export var margin_bottom: float = 32.0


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
	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	serp_spawn()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
