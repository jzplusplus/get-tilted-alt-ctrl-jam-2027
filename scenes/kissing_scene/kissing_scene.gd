extends Node2D

var success := false
var on_target := false

var kiss_sfx: AudioStream = preload("res://resources/audio/sfx/Q_gross_smooch [2026-12-05 224605].wav")
@onready var neutral_texture := CharacterManager.get_texture(CharacterManager.love_interest, 'neutral')
@onready var kissing_texture := CharacterManager.get_texture(CharacterManager.love_interest, 'kissing')
@onready var angry_texture := CharacterManager.get_texture(CharacterManager.love_interest, 'angry')
@onready var bloodshot_texture := CharacterManager.get_texture(CharacterManager.love_interest, 'bloodshot')
@onready var annoyed_texture := CharacterManager.get_texture(CharacterManager.love_interest, 'alarm')

var was_kissing := false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$face.texture = neutral_texture
	$Cursor.position = (get_viewport_rect().size/2) - Vector2(0, 200)
	$lips.position.x = get_viewport_rect().size.x/2

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not success:
		var upper := Input.is_action_pressed("button_a")
		var lower := Input.is_action_pressed("button_b")
		var is_kissing = upper and lower

		$"lips/lip-upper".offset = Vector2(0, 0 if upper else -20)
		$"lips/lip-lower".offset = Vector2(0, 0 if lower else 20)
		
		var scale: float = 1 + (5*($Cursor.position.y / get_viewport_rect().size.y))
		$face.position.x = $Cursor.position.x
		$face.scale = Vector2(scale, scale)
		
		if was_kissing:
			$face.texture = annoyed_texture
		elif scale < 2.5:
			$face.texture = neutral_texture
		elif scale < 4.25 and on_target :
			$face.texture = kissing_texture
		elif scale < 5.5:
			$face.texture = angry_texture
		else:
			$face.texture = bloodshot_texture
		
		AwkwardManager.awkward_score += 5 * delta
		
		if not was_kissing:
			if is_kissing and $face.texture == kissing_texture:
				success = true
				AwkwardManager.awkward_score -= 200
				SoundManager.play_sfx(kiss_sfx, global_position)
				await get_tree().create_timer(kiss_sfx.get_length()).timeout
				SceneManager.change_scene("res://scenes/ending_scene/ending_scene.tscn", 'Did I use too much tongue...?')
			elif is_kissing:
				AwkwardManager.awkward_score += 20
			
		was_kissing = is_kissing

func _on_lips_area_entered(area: Area2D) -> void:
	on_target = true


func _on_lips_area_exited(area: Area2D) -> void:
	on_target = false
