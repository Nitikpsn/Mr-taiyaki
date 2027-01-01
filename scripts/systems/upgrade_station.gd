extends StaticBody2D

@export var upgrade_id: String = "oven"
@export var title: String = "OVEN"

@onready var label: Label = $Label

var msg_id := 0

func _ready() -> void:
	_show_info()

func interact(_player) -> void:
	msg_id += 1
	var id := msg_id
	var result := Game.buy_upgrade(upgrade_id)
	if result == "ok":
		label.text = "UPGRADED!"
	elif result == "no_coins":
		label.text = "NEED %dC" % Game.upgrade_cost(upgrade_id)
	else:
		label.text = "MAXED OUT"
	await get_tree().create_timer(0.9).timeout
	if is_inside_tree() and id == msg_id:
		_show_info()

func _show_info() -> void:
	var level: int = Game.upgrades[upgrade_id]
	if Game.is_maxed(upgrade_id):
		label.text = "%s L%d MAX" % [title, level]
	else:
		label.text = "%s L%d %dC" % [title, level, Game.upgrade_cost(upgrade_id)]
