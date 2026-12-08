extends Label

var is_changing_scene := false

# Called when the node enters the scene tree for the first time.
 
func score_time() -> void:
		text ="Score: " + str(GlobalVar.score)
		var timer := Timer.new()
		timer.wait_time = 1.0
		timer.autostart = true
		timer.timeout.connect(time_passed.bind(timer))
		timer.timeout.connect(time_passed)
		add_child(timer)
		
func time_passed(timer: Timer) -> void:
	if is_changing_scene:	
		return
	GlobalVar.score = GlobalVar.score + 1 	
	text = "Score: " + str(GlobalVar.score)
	
	if GlobalVar.score >= 10:
		is_changing_scene = true
		timer.stop()

		await get_tree().create_timer(5).timeout
		get_tree().change_scene_to_file("res://scene/Cutscenes/cutscene_fl_2.tscn")
	
func _ready() -> void:
	score_time()
	
