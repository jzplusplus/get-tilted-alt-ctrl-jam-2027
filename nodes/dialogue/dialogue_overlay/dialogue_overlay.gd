extends Node2D

@export var dialogue: DialogueResource = preload("uid://4j00cc450mgb")
@export var margin := 200
@export var next_scene: PackedScene

@onready var dialogue_label: DialogueLabel = $CanvasLayer/MarginContainer/VBoxContainer/HBoxContainer/DialogueLabel

var curr_line: DialogueLine = null
var dialogue_response_body_scene: PackedScene = preload("res://nodes/dialogue/dialogue_response_body_2d/dialogue_response_body_2d.tscn")

var next_line_locked := false

var curr_character_name: String = ""

@export var characters := {
	'Cutie': {
		'default': preload("uid://jg0k6hb3xucn"),
		'tired': preload("uid://ddw6ibfreuquw"),
		'angry': preload("uid://vmpfmjejwy6i"),
		'skeptical': preload("uid://dauj65eqtibnd"),
		'bloodshot': preload("uid://crsmhnvk2kcft"),
	},
	'Player': {
		'default': preload("uid://bdhoe6clgyjpt"),
		'tired': preload("uid://ijfmhhf5b34p"),
		'angry': preload("uid://bifpptby62qxr"),
	}
}

@export var character_voices := {
	# J
	#'Cutie': [
		#preload("uid://chmmcir1lk6cm"),
		#preload("uid://bx20ocw851wo"),
		#preload("uid://lbbusc13kw4v"),
		#preload("uid://bswnkr4y5lq7h"),
		#preload("uid://d3ul00on4c80e"),
		#preload("uid://bj28bpgyxacmk"),
	#],
	# M
	'Cutie': [
		preload("uid://da33ijha4tjw3"),
		preload("uid://ccv4w2ylxpndo"),
		preload("uid://biveetmj6go34"),
		preload("uid://70qarlgrbknc"),
	],
}

func _ready() -> void:
	DialogueManager.dialogue_ended.connect(_go_to_next_scene)
	dialogue_label.spoke.connect(_on_spoke)
	curr_line = await DialogueManager.get_next_dialogue_line(dialogue)
	_set_dialogue_line(curr_line)

func _on_spoke(letter: String, letter_index: int, speed: float) -> void:
	if letter_index % 4 > 0:
		return
	var utterances: Array = character_voices.get(curr_character_name, character_voices['Cutie'])
	var utterance: AudioStream = utterances.pick_random()
	$AudioStreamPlayer.stream = utterance
	$AudioStreamPlayer.stop()
	$AudioStreamPlayer.play()
	$AudioStreamPlayer.pitch_scale = 1.0 + (randf() / 5.0 - 0.1)

func _process(_delta: float) -> void:
	if !(Input.is_action_just_pressed(&"button_a") || Input.is_action_just_pressed(&"button_b")):
		return
	if dialogue_label.is_typing:
		dialogue_label.skip_typing()
		return
	if curr_line.responses.is_empty() && !next_line_locked:
		curr_line = await DialogueManager.get_next_dialogue_line(dialogue, curr_line.next_id)
		if curr_line:
			await _set_dialogue_line(curr_line)
		
func go_to_next_scene() -> void:
	await SceneManager.change_scene(next_scene.resource_path)

func _go_to_next_scene(_resource: DialogueResource) -> void:
	assert(next_scene, 'next_scene must exist!')
	await SceneManager.change_scene(next_scene.resource_path)

func _set_dialogue_line(line: DialogueLine) -> void:
	next_line_locked = true
	for child in $Responses.get_children():
		child.queue_free()
	dialogue_label.dialogue_line = line
	curr_line = line
	if curr_line == null:
		return
	_set_character()
	dialogue_label.type_out()
	await dialogue_label.finished_typing
	await get_tree().create_timer(0.5).timeout
	for response in line.responses:
		if response is DialogueResponse:
			_spawn_response(response)
			await get_tree().create_timer(0.2).timeout
	next_line_locked = false

func _set_character() -> void:
	curr_character_name = curr_line.character
	if curr_character_name.is_empty():
		curr_character_name = 'Cutie'
	var curr_character = characters.get(curr_character_name, characters['Player'])
	var mood := 'default'
	if curr_line.has_tag('mood'):
		mood = curr_line.get_tag_value('mood')
	var texture: Texture2D = curr_character.get(mood, curr_character.get('default', characters['Player']['default']))
	$Sprite2D.texture = texture

func _spawn_response(response: DialogueResponse) -> void:
	var node: DialogueResponseBody2D = dialogue_response_body_scene.instantiate()
	node.dialogue_response = response
	node.global_position = _random_screen_position()
	$Responses.add_child(node)
	node.clicked.connect(_on_response_clicked)

func _on_response_clicked(response: DialogueResponse) -> void:
	if next_line_locked:
		return
	curr_line = await DialogueManager.get_next_dialogue_line(dialogue, response.next_id)
	_set_dialogue_line(curr_line)

func _random_screen_position() -> Vector2:
	var screen_size := get_viewport().get_window().size
	return Vector2(randf_range(margin, screen_size.x - margin), randf_range(margin, screen_size.y - margin)) * 0.75
