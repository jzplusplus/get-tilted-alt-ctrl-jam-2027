extends Cursor3D

class_name PlateCursor

@export var steak_scene: PackedScene
@export var pea_scene: PackedScene
@export var potat_scene: PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:

	pass # Replace with function body.

func _physics_process(delta: float) -> void:
	super._physics_process(delta)
	var root = get_tree().root

	if Input.is_action_just_pressed(&"button_a"):
		var food := Food.new(20)
		var steak := steak_scene.instantiate()
		steak.add_child(food)
		root.add_child(steak)
		steak.global_position = global_position
		steak.global_position.y += 0.2
		steak.rotation.y = randf() * 3.14 * 2
		
		
		for i in range(4):
			

			var potat := potat_scene.instantiate()
			food = Food.new(5)
			potat.add_child(food)

			root.add_child(potat)
			potat.global_position = global_position
			potat.global_position.y += 0.2
			potat.global_position.x += randf() - 0.5
			potat.global_position.z += randf() - 0.5
			potat.rotation.y = randf() * 3.14 * 2

		#
		for i in range(30):
			var pea := pea_scene.instantiate()
			food = Food.new(1)
			pea.add_child(food)
			root.add_child(pea)
			pea.global_position = global_position
			pea.global_position.y += 0.2
			pea.global_position.x += randf() - 0.5
			pea.global_position.z += randf() - 0.5

			
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	super._process(_delta)

#
#func _unhandled_input(event):
	#print(event)
