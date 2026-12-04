extends Area2D

func _on_timer_timeout() -> void:
	gravity_direction = Vector2.from_angle(randf_range(0, TAU))
	gravity = randf_range(98, 980)
	
