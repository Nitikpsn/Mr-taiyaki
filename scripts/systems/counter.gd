extends StaticBody2D

@export var price := 10

@onready var label: Label = $Label

var _msg_id := 0

func _ready() -> void:
	label.text = "COUNTER"

func interact(_player) -> void:
	_msg_id += 1
	var id := _msg_id
	if Game.sell_taiyaki(price):
		label.text = "SOLD +%d" % price
	else:
		label.text = "NO TAIYAKI"
	await get_tree().create_timer(1.0).timeout
	if is_inside_tree() and id == _msg_id:
		label.text = "COUNTER"
