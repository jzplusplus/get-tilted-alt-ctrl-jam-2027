extends Control

@onready var color_rect: ColorRect = $CanvasLayer/ColorRect
@onready var label: Label = $CanvasLayer/ColorRect/Label

var scene_root: Node = null

# dumb hack from example code
func _input(event: InputEvent) -> void:
	# Needed to ensure mouse is captured on web build.
	if event is InputEventMouseButton:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _ready() -> void:
	color_rect.modulate = Color.WHITE
	label.text = ''
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	fade_out()

func _process(_delta: float) -> void:
	if not OS.has_feature("web") and Input.is_action_pressed(&"ui_cancel"):
		get_tree().quit()

func change_scene(path: String, message: String = '') -> void:
	var job_counter := JobCounter.new()
	get_tree().paused = true
	label.text = message
	job_counter.add_job(func(): await fade_in())
	#job_counter.add_job(func(): await SoundManager.crossfade_music(null))
	await job_counter.start_jobs()
	await get_tree().create_timer(2.0).timeout
	var err := get_tree().change_scene_to_file(path)
	if err != OK:
		print("failed to change scene :( - ", err)
	await fade_out()
	get_tree().paused = false
	label.text = ''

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
