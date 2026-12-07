extends Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Cursor.position = (get_viewport_rect().size/2) - Vector2(0, 200)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var upper := Input.is_action_pressed("button_a")
	var lower := Input.is_action_pressed("button_b")
	$"lips/lip-upper".offset = Vector2(0, 0 if upper else -20)
	$"lips/lip-lower".offset = Vector2(0, 0 if lower else 20)
	
	var scale :float= 4*($Cursor.position.y / get_viewport_rect().size.y)	
	$face.position.x = $Cursor.position.x
	$face.scale = Vector2(scale, scale)
	
	if scale < 1.5:
		$face.frame = 0
	elif scale < 1.75:
		$face.frame = 1
	elif scale < 2.7:
		$face.frame = 2
	elif scale < 3:
		$face.frame = 3
	else:
		$face.frame = 4
		
	if upper and lower and $face.frame == 2:
		print('yay')
		
