extends Node2D


func _ready() -> void:
	$AnimationPlayer.play("cutscene")
	$Death.play()
	await get_tree().create_timer(8.0).timeout
	get_tree().change_scene_to_file("res://main.tscn")
