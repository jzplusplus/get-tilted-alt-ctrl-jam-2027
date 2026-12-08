extends Node2D

func _process(delta: float) -> void:
	if Input.is_action_pressed(&"button_a") || Input.is_action_pressed(&"button_b"):
		SceneManager.change_scene("res://scenes/main_menu_scene.tscn")
