extends RigidBody2D

@export var next_scene: PackedScene 

func button_a_clicked() -> bool:
	clicked()
	return true

func button_b_clicked() -> bool:
	clicked()
	return true

func clicked() -> void:
	SceneManager.change_scene(next_scene.resource_path, 'Ready for your first date? Remember: just act normal.')
