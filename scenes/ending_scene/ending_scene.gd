extends Control

@onready var slider: VSlider = $VSlider
@onready var great: Label = $great
@onready var ok: Label = $ok
@onready var bad: Label = $bad
@onready var blocked: Label = $blocked

var FADED := Color(1,1,1,0.25)
var ACTIVE := Color(1,1,1,1)

func _ready() -> void:
	var t := create_tween()
	t.bind_node(slider)
	t.set_trans(Tween.TRANS_CUBIC)
	t.tween_property(slider, "value", -AwkwardManager.awkward_score, 2.5)
	t.play()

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
