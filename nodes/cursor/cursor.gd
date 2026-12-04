extends RigidBody2D

@export var damping := 0.1
@export var speed := 1
 
var texture_normal: Texture2D = preload("res://resources/sprites/cursor_pointer_normal.png")
var texture_pressed: Texture2D = preload("res://resources/sprites/cursor_pointer_pressed.png")

var mouse_velocity := Vector2.ZERO

func _ready() -> void:
	$Sprite2D.texture = texture_normal

func _physics_process(delta: float) -> void:
	var sim_mouse_vel := Input.get_vector(&"move_left", &"move_right", &"move_up", &"move_down")
	if !sim_mouse_vel.is_zero_approx():
		mouse_velocity = lerp(mouse_velocity, sim_mouse_vel * 10000, 0.1)
	
	linear_velocity += delta * mouse_velocity * speed
	linear_velocity = linear_velocity * (1.0 - damping)

func _unhandled_input(event: InputEvent) -> void:
	if Input.is_action_pressed(&"button_a") || Input.is_action_pressed(&"button_b"):
		$Sprite2D.texture = texture_pressed
	else:
		$Sprite2D.texture = texture_normal
	
	if event.is_action_pressed(&"button_a"):
		for body in $Area2D.get_overlapping_bodies():
			if body.has_method("button_a_clicked"):
				body.button_a_clicked()
		for area in $Area2D.get_overlapping_areas():
			if area.has_method("button_a_clicked"):
				area.button_a_clicked()
	elif event.is_action_pressed(&"button_b"):
		for body in $Area2D.get_overlapping_bodies():
			if body.has_method("button_b_clicked"):
				body.button_b_clicked()
		for area in $Area2D.get_overlapping_areas():
			if area.has_method("button_b_clicked"):
				area.button_b_clicked()

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		mouse_velocity = event.velocity
