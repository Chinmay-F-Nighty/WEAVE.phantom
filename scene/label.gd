extends Label
var score: int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	text ="Score: " + str(score)
	score = score + 1
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
