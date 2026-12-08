extends Node

signal awkward_score_changed()

@export var awkward_score: float = 0.0:
	set(value):
		if awkward_score != value:
			if value > awkward_score:
				print("Gained ", value - awkward_score, " awkward, now ", value)
			if value < awkward_score:
				print("Lost ", awkward_score - value, " awkward, now ", value)
			awkward_score = value
			
			awkward_score_changed.emit()
