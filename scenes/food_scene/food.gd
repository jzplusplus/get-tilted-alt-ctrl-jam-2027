extends Node

class_name Food

@export var food_amount: int

func _init(amount: int) -> void:
	food_amount = amount

func get_sfx_volume() -> float:
	return 0.25 + food_amount / 40.0
