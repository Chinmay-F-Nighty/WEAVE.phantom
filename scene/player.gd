extends CharacterBody2D

var speed : int
var screen_size : Vector2


func _ready():
	screen_size = get_viewport_rect().size
	position = screen_size / 2
	speed = 150

func get_input():
	#input
	var input_dir = Input.get_vector("left", "right","down","up")
	velocity = input_dir * speed

func _physics_process(_delta): 
	#player_movement
	get_input()
	move_and_slide()

	#player_anim
	if velocity.length() != 0:
		$AnimatedSprite2D.play()
	else:
		$AnimatedSprite2D.stop()
		$AnimatedSprite2D.frame = 0
	
