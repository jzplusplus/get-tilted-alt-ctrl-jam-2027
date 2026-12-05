extends RigidBody2D

func button_a_clicked() -> bool:
	clicked()
	return true

func button_b_clicked() -> bool:
	clicked()
	return true

func clicked() -> void:
	SceneManager.change_scene("res://scenes/kissing_scene.tscn")
