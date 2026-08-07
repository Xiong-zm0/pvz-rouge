extends Node2D


@onready var dave = $Dave
@onready var tilemap_block: TileMapLayer = $TileMap/Block
@onready var tilemap_water: TileMapLayer = $TileMap/Water
@onready var tilemap_ladder: TileMapLayer = $TileMap/Ladder

var distance_map: Array[Array]
var map_used_rect: Rect2i

var last_dave_grid_position = Vector2i(0, 0)
var dave_grid_position = Vector2i(0, 0)

func _ready() -> void:
	map_used_rect = get_map_used_rect()
	refresh_distance_map()

func refresh_distance_map():
	distance_map = []
	for i in range(map_used_rect.size.y):
		var t = []
		for j in range(map_used_rect.size.x):
			t.push_back(INF)
		distance_map.push_back(t)
	
	var x = dave_grid_position.x - map_used_rect.position.x
	var y = dave_grid_position.y - map_used_rect.position.y
	
	if x < 0 or map_used_rect.size.x - 1 < x \
		or y < 0 or map_used_rect.size.y - 1 < y:
		print("error: try expand out of map", x)
		return
	distance_map[y][x] = 0
	print(y, x)
	
	expand(Vector2i(x, y))
		
func expand(origin: Vector2i):
	var task_coords: Array[Vector2i] = [origin]
	
	while len(task_coords) > 0:
		var task_coord: Vector2i = task_coords.pop_back()
		var left_is_standable = is_standable(task_coord + Vector2i(-1, 0))
		var right_is_standable = is_standable(task_coord + Vector2i(1, 0))
		var center_is_standable = is_standable(task_coord)
		var near_standable = left_is_standable or center_is_standable or right_is_standable
		
		if task_coord.x > 0 and \
			is_accessible(task_coord + Vector2i(-1, 0)) and \
			(center_is_standable or left_is_standable):
			if distance_map[task_coord.y][task_coord.x] + 3 < \
				distance_map[task_coord.y][task_coord.x - 1]:
				task_coords.push_back(task_coord + Vector2i(-1, 0))
				distance_map[task_coord.y][task_coord.x - 1] = \
					distance_map[task_coord.y][task_coord.x] + 3
		
		if task_coord.x < map_used_rect.size.x - 1 and \
			is_accessible(task_coord + Vector2i(1, 0)) and \
			(center_is_standable or right_is_standable):
			if distance_map[task_coord.y][task_coord.x] + 3 < \
				distance_map[task_coord.y][task_coord.x + 1]:
				task_coords.push_back(task_coord + Vector2i(1, 0))
				distance_map[task_coord.y][task_coord.x + 1] = \
					distance_map[task_coord.y][task_coord.x] + 3
		
		# expand up need befor down
		if task_coord.y > 0 and \
			is_accessible(task_coord + Vector2i(0, -1)):
			if distance_map[task_coord.y][task_coord.x] < \
				distance_map[task_coord.y - 1][task_coord.x]:
				distance_map[task_coord.y - 1][task_coord.x] = \
					distance_map[task_coord.y][task_coord.x]
				task_coords.push_back(task_coord + Vector2i(0, -1))
		
		if task_coord.y < map_used_rect.size.y - 1 and \
			is_accessible(task_coord + Vector2i(0, 1)):
			if distance_map[task_coord.y][task_coord.x] + 1 < \
				distance_map[task_coord.y + 1][task_coord.x]:
				distance_map[task_coord.y + 1][task_coord.x] = \
					distance_map[task_coord.y][task_coord.x] + 1
				if distance_map[task_coord.y][task_coord.x] - \
					distance_map[task_coord.y - 1][task_coord.x] == 1:
					distance_map[task_coord.y + 1][task_coord.x] += 12
				task_coords.push_back(task_coord + Vector2i(0, 1))

func is_accessible(coords: Vector2i) -> bool:
	var tilemap_c = coords + map_used_rect.position
	var block_up1 = tilemap_block.get_cell_tile_data(tilemap_c - Vector2i(0, 1))
	var block_up2 = tilemap_block.get_cell_tile_data(tilemap_c - Vector2i(0, 2))
	if block_up1 == null and block_up2 == null:
		return true
	return false

func is_standable(coords: Vector2i) -> bool:
	var tilemap_c = coords + map_used_rect.position
	var tiledata_block = tilemap_block.get_cell_tile_data(tilemap_c)
	var tiledata_ladder = tilemap_ladder.get_cell_tile_data(tilemap_c)
	if tiledata_block == null and tiledata_ladder == null:
		return false
	
	var block_up1 = tilemap_block.get_cell_tile_data(tilemap_c - Vector2i(0, 1))
	var block_up2 = tilemap_block.get_cell_tile_data(tilemap_c - Vector2i(0, 2))
	if block_up1 == null and block_up2 == null:
		return true
	return false

func get_map_used_rect() -> Rect2i:
	var min_x = INF
	var min_y = INF
	var max_x = -INF
	var max_y = -INF
	
	for layer in [tilemap_block, tilemap_ladder, tilemap_water]:
		var rect: Rect2i = layer.get_used_rect()
		print(rect)
		if (rect.size.x <= 0 or rect.size.y <= 0):
			continue
		
		var end_pos = rect.position + rect.size
		min_x = min(min_x, rect.position.x)
		min_y = min(min_y, rect.position.y)
		max_x = maxi(max_x, end_pos.x)
		max_y = maxi(max_y, end_pos.y)
	return Rect2i(min_x, min_y, max_x - min_x, max_y - min_y)

func _physics_process(delta: float) -> void:
	dave_grid_position = Vector2i(floor(dave.global_position/80))
	if (last_dave_grid_position != dave_grid_position):
		tilemap_block.get_cell_tile_data(dave_grid_position) # is the tile cell under char foot
		last_dave_grid_position = dave_grid_position
		print(dave_grid_position)
		refresh_distance_map()
		var output := ""
		for i in distance_map:
			for j in i:
				if j == INF:
					output += "-000"
				else:
					output += "%4d" % j
			output += "\n"
		print(output)
