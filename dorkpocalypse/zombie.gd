extends CharacterBody2D

var health = 50
var speed := 50.0
@onready var nav: NavigationAgent2D = $NavigationAgent2D
@onready var player = get_tree().get_nodes_in_group("player")[0]

func _ready() -> void:
	await get_tree().physics_frame
	nav.target_position = player.position

func _physics_process(_delta: float):
	_move_towards_target()

func _move_towards_target() -> void:
	if is_instance_valid(player):
		nav.target_position = player.position # Update target every frame
		look_at(player.position)
		if nav.is_navigation_finished():
			return
	
	var current_agent_position: Vector2 = global_position
	var next_path_position: Vector2 = nav.get_next_path_position()
	
	var new_velocity = current_agent_position.direction_to(next_path_position) * speed
	

	if nav.avoidance_enabled:
		nav.set_velocity(new_velocity)
	else:
		velocity = new_velocity
		move_and_slide()

# This function is called by the NavigationAgent2D when a safe velocity is computed
func _velocity_computed(safe_velocity: Vector2) -> void:
	velocity = safe_velocity
	move_and_slide()

func take_damage(amount):
	$meleehit.play()
	health -= amount
	if health <= 0:
		queue_free()

func _on_bite_area_body_entered(body):
	if body.is_in_group("player"):
		if body.shieldOff:
			body.take_damage(5)
