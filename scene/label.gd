extends Label
var score: int = 0


# Called when the node enters the scene tree for the first time.
 
func score_time() -> void:
		text ="Score: " + str(score)
		var timer := Timer.new()
		timer.wait_time = 1.0
		timer.autostart = true
		timer.timeout.connect(time_passed)
		add_child(timer)
		
func time_passed() -> void:
	score = score + 1 	
	text = "Score: " + str(score)
func _ready() -> void:
	score_time()
	
