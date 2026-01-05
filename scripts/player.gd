extends CharacterBody2D


const speed = 100
var current_dir = "none"

@export var max_speed := 120.0
# @export var accel := 1400.0
# @export var decel := 1800.0
@export var accel := 900.0
@export var decel := 1200.0


func _ready():
	$AnimatedSprite2D.play("front_idle")
	

func _physics_process(delta: float):
	movement(delta)
	# player_movement()


func play_anim(is_anim):
	var dir = current_dir
	var anim = $AnimatedSprite2D
	# var is_anim: bool = true

	if dir == "right":
		anim.flip_h = false
		if is_anim == 1:
			anim.play("side_walk")
		elif is_anim == 0:
			anim.play("side_idle")
			
	if dir == "left":
		anim.flip_h = true
		if is_anim == 1:
			anim.play("side_walk")
		elif is_anim == 0:
			anim.play("side_idle")
			
	if dir == "down":
		anim.flip_v = false
		if is_anim == 1:
			anim.play("front_walk")
		elif is_anim == 0:
			anim.play("front_idle")

	if dir == "up":
		anim.flip_v = false
		if is_anim == 1:
			anim.play("back_walk")
		elif is_anim == 0:
			anim.play("back_idle")
	

func movement(delta):
	var input := Vector2(
		Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left"),
		Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")
	)

	# Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
	# 1.0 - 1.0
	# 0.0 / not moving stuck
	# Vector2(1, 0)	 right
	# Vector2(-1, 0) left
	# Vector2(0, -1) up
	# Vector2(0, 1)	 down


	if input.length() > 1.0:
		# a² + b² = c²
		# 3² + 4² = c²
		# 9 + 16 = 25
		# c = √25 = 5
		# √(1.0² + 0.1²)
		# = √(1 + 0.01)
		# = √1.01
		# ≈ 1.00499
		# Vector2(0.0, 0.0).length  = 0 
		# Vector2(0.0, -1.0).length = -1 //
		# Vector2(0.0, 1.0).length  = 1
		# Vector2(0.0, 0.1).length  = 0.1
		# 0.1
		# Vector2(0.1, 0.0).length  = 0.1
		# Vector2(0.1, 1.0).length  = 1.00499
		# Vector2(0.1, -1.0).length = 1.00499
		# Vector2(0.1, 0.1).length  = 0.1414
		# 1.0
 		# Vector2(1.0, 1.0).length	= 1.4142
		# Vector2(1.0, -1.0).length	= 1.4142
		# Vector2(1.0, 0.0).length	= 1
		# Vector2(1.0, 0.1).length	= 1.00499
		# -1.0
		# Vector2(-1.0, 0.0).length = 1
		# Vector2(-1.0, 0.1).length = 1.00499
		# Vector2(-1.0, -1.0).length= 1.4142
		# Vector2(-1.0, 1.0).length = 1.4142
		input = input.normalized()
	
	
	var target_velocity := input * max_speed

	print(accel * delta)

	if input != Vector2.ZERO:
		if Input.get_action_strength("ui_right"):
			current_dir = "right"
			play_anim(1)
		if Input.get_action_strength("ui_left"):
			current_dir = "left"
			play_anim(1)
		if Input.get_action_strength("ui_up"):
			current_dir = "up"
			play_anim(1)
		if Input.get_action_strength("ui_down"):
			current_dir = "down"
			play_anim(1)
		velocity = velocity.move_toward(target_velocity, accel * delta)
	else:
		play_anim(0)
		velocity = velocity.move_toward(Vector2.ZERO, decel * delta)

	move_and_slide()
	

func player_movement():
	if Input.is_action_pressed("ui_right"):
		current_dir = "right"
		play_anim(1)
		velocity.x = speed
		velocity.y = 0
		print(velocity)
	elif Input.is_action_pressed("ui_left"):
		current_dir = "left"
		play_anim(1)
		velocity.x = - speed
		velocity.y = 0
	elif Input.is_action_pressed("ui_down"):
		current_dir = "down"
		play_anim(1)
		velocity.y = speed
		velocity.x = 0
	elif Input.is_action_pressed("ui_up"):
		current_dir = "up"
		play_anim(1)
		velocity.y = - speed
		velocity.x = 0
	else:
		play_anim(0)
		velocity.x = 0
		velocity.y = 0
	
	move_and_slide()
