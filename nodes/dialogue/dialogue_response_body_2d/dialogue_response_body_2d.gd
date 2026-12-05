class_name DialogueResponseBody2D extends CharacterBody2D

signal clicked(respones: DialogueResponse)

var dialogue_response: DialogueResponse = DialogueResponse.new()

@onready var label: RichTextLabel = $PanelContainer/RichTextLabel
@onready var shape: CircleShape2D = $CollisionShape2D.shape

@export var speed := 5.0

@export var small_color := Color.PALE_GREEN
@export var large_color := Color.SALMON

@export var base_size := 40
var size: float = 1.0

func _ready() -> void:
	var fade_t := create_tween()
	fade_t.tween_property(label, ^"modulate", Color.WHITE, 1.0)
	label.text = dialogue_response.text
	velocity = Vector2.from_angle(randf() * TAU) * speed
	if dialogue_response.has_tag('size'):
		size = dialogue_response.get_tag_value('size').to_float()
		shape.radius = size * base_size
	else:
		shape.radius = base_size
	queue_redraw()

func _physics_process(_delta: float) -> void:
	var collision := move_and_collide(velocity)
	if collision:
		var d = velocity
		var n = collision.get_normal().normalized()
		velocity = (d - 2 * (d.dot(n)) * n).normalized() * speed

func button_a_clicked() -> bool:
	clicked.emit(dialogue_response)
	return true

func _draw() -> void:
	draw_circle(Vector2.ZERO, size * base_size, small_color.lerp(large_color, size - 1.0))
