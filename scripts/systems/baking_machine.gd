extends StaticBody2D

@onready var label: Label = $Label

var busy := false
var baked := false

func _ready() -> void:
	label.text = "BAKING MACHINE"

func interact(_player) -> void:
	if busy:
		return
	if baked:
		baked = false
		var amount = Game.bake_amount()
		label.text = "GOT TAIYAKI +%d" % amount
		Game.add_taiyaki(amount)
		await get_tree().create_timer(0.8).timeout
		if is_inside_tree() and not busy and not baked:
			label.text = "BAKING MACHINE"
		return
	busy = true
	label.text = "BAKING..."
	await get_tree().create_timer(Game.bake_time()).timeout
	if not is_inside_tree():
		return
	busy = false
	baked = true
	label.text = "READY! PRESS E"
