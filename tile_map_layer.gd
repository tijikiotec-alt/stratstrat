extends TileMapLayer

func check_for_water(map_coords: Vector2i):
	# Example of checking a tile's type via script
	var _source_id = get_cell_source_id(map_coords)
	var atlas_coords = get_cell_atlas_coords(map_coords)
	
	if atlas_coords == Vector2i(1,1):
		print("This is a water tile!")
		return true
	return false

func check_for_tile(map_coords: Vector2i):
	# Example of checking a tile's type via script
	var source_id = get_cell_source_id(map_coords)
	var _atlas_coords = get_cell_atlas_coords(map_coords)
	
	if source_id == -1:
		print("Tile doesn't exist")
		return false
	return true
