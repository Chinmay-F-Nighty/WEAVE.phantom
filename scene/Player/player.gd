extends CharacterBody2D

#VARIABLES
var speed : int
var screen_size : Vector2
var character_direction : Vector2
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
var is_dead: bool = false
var speed_multiplier: float = 1.0
var at_center:bool = false
var hp: int = 100
@onready var screen_notifier = $VisibleOnScreenNotifier2D
var is_eaten = false
var death_timer: float = 1.8

#take_dmg and slow_down will respectivly kill the player and slow it down.
func take_damage(amount: int) -> void:
	if is_dead:
		return
	hp = hp - amount
	if hp <= 0:
		is_dead = true
		velocity =  Vector2.ZERO
		if is_eaten == true:
			death_timer = 0
		animated_sprite_2d.play("Death Anim")
		var mat := animated_sprite_2d.material as ShaderMaterial
		if mat:
			mat.set_shader_parameter("dissolve_amount", 0.0)
			var tween := create_tween()
			tween.tween_property(mat,"shader_parameter/dissolve_amount", 1.0,2.3)
				
		await get_tree().create_timer(death_timer).timeout
		mat.set_shader_parameter("dissolve_amount", 0.0)
		if is_inside_tree():
			get_tree().change_scene_to_file("res://scene/Menu/Deathscreen/death_screen.tscn")

func slow_down(slowed: bool) -> void:
	if slowed == false:
		return
	if slowed == true:
		speed_multiplier *= 0.3
		await get_tree().create_timer(3).timeout
		speed_multiplier = 1
func dissapear(is_visible: bool):
	if not is_visible:
		is_eaten = true
		animated_sprite_2d.hide()
		hide()

func _process(_delta: float) -> void:
	if not at_center and GlobalVar.score > 50:
		at_center = true
		await get_tree().create_timer(1).timeout
		
		var screen_center = get_viewport_rect().size / 2
		global_position = screen_center
#Spawns player in center of screen
func _ready():
	screen_size = get_viewport_rect().size
	position = screen_size / 2
	speed = 10150
#Code for PLayer Input and Player movement.
func _physics_process(delta: float) -> void:
	if is_dead:
		return
	
	if Input.is_action_pressed("left") or Input.is_action_pressed("right") or Input.is_action_pressed("up") or Input.is_action_pressed("down"):
		character_direction.x = Input.get_axis("left" , "right")
		character_direction.y = Input.get_axis("up" , "down")
		character_direction = character_direction.normalized()
		
		if character_direction.x < 0 && character_direction.y < 0:
			animated_sprite_2d.animation = "player_upleft"
		elif character_direction.x > 0 && character_direction.y < 0:
			animated_sprite_2d.animation = "player_upright"
		elif character_direction.x < 0 && character_direction.y > 0:
			animated_sprite_2d.animation = "player_downleft"
		elif character_direction.x > 0 && character_direction.y > 0:
			animated_sprite_2d.animation = "player_downright"
		elif character_direction.x < 0 && character_direction.y == 0:
			animated_sprite_2d.animation = "player_left"
		elif character_direction.x > 0 && character_direction.y == 0:
			animated_sprite_2d.animation = "player_right"
		elif character_direction.y < 0:
			animated_sprite_2d.animation = "player_up"
		elif character_direction.y > 0:
			animated_sprite_2d.animation = "player_down"
	
			
		velocity = character_direction * speed * speed_multiplier * delta
		
	else: 
		velocity = Vector2(0,0)
	#player_movement
	move_and_slide()
	#player_anim
	if velocity.length() != 0:
		$AnimatedSprite2D.play()
	else:
		$AnimatedSprite2D.stop()
		$AnimatedSprite2D.frame = 0
	
	


func _on_visible_on_screen_notifier_2d_screen_entered() -> void:
	hp = 100


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	await get_tree().create_timer(2).timeout
	take_damage(100)
