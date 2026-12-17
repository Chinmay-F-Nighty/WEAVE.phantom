extends Label
var is_changing_scene := false

func score_timer()-> void:
	text = "Score: " + str(GlobalVar.score)
	var timer := Timer.new()
	timer.wait_time = 1.0
	timer.autostart = true
	timer.timeout.connect(time_passed.bind(timer))
	add_child(timer)

func time_passed(timer:Timer) -> void:
	if is_changing_scene:
		return
	GlobalVar.score = GlobalVar.score + 1
	text = "Score: " + str(GlobalVar.score)
	
	if GlobalVar.score >= 50:
		is_changing_scene = true
		timer.stop()
		await get_tree().create_timer(0.3).timeout
		get_tree().change_scene_to_file("res://scene/Cutscenes/cutscene_final.tscn")
		
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	score_timer()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
