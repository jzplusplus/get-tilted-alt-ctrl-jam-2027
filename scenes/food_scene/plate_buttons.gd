extends Cursor3D

class_name PlateCursor

@export var steak_scene: PackedScene



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	super._process(_delta)
	if Input.is_action_just_pressed(&"button_a"):
		print("time for steak")
		var steak := steak_scene.instantiate()
		add_child(steak)
	
