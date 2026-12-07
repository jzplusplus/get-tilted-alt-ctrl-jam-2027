extends Node2D

@export var dialogue: DialogueResource = preload("uid://4j00cc450mgb")
@export var margin := 200
@export var next_scene: PackedScene
@export var next_scene_statement := 'Some time later...'
@export var utterance_speed := 0.5
var utterance_amount := 0.0

@onready var dialogue_label: DialogueLabel = $CanvasLayer/MarginContainer/VBoxContainer/HBoxContainer/DialogueLabel
@onready var response_label: RichTextLabel = $CanvasLayer/CenterContainer/Label

var curr_line: DialogueLine = null
var dialogue_response_body_scene: PackedScene = preload("res://nodes/dialogue/dialogue_response_body_2d/dialogue_response_body_2d.tscn")

var next_line_locked := false

var selected_responses := {}

var letter_regexp := RegEx.create_from_string('[\\w|!]')

func _ready() -> void:
	DialogueManager.dialogue_ended.connect(_go_to_next_scene)
	dialogue_label.spoke.connect(_on_spoke)
	curr_line = await DialogueManager.get_next_dialogue_line(dialogue)
	_set_dialogue_line(curr_line)

func _on_spoke(letter: String, letter_index: int, speed: float) -> void:
	var skip := false
	if !letter_regexp.search(letter):
		skip = true
	if utterance_amount > 0 && utterance_amount < 1.0:
		skip = true
	utterance_amount = fmod(utterance_amount + utterance_speed, 1.0)
	utterance_amount += utterance_speed
	if skip:
		return
	var ch := CharacterManager.get_character_by_first_name(curr_line.character)
	var utterances: Array = CharacterManager.get_info(ch)['utterance_streams']
	var utterance: AudioStream = utterances.pick_random()
	$AudioStreamPlayer.stop()
	$AudioStreamPlayer.stream = utterance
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
	await SceneManager.change_scene(next_scene.resource_path, next_scene_statement)

func _go_to_next_scene(_resource: DialogueResource) -> void:
	assert(next_scene, 'next_scene must exist!')
	await SceneManager.change_scene(next_scene.resource_path,next_scene_statement)

func _set_dialogue_line(line: DialogueLine) -> void:
	next_line_locked = true
	for child in $Responses.get_children():
		child.queue_free()
	dialogue_label.dialogue_line = line
	curr_line = line
	dialogue_label.visible = curr_line != null
	if curr_line == null:
		return
	if curr_line.has_tag('mood'):
		CharacterManager.curr_mood = curr_line.get_tag_value('mood')
	_set_character()
	dialogue_label.type_out()
	await dialogue_label.finished_typing
	await get_tree().create_timer(0.5).timeout
	for response in line.responses:
		if response is DialogueResponse:
			_spawn_response(response)
	next_line_locked = false

func _set_character() -> void:
	var ch := CharacterManager.get_character_by_first_name(curr_line.character)
	$CanvasLayer2/MarginContainer2/CharacterRect.texture = CharacterManager.get_texture(ch, CharacterManager.curr_mood)

func _spawn_response(response: DialogueResponse) -> void:
	if selected_responses.has(response.id) && response.has_tag('one_time'):
		return
	var node: DialogueResponseBody2D = dialogue_response_body_scene.instantiate()
	node.dialogue_response = response
	node.global_position = _random_screen_position()
	$Responses.add_child(node)
	node.clicked.connect(_on_response_clicked)

func _on_response_clicked(response: DialogueResponse) -> void:
	if next_line_locked:
		return
	if response.has_tag('mood'):
		CharacterManager.curr_mood = response.get_tag_value('mood')
	if response.has_tag('awk'):
		var awk = float(response.get_tag_value('awk'))
		AwkwardManager.awkward_score += awk
	_set_character()
	curr_line = await DialogueManager.get_next_dialogue_line(dialogue, response.next_id)
	_set_dialogue_line(curr_line)
	_show_response(response)
	selected_responses[response.id] = true

func _show_response(response: DialogueResponse) -> void:
	response_label.text = response.text
	response_label.visible = true
	response_label.modulate = Color.WHITE
	var t := create_tween().parallel()
	var duration := 2.0
	t.tween_property(response_label, ^'modulate', Color.TRANSPARENT, duration)
	

func _random_screen_position() -> Vector2:
	var screen_size := get_viewport().get_window().size
	return Vector2(randf_range(margin, screen_size.x - margin), randf_range(margin, screen_size.y - margin)) * 0.75
