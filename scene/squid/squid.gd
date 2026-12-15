extends Area2D
@export var speed: float = 150.0
#@onready var ink_timer: Timer = $InkTimer
@onready var squid_anim: AnimatedSprite2D = $AnimatedSprite2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	squid_anim.play("move")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
