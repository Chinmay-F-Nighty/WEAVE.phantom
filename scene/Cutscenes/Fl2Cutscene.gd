extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AnimationPlayer.play("Cutscene to floor 2")
	await get_tree().create_timer(4).timeout
	get_tree().change_scene_to_file("res://scene/Map/floor_2.tscn")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
