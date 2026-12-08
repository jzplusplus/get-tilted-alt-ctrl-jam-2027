extends Area3D

var eaten_sfx: AudioStream = preload("res://resources/audio/sfx/burp.mp3")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# Uncomment this to test food with different characters
	# CharacterManager.love_interest = CharacterManager_.Character.CUTIE
	$CutieFace.texture = CharacterManager.get_texture(CharacterManager.love_interest, 'kissing')


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func on_food(food: Food):
	if food.food_amount:
		AwkwardManager.awkward_score -= food.food_amount
		SoundManager.play_sfx_3d(eaten_sfx, food.get_parent().global_position, food.get_sfx_volume())
		food.food_amount = 0
		
func _on_body_entered(body: Node3D) -> void:
	if !body:
		return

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
			break

	if body and !body.is_queued_for_deletion():
		body.queue_free()
