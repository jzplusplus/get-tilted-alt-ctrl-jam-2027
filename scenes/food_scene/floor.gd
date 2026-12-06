extends StaticBody3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_area_3d_body_entered(body: Node3D) -> void:
	await get_tree().create_timer(1.0).timeout
	if !body:
		return
	var t := create_tween()
	var steak = false
	for child in body.get_children():
		if child is Sprite3D:
			t.tween_property(child, "modulate", Color.TRANSPARENT, 1.0)
			await t.finished
			break
		elif child is MeshInstance3D:
			var material: Material = child.get_active_material(0)
			if material is StandardMaterial3D:
				material = material.duplicate()
				child.set_surface_override_material(0, material)
				material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_DEPTH_PRE_PASS
				material.depth_draw_mode = BaseMaterial3D.DEPTH_DRAW_ALWAYS
				t.tween_property(material, "albedo_color:a", 0.0, 1.0)
				await t.finished
				print("fade steak?")
				steak = true

			break
	#await t.finished
	#t.tween_property(body)
	#await t.finished	
	if body and !body.is_queued_for_deletion():
		if steak:
			print("steak bye")
		body.queue_free()
