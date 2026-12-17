extends Control


#play cutscene anim and then changes scene.
func _ready() -> void:
	$AnimationPlayer.play("Cutscene to floor 2")
	await get_tree().create_timer(7).timeout
	get_tree().change_scene_to_file("res://scene/Menu/main_menu.tscn")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
