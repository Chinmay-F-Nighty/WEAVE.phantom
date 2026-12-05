extends Node2D
const TILESIZE = 16
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func placeholder() -> void:
	var player = get_tree().get_first_node_in_group("Player")
	if not player:
		return
		
	look_at(player.global_position)
	var direction = global_position.direction_to(player.global_position)
	global_position += direction * TILESIZE
