extends Cursor3D

class_name PlateCursor

@export var steak_scene: PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:

	pass # Replace with function body.

func _physics_process(delta: float) -> void:
	super._physics_process(delta)

	if Input.is_action_just_pressed(&"button_a"):
		print("time for steak")
		var steak := steak_scene.instantiate()

		var root = get_tree().root
		root.add_child(steak)
		steak.global_position = global_position
		steak.global_position.y += 0.4
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	super._process(_delta)

#
#func _unhandled_input(event):
	#print(event)
