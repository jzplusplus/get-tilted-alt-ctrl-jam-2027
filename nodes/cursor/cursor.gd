extends RigidBody2D

@export var damping := 0.1
@export var speed := 10
 
@export var texture_normal: Texture2D = preload("res://resources/sprites/cursor_pointer_normal.png")
@export var texture_pressed: Texture2D = preload("res://resources/sprites/cursor_pointer_pressed.png")

var mouse_velocity := Vector2.ZERO

var pressed_sfx: AudioStream = preload("res://resources/audio/sfx/tap.wav")

func _ready() -> void:
	$Sprite2D.texture = texture_normal

func _physics_process(delta: float) -> void:
	var sim_mouse_vel := Input.get_vector(&"move_left", &"move_right", &"move_up", &"move_down")
	if !sim_mouse_vel.is_zero_approx():
		mouse_velocity = lerp(mouse_velocity, sim_mouse_vel * 10000, 0.1)
		print(sim_mouse_vel)
	
	linear_velocity += delta * mouse_velocity * speed
	linear_velocity = linear_velocity * (1.0 - damping)
	
	if Input.is_action_just_pressed(&"button_a"):
		print('pressed')
		for body in $Area2D.get_overlapping_bodies():
			if body.has_method("button_a_clicked"):
				if body.button_a_clicked():
					return
		for area in $Area2D.get_overlapping_areas():
			if area.has_method("button_a_clicked"):
				if area.button_a_clicked():
					return
	elif Input.is_action_just_pressed(&"button_b"):
		for body in $Area2D.get_overlapping_bodies():
			if body.has_method("button_b_clicked"):
				if body.button_b_clicked():
					return
		for area in $Area2D.get_overlapping_areas():
			if area.has_method("button_b_clicked"):
				if area.button_b_clicked():
					return

func _process(_delta: float) -> void:
	if Input.is_action_pressed(&"button_a") || Input.is_action_pressed(&"button_b"):
		$Sprite2D.texture = texture_pressed
	else:
		$Sprite2D.texture = texture_normal
	
	if Input.is_action_just_pressed(&"button_a") || Input.is_action_just_pressed(&"button_b"):
		SoundManager.play_sfx(pressed_sfx, global_position)
	
	mouse_velocity = Input.get_last_mouse_velocity()
