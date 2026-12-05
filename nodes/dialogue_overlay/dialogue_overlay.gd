extends Node2D

@export var dialogue: DialogueResource

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var line := await DialogueManager.get_next_dialogue_line(dialogue)
	$Label.text = line.text
	#DialogueManager.
