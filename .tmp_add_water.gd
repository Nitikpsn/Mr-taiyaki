extends SceneTree

func _init() -> void:
	var ts: TileSet = load("res://resources/tilesets/environment_tileset.tres")
	if ts == null:
		push_error("Could not load environment tileset")
		quit(1)
		return

	# Add animated water sources using existing exported sheets.
	for item in [
		{"id": 1, "path": "res://assets/sprites/water.png"},
		{"id": 2, "path": "res://assets/sprites/water_grass.png"},
	]:
		if ts.has_source(item.id):
			ts.remove_source(item.id)
		var src := TileSetAtlasSource.new()
		src.texture = load(item.path)
		src.texture_region_size = Vector2i(16, 16)
		var coords := Vector2i(0, 0)
		src.create_tile(coords)
		src.set_tile_animation_frames_count(coords, 9)
		for i in range(9):
			src.set_tile_animation_frame_duration(coords, i, 0.06 if i == 8 else 0.22)
		ts.add_source(src, item.id)

	var err := ResourceSaver.save(ts, "res://resources/tilesets/environment_tileset.tres")
	print("TileSet save result: ", err)
	quit(0 if err == OK else 1)
