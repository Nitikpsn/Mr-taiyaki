extends Area2D

@export var target_scene: String = ""
@export var door_name: String = "Door"

func _ready() -> void:
	label.text = door_name
	body_entered.connect(_on_body_entered)
@onready var label: Label = $Label


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player" and target_scene != "":
		get_tree().call_deferred("change_scene_to_file", target_scene)
