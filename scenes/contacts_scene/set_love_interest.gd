extends Area2D


@export var love_interest: CharacterManager_.Character


# Called when the node enters the scene tree for the first time.
#func _ready() -> void:
#	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
#	pass

func button_a_clicked() -> void:
	CharacterManager.love_interest = love_interest
	SceneManager.change_scene("res://scenes/at_the_door_scene/at_the_door_scene.tscn", "You text " + CharacterManager.get_info()['first_name'] + " and tell them you're on your way over.")
