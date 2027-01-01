extends Node2D
## Deterministic scatter of tiny cosmetic ground details (grass, petals, pebbles).
## The main layout (paths, trees, pond, props) is hand-placed in the map scene.
## Change scatter_seed in the inspector to get a new repeatable variation.

@export var scatter_seed: int = 20261222
@export var scatter_count: int = 55
@export var grass_scene: PackedScene
@export var flower_scene: PackedScene
@export var pebble_scene: PackedScene

@export var map_rect: Rect2 = Rect2(24, 24, 912, 592)
@export var min_spacing: float = 20.0
@export var blocker_clearance: float = 20.0

# Keep small details out of the workshop, farm, pond shore, stall and entrance clearing.
var exclusion_rects: Array[Rect2] = [
	Rect2(98, 104, 144, 108),   # shop building + doorstep
	Rect2(78, 438, 236, 152),   # farm plots, fences and storage
	Rect2(672, 444, 220, 164),  # pond and its hand-placed shoreline
	Rect2(786, 274, 86, 62),    # milk stand
	Rect2(248, 180, 38, 44),    # interactive sign
	Rect2(156, 286, 40, 36),    # player start
	Rect2(414, 548, 128, 92),   # market entrance clearing
]

func _ready() -> void:
	_generate_scatter()

func _generate_scatter() -> void:
	clear_scatter()
	var scenes: Array[PackedScene] = []
	for scene in [grass_scene, flower_scene, pebble_scene]:
		if scene != null:
			scenes.append(scene)
	if scenes.is_empty():
		return

	var rng := RandomNumberGenerator.new()
	rng.seed = scatter_seed

	var blocked_layers: Array[TileMapLayer] = []
	var parent := get_parent()
	if parent != null:
		for sibling in parent.get_children():
			if sibling is TileMapLayer and sibling.name in ["Paths", "FarmTiles", "Water"]:
				blocked_layers.append(sibling)

	var blockers: Array[Node2D] = []
	if parent != null:
		var world := parent.get_node_or_null("World") as Node2D
		if world != null:
			for child in world.get_children():
				if child is Node2D and child.is_in_group("scatter_blocker"):
					blockers.append(child)

	var placed: Array[Vector2] = []
	var attempts := 0
	var max_attempts := scatter_count * 30
	while placed.size() < scatter_count and attempts < max_attempts:
		attempts += 1
		var candidate := Vector2(
			rng.randi_range(int(map_rect.position.x), int(map_rect.end.x)),
			rng.randi_range(int(map_rect.position.y), int(map_rect.end.y))
		)
		if _is_blocked(candidate, blocked_layers, blockers, placed):
			continue
		placed.append(candidate)
		# Weighted mix keeps grass and petals common and stones occasional.
		var roll := rng.randf()
		var picked: PackedScene = null
		if roll < 0.50:
			picked = grass_scene
		elif roll < 0.82:
			picked = flower_scene
		else:
			picked = pebble_scene
		if picked == null:
			picked = scenes[rng.randi_range(0, scenes.size() - 1)]
		var item := picked.instantiate()
		if item is Node2D:
			item.position = candidate
		add_child(item)

func clear_scatter() -> void:
	for child in get_children():
		child.queue_free()

func _is_blocked(candidate: Vector2, blocked_layers: Array[TileMapLayer], blockers: Array[Node2D], placed: Array[Vector2]) -> bool:
	for rect in exclusion_rects:
		if rect.has_point(candidate):
			return true
	for layer in blocked_layers:
		var cell := layer.local_to_map(layer.to_local(to_global(candidate)))
		if layer.get_cell_source_id(cell) != -1:
			return true
	for blocker in blockers:
		if blocker.global_position.distance_to(to_global(candidate)) < blocker_clearance:
			return true
	for other in placed:
		if other.distance_to(candidate) < min_spacing:
			return true
	return false
	
