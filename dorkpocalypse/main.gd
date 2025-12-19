extends Node2D
var counter = 5
var packedZomb: PackedScene = preload("res://zombie.tscn")

func spawn_zombies(amount, spawn_position: Vector2):
	for i in range(amount):
		var zomb_instance = packedZomb.instantiate()
		zomb_instance.global_position = spawn_position + Vector2(randf_range(-500, 500), 0)
		add_child(zomb_instance)

func game_over():
	print("Game Over")
	$Player.queue_free()
	$CanvasLayer/HBoxContainer2/NewWave.text = "Game Over"
	$CanvasLayer/HBoxContainer/HPLabel.text = ""
	$CanvasLayer/HBoxContainer/HPText.text = ""

func _process(_delta: float):
	if is_instance_valid($Player):
		$CanvasLayer/HBoxContainer/HPLabel.text = str($Player.health)
		if $Player.health <= 0:
			game_over()
	
func _ready():
	pass



func _on_timer_timeout() -> void:
	if $CanvasLayer/HBoxContainer2/NewWave.text != "Game Over":
		$CanvasLayer/HBoxContainer2/NewWave.text = ""
	if get_tree().get_nodes_in_group("zombie").size() == 0:
		var marker_spawn = $Marker2D.global_position
		counter += 1
		spawn_zombies(counter, marker_spawn)
		var zomb = get_tree().get_nodes_in_group("zombie")[0]
		zomb.health += 5
		zomb.speed += 5
		print(zomb.health)
		print(zomb.speed)
		$CanvasLayer/HBoxContainer2/NewWave.text = "NEW WAVE"
