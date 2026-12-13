extends Node2D
@export var speed: float = 300.0
var direction: Vector2 = Vector2.RIGHT
@onready var serp_anim: AnimatedSprite2D = $SerpentBdy/Body1/Serpent_anim

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	serp_anim.play("Eating")
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position += direction * speed * delta
	
