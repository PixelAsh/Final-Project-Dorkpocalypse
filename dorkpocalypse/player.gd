extends CharacterBody2D

@onready 
var shieldOff: bool = true
var SPEED = 3
var health = 100
var bodies_in_range = []

func _physics_process(_delta: float) -> void:
	if Input.is_action_pressed("up"):
		position.y -= SPEED
	if Input.is_action_pressed("down"):
		position.y += SPEED
	if Input.is_action_pressed("left"):
		position.x -= SPEED
	if Input.is_action_pressed("right"):
		position.x += SPEED
	else:
		velocity.x = 0
		velocity.y = 0
	move_and_slide()

func _process(_delta: float):
	look_at(get_global_mouse_position())
	if Input.is_action_pressed("shield"):
		$"Shield Collision".disabled = false
		shieldOff = false
		$AnimatedSprite2D.play("block")
	elif Input.is_action_just_pressed("melee"):
		attack()
		$meleeswing.play()	
		$AnimatedSprite2D.play("melee")
	else:
		$"Shield Collision".disabled = true
		shieldOff = true
		if $AnimatedSprite2D.is_playing() == false:
			$AnimatedSprite2D.play("default")

func take_damage(amount):
	health -= amount

func _on_melee_range_body_entered(body):
	if body.is_in_group("zombie"):
		bodies_in_range.append(body)

func _on_melee_range_body_exited(body):
	if body in bodies_in_range:
		bodies_in_range.erase(body)

func attack():
	for b in bodies_in_range:
		b.take_damage(5)
