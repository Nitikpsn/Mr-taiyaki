extends Node

signal changed

var coins: int = 0
var taiyaki: int = 0

func add_taiyaki(amount: int = 1) -> void:
	taiyaki += amount
	changed.emit()

func sell_taiyaki(price: int = 10) -> bool:
	if taiyaki <= 0:
		return false
	taiyaki -= 1
	coins += price
	changed.emit()
	return true
