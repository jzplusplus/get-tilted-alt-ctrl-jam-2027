extends StaticBody3D

var dropped_sfx: AudioStream = preload("res://resources/audio/sfx/thud.mp3")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func on_food(food: Food):
	if food.food_amount:
		AwkwardManager.awkward_score += food.food_amount
		SoundManager.play_sfx_3d(dropped_sfx, food.get_parent().global_position, food.get_sfx_volume())
		food.food_amount = 0
		
func _on_area_3d_body_entered(body: Node3D) -> void:
	for sibling in body.get_parent().get_children():
		if sibling is Food:
			# handle steak and potat
			on_food(sibling)
			break
	for child in body.get_children():
		if not child:
			continue
		if child is Food:
			on_food(child)
			
	await get_tree().create_timer(1.0).timeout
	if !body:
		return
		

			
	var t := create_tween()

	for child in body.get_children():
		if not child:
			continue

		if child is Sprite3D:
			t.tween_property(child, "modulate", Color.TRANSPARENT, 1.0)
		elif child is MeshInstance3D:
			var material: Material = child.get_active_material(0)
			if material is StandardMaterial3D:
				material = material.duplicate()
				child.set_surface_override_material(0, material)
				material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_DEPTH_PRE_PASS
				material.depth_draw_mode = BaseMaterial3D.DEPTH_DRAW_ALWAYS
				t.tween_property(material, "albedo_color:a", 0.0, 1.0)
	await t.finished
	#t.tween_property(body)
	#await t.finished	
	if body and !body.is_queued_for_deletion():
		body.queue_free()
