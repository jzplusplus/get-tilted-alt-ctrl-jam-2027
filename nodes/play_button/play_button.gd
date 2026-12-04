extends RigidBody2D

func button_a_clicked() -> void:
	clicked()

func button_b_clicked() -> void:
	clicked()

func clicked() -> void:
	SceneManager.change_scene("res://scenes/kissing_scene.tscn")
