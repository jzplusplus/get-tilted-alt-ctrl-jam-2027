extends Node

signal awkward_score_changed()

@export var awkward_score := 0:
	set(value):
		if awkward_score != value:
			awkward_score = value
			awkward_score_changed.emit()
