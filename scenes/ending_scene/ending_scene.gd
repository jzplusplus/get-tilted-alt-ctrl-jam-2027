extends Control

@onready var slider: VSlider = $VSlider
@onready var great: Label = $great
@onready var ok: Label = $ok
@onready var bad: Label = $bad
@onready var blocked: Label = $blocked

@export var next_scene: PackedScene

var FADED := Color(1,1,1,0.25)
var ACTIVE := Color(1,1,1,1)

var next_screen_locked := true

func _ready() -> void:
	var t := create_tween()
	t.bind_node(slider)
	t.set_trans(Tween.TRANS_CUBIC) 
	t.tween_property(slider, "value", -AwkwardManager.awkward_score, 2.5)
	t.play()
	await get_tree().create_timer(2.0).timeout
	print('next screen unlocked')
	next_screen_locked = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if slider.value < -500:
		great.modulate = FADED
		ok.modulate = FADED
		bad.modulate = FADED
		blocked.modulate = ACTIVE
	elif slider.value < 0:
		great.modulate = FADED
		ok.modulate = FADED
		bad.modulate = ACTIVE
		blocked.modulate = FADED
	elif slider.value < 500:
		great.modulate = FADED
		ok.modulate = ACTIVE
		bad.modulate = FADED
		blocked.modulate = FADED
	else:
		great.modulate = ACTIVE
		ok.modulate = FADED
		bad.modulate = FADED
		blocked.modulate = FADED

func _input(event: InputEvent) -> void:
	if next_screen_locked:
		return
	if event.is_action_pressed(&"button_a") || event.is_action_pressed(&"button_b"):
		print('change scene')
		print(next_scene.resource_path)
		SceneManager.change_scene(next_scene.resource_path)
