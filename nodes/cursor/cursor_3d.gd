extends AnimatableBody3D

class_name Cursor3D

@onready var mouse_thing = $MouseAngleThing

@export var damping := 0.1
@export var speed := 0.01

var linear_velocity := Vector3.ZERO

var mouse_velocity := Vector2.ZERO

#var linear_velocity := Vector2.ZERO
# Called when the node enters the scene tree for the first time.


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#pass
	

func _physics_process(delta: float) -> void:
	var sim_mouse_vel := Input.get_vector(&"move_left", &"move_right", &"move_up", &"move_down")
	if !sim_mouse_vel.is_zero_approx():
		mouse_velocity = lerp(mouse_velocity, sim_mouse_vel * 10000, 0.1)
	var mouse_velocity_3d := Vector3.ZERO
	mouse_velocity_3d.x = mouse_velocity.x
	mouse_velocity_3d.z = mouse_velocity.y
	linear_velocity += delta * mouse_velocity_3d * speed
	linear_velocity = linear_velocity * (1.0 - damping)
	
	
	var t = transform.translated(linear_velocity * delta)
	# lol hardcode the bounds
	t.origin.z = clamp(t.origin.z, -1.5, 1)
	t.origin.x = clamp(t.origin.x, -3, 3)
	t.basis = Basis.from_euler(Vector3(deg_to_rad(-mouse_thing.pitch), 0, -deg_to_rad(mouse_thing.roll)))
	transform = t
	
#	position += linear_velocity * delta
	#print(rotation_degrees)
	#rotation = Vector3(deg_to_rad(-mouse_thing.pitch), 0, -deg_to_rad(mouse_thing.roll))
	

func _process(_delta: float) -> void:
	#if Input.is_action_pressed(&"button_a") || Input.is_action_pressed(&"button_b"):
		#$Sprite2D.texture = texture_pressed
	#else:
		#$Sprite2D.texture = texture_normal
	#
	#if Input.is_action_just_pressed(&"button_a") || Input.is_action_just_pressed(&"button_b"):
		#SoundManager.play_sfx(pressed_sfx, global_position)
	#
	mouse_velocity = Input.get_last_mouse_velocity()
