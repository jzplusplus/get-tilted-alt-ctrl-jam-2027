extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$face.position.x = $Cursor.position.x
	
	var scale :float= ($Cursor.position.y / get_viewport_rect().size.y)
	$face.scale = Vector2(scale, scale)
	
	if scale < 1.5:
		$face.frame = 0
	elif scale < 1.75:
		$face.frame = 1
	elif scale < 3.5:
		$face.frame = 2
	elif scale < 3.7:
		$face.frame = 3
	else:
		$face.frame = 4
