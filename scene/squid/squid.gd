extends Area2D
@export var speed: float = 50.0
var ink_path := "res://scene/squid/ink.tscn"
var ink_scene: PackedScene = load(ink_path)
#@onready var ink_timer: Timer = $InkTimer
@onready var squid_anim: AnimatedSprite2D = $AnimatedSprite2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	squid_anim.play("move")
	start_ink()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position += -transform.y * speed * delta
	
func start_ink() -> void:
	await get_tree().create_timer(0).timeout
	while is_inside_tree():
		ink_spawn()
		await get_tree().create_timer(0.3).timeout

	
	
func ink_spawn() -> void:
	print("INK func called! ink scene: ", ink_scene)
	var ink = ink_scene.instantiate()
	get_parent().add_child(ink)
	ink.global_position = $Inkspawn.global_position
	print("Ink spawwned AT: ", ink.global_position)
	get_tree().create_timer(10).timeout.connect(ink.queue_free)
	
	
	
