extends Control

@onready var color_rect: ColorRect = $ColorRect

var scene_root: Node = null

func _ready() -> void:
	color_rect.modulate = Color.WHITE
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	fade_out()

func _process(_delta: float) -> void:
	if Input.is_action_pressed(&"ui_cancel"):
		get_tree().quit()

func change_scene(path: String) -> void:
	var job_counter := JobCounter.new()
	get_tree().paused = true
	job_counter.add_job(func(): await fade_in())
	#job_counter.add_job(func(): await SoundManager.crossfade_music(null))
	await job_counter.start_jobs()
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
