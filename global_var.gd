extends Node
var score: int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_tree().scene_changed.connect(if_changed)

func if_changed() -> void:
	score = 0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
