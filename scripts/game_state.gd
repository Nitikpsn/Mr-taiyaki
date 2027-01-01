extends Node

signal changed

const UPGRADES := {
	"oven": {"cost": 25, "step": 10, "max": 4},
	"recipe": {"cost": 35, "step": 15, "max": 4},
	"tray": {"cost": 60, "step": 40, "max": 2},
}

var coins: int = 0
var taiyaki: int = 0
var upgrades := {"oven": 0, "recipe": 0, "tray": 0}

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

func bake_time() -> float:
	return maxf(0.8, 2.5 - upgrades["oven"] * 0.4)

func bake_amount() -> int:
	return 1 + upgrades["tray"]

func sell_price(base: int = 10) -> int:
	return base + upgrades["recipe"] * 5

func upgrade_cost(id: String) -> int:
	var info = UPGRADES[id]
	return info["cost"] + info["step"] * upgrades[id]

func is_maxed(id: String) -> bool:
	return upgrades[id] >= UPGRADES[id]["max"]

func buy_upgrade(id: String) -> String:
	if is_maxed(id):
		return "max"
	var cost := upgrade_cost(id)
	if coins < cost:
		return "no_coins"
	coins -= cost
	upgrades[id] += 1
	changed.emit()
	return "ok"
