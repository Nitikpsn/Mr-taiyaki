extends StaticBody2D
@export var message: String = "Helloooooooo"

@onready var message_label: Label = $MessageLabel

func _ready() -> void:
	message_label.text = message
	message_label.visible = false

func interact(_player) -> void:
	message_label.visible = true
	await get_tree().create_timer(1.5).timeout
	if is_inside_tree():
		message_label.visible = false
