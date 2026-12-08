extends Node

class_name MouseAngleThing


@export var rolling_average_window_size: int = 20
# This might be different on windows
#@export var ninety_degrees_is_X_mouse_units = 1600
# tested on mac
@export var ninety_degrees_is_X_mouse_units = 6400 

var mouse_velocity_x_values: Array[float] = []
var mouse_velocity_y_values: Array[float] = []

var roll = 0
var pitch = 0

var mouse_max_velocity_x = 0
var mouse_max_velocity_y = 0

func _input(event: InputEvent) -> void:
	# Needed to ensure mouse is captured on web build.
	#if event is InputEventMouseButton:
		#Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	pass

func _enter_tree() -> void:
	#Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	print("enter tree")
	Input.use_accumulated_input = false

func _exit_tree() -> void:
	print("exit tree")
	Input.use_accumulated_input = true
	



func _process(delta: float) -> void:
	var mouse_velocity = Input.get_last_mouse_velocity()
	var scaled_mouse_velocity = mouse_velocity
	# Web builds appear to report double mouse velocity.
	# Tested on Windows in both Chrome and Firefox.
	if OS.has_feature('web'):
		scaled_mouse_velocity = mouse_velocity / 2.0
	var mouse_velocity_x = scaled_mouse_velocity.x
	var mouse_velocity_y = scaled_mouse_velocity.y
	
	#cursor.position += mouse_velocity * delta;
	#if cursor.position.x > 1920:
		#cursor.position.x -= 1920
	#elif cursor.position.x < 0:
		#cursor.position.x += 1920
	#if cursor.position.y > 1080:
		#cursor.position.y -= 1080
	#elif cursor.position.y < 0:
		#cursor.position.y += 1080
	
	mouse_max_velocity_x = max(mouse_max_velocity_x, abs(mouse_velocity_x))
	mouse_max_velocity_y = max(mouse_max_velocity_y, abs(mouse_velocity_y))
	
	# Calculate rolling average of mouse velocity values.
	mouse_velocity_x_values.append(mouse_velocity_x)
	if len(mouse_velocity_x_values) > rolling_average_window_size:
		mouse_velocity_x_values.pop_front()
	mouse_velocity_y_values.append(mouse_velocity_y)
	if len(mouse_velocity_y_values) > rolling_average_window_size:
		mouse_velocity_y_values.pop_front()

	var mouse_velocity_x_values_avg = 0
	if len(mouse_velocity_x_values) > 0:
		var mouse_velocity_x_values_sum = 0
		for value in mouse_velocity_x_values:
			mouse_velocity_x_values_sum += value
		mouse_velocity_x_values_avg = mouse_velocity_x_values_sum / len(mouse_velocity_x_values)
	
	var mouse_velocity_y_values_avg = 0
	if len(mouse_velocity_y_values) > 0:
		var mouse_velocity_y_values_sum = 0
		for value in mouse_velocity_y_values:
			mouse_velocity_y_values_sum += value
		mouse_velocity_y_values_avg = mouse_velocity_y_values_sum / len(mouse_velocity_y_values)


	
	var scale_factor = ninety_degrees_is_X_mouse_units # * root.content_scale_factor
	roll = clamp(remap(mouse_velocity_x_values_avg, -scale_factor, scale_factor, -90, 90), -90, 90)
	#Invert pitch angle to be more intuitive.
	pitch = clamp(remap(mouse_velocity_y_values_avg, -scale_factor, scale_factor, 90, -90), -90, 90)
