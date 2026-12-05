extends Control

@onready var color_rect: ColorRect = $ColorRect

func _ready() -> void:
	color_rect.modulate = Color.WHITE
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	fade_out()

func change_scene(path: String) -> void:
	get_tree().paused = true
	await fade_in()
	get_tree().change_scene_to_file(path) 
	await fade_out()
	get_tree().paused = false
	

func fade_in() -> Signal:
	var t := create_tween()
	t.bind_node(color_rect)
	t.tween_property(color_rect, ^"modulate", Color.WHITE, 1.0)
	t.play()
	return t.finished

func fade_out() -> Signal:
	var t := create_tween()
	t.bind_node(color_rect)
	t.tween_property(color_rect, ^"modulate", Color.TRANSPARENT, 1.0)
	t.play()
	return t.finished
