extends Area2D
@onready var void_anim: AnimatedSprite2D = $Void
@export var pull_stregnth: float = 300.0
var target_player: Node2D = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	void_anim.play("pull")
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if target_player == null:
		return
	var pull_direction = global_position - target_player.position
	var distance = pull_direction.length()
	if distance > 1.0:
		pull_direction = pull_direction.normalized()
		if target_player is AnimatedSprite2D:
			target_player.velocity += pull_direction * pull_stregnth * delta	
		else:
			target_player.global_position += pull_direction * pull_stregnth * delta
	pass


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		target_player = body
		

func _on_body_exited(body: Node2D) -> void:
	if body == target_player:
		target_player = null
