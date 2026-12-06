extends CharacterBody2D
const TILESIZE = 16
var is_dead: bool = false
var hp: int = 100
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	directionofplayer(delta)

func directionofplayer(delta: float) -> void:
	var player = get_tree().get_first_node_in_group("Player")
	if not player:
		print("ERROR NO PLAUYER") 
		return
	
	print("player found ", player.global_position,)
	look_at(player.global_position)
	var direction = global_position.direction_to(player.global_position)
	global_position += direction * TILESIZE * delta


func enemy_take_damage(amount: int) -> void:
	if is_dead:
		return
	hp = hp - amount
	if hp <= 0:
		is_dead = true
		await get_tree().create_timer(0.1).timeout
		queue_free()
