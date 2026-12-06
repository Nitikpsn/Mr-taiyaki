extends CharacterBody2D

@export var speed: float = 70.0

var facing: Vector2 = Vector2.DOWN
var state: String = "idle"

@onready var interact_zone: Area2D = $InteractZone
@onready var direction_indicator: Node2D = $DirectionIndicator

func _ready() -> void:
	_update_interact_zone()
	_update_direction_indicator()

func _physics_process(_delta: float) -> void:
	var direction = Vector2.ZERO

	if Input.is_action_pressed("move_right"):
		direction = Vector2.RIGHT
	elif Input.is_action_pressed("move_left"):
		direction = Vector2.LEFT
	elif Input.is_action_pressed("move_down"):
		direction = Vector2.DOWN
	elif Input.is_action_pressed("move_up"):
		direction = Vector2.UP

	if direction != Vector2.ZERO:
		facing = direction   
		state = "walk"
	else:
		state = "idle"

	velocity = direction * speed
	move_and_slide()	_update_direction_indicator()

	_update_interact_zone()

func _unhandled_input(event: InputEvent) -> void:                  
	if event.is_action_pressed("interact"):
		_try_interact()            
																																				 
func _update_interact_zone() -> void:
	interact_zone.position = facing * 10.0

func _update_direction_indicator() -> void:
	direction_indicator.position = Vector2(-3, -3) + facing * 8.0

func _try_interact() -> void:       
	var areas = interact_zone.get_overlapping_areas()
	for area in areas:
		if area.is_in_group("interactable") and area.has_method("interact"):
			area.interact(self)
			return

	var bodies = interact_zone.get_overlapping_bodies()
	for body in bodies:
		if body.is_in_group("interactable") and body.has_method("interact"):
			body.interact(self)
			return
