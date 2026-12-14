extends Area2D
@onready var current_anim: AnimatedSprite2D = $Current
@export var pull_strength: float = 85.0
var target_player: Node2D = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	current_anim.play("Currentpull")
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if target_player == null:
		return
	var pull_direction = global_position - target_player.position
	var distance = pull_direction.length()
	if distance > 1.0:
		pull_direction = pull_direction.normalized()
		if target_player is AnimatedSprite2D:
			target_player.velocity += pull_direction * pull_strength * delta
		else:
			target_player.global_position += pull_direction * pull_strength * delta
				
	pass


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		target_player = body

func _on_body_exited(body: Node2D) -> void:
	if body == target_player:
		target_player = null
