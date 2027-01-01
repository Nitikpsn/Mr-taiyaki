extends Label

func _ready() -> void:
	Game.changed.connect(_update_text)
	_update_text()

func _update_text() -> void:
	text = "E: interact    Taiyaki: %d    Coins: %d" % [Game.taiyaki, Game.coins]
	text += "\nOVEN L%d   RECIPE L%d   TRAY L%d" % [Game.upgrades["oven"], Game.upgrades["recipe"], Game.upgrades["tray"]]
