extends Node2D

@export var left: int = 0
@export var top: int = 0
@export var right: int = 960
@export var bottom: int = 640

func _ready() -> void:
	var player = get_node_or_null("Player")
	if player == null:
		player = get_node_or_null("World/Player")
	if player == null:
		return
	var camera = player.get_node_or_null("Camera2D")
	if camera == null:
		return
	camera.limit_left = left
	camera.limit_top = top
	camera.limit_right = right
	camera.limit_bottom = bottom
