extends Node2D


@onready var game = get_parent().get_parent()


var distance_map: Array[Array]
var last_dave_grid_position = Vector2i(0, 0)
var dave_grid_position = Vector2i(0, 0)


class MinHeap:
	var data: Array = []

	func push(dist: float, coord: Vector2i) -> void:
		data.append([dist, coord])
		var idx = data.size() - 1
		while idx > 0:
			@warning_ignore("integer_division")
			var parent = (idx - 1) / 2
			if data[parent][0] > data[idx][0]:
				var tmp = data[parent]
				data[parent] = data[idx]
				data[idx] = tmp
				idx = parent
			else:
				break

	func pop() -> Array:
		if data.is_empty():
			return []
		var top = data[0]
		var last = data.pop_back()
		if not data.is_empty():
			data[0] = last
			var idx = 0
			while true:
				var left = 2 * idx + 1
				var right = 2 * idx + 2
				var smallest = idx
				if left < data.size() and data[left][0] < data[smallest][0]:
					smallest = left
				if right < data.size() and data[right][0] < data[smallest][0]:
					smallest = right
				if smallest != idx:
					var tmp = data[idx]
					data[idx] = data[smallest]
					data[smallest] = tmp
					idx = smallest
				else:
					break
		return top

	func is_empty() -> bool:
		return data.is_empty()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not game.in_dit_map_cooldown:
		dave_grid_position = Vector2i(floor(game.dave.global_position/96))
		if last_dave_grid_position != dave_grid_position:
			last_dave_grid_position = dave_grid_position
			game.tilemap_block.get_cell_tile_data(dave_grid_position) # is the tile cell under char foot
			refresh_distance_map()
			game.in_dit_map_cooldown = true
			game.get_node("Managers/Timer").start()


func refresh_distance_map():
	distance_map = []
	for i in range(game.map.map_used_rect.size.y):
		var t = []
		for j in range(game.map.map_used_rect.size.x):
			t.push_back(INF)
		distance_map.push_back(t)
	
	var x = dave_grid_position.x - game.map.map_used_rect.position.x
	var y = dave_grid_position.y - game.map.map_used_rect.position.y
	
	if x < 0 or game.map.map_used_rect.size.x - 1 < x \
		or y < 0 or game.map.map_used_rect.size.y - 1 < y:
		print("error: try expand out of map", x)
		return
	distance_map[y][x] = 0
	
	expand(Vector2i(x, y))


func expand(origin: Vector2i) -> void:
	var heap = MinHeap.new()
	heap.push(0.0, origin)

	var width: int = game.map.map_used_rect.size.x
	var height: int = game.map.map_used_rect.size.y
	
	while not heap.is_empty():
		var item = heap.pop()
		var cur_dist: float = item[0]
		var cur: Vector2i = item[1]

		if cur_dist > distance_map[cur.y][cur.x]:
			continue

		var left_standable: bool = is_standable(cur + Vector2i(-1, 0))
		var right_standable: bool = is_standable(cur + Vector2i(1, 0))
		var center_standable: bool = is_standable(cur)

		# 向左扩展
		if cur.x > 0 and is_accessible(cur + Vector2i(-1, 0)):
			var near_standable = center_standable or left_standable
			if near_standable:
				var new_dist
				if up_is_water(cur + Vector2i(-1, 0)):
					new_dist = cur_dist + 2.0
				else:
					new_dist = cur_dist + 3.0
					
				if new_dist < distance_map[cur.y][cur.x - 1]:
					distance_map[cur.y][cur.x - 1] = new_dist
					heap.push(new_dist, cur + Vector2i(-1, 0))
					#heap.push_back([new_dist, cur + Vector2i(-1, 0)])

		# 向右扩展
		if cur.x < width - 1 and is_accessible(cur + Vector2i(1, 0)):
			var near_standable = center_standable or right_standable
			if near_standable:
				var new_dist
				if up_is_water(cur + Vector2i(1, 0)):
					new_dist = cur_dist + 2.0
				else:
					new_dist = cur_dist + 3.0
				
				if new_dist < distance_map[cur.y][cur.x + 1]:
					distance_map[cur.y][cur.x + 1] = new_dist
					heap.push(new_dist, cur + Vector2i(1, 0))
					#heap.push_back([new_dist, cur + Vector2i(1, 0)])

		# 向上扩展
		if cur.y > 0 and is_accessible(cur + Vector2i(0, -1)):
			var new_dist
			if up_is_water(cur + Vector2i(0, -1)):
				new_dist = cur_dist + 2.0
			else:
				new_dist = cur_dist
			
			if new_dist < distance_map[cur.y - 1][cur.x]:
				distance_map[cur.y - 1][cur.x] = new_dist
				heap.push(new_dist, cur + Vector2i(0, -1))
				#heap.push_back([new_dist, cur + Vector2i(0, -1)])

		if cur.y < height - 1 and is_accessible(cur + Vector2i(0, 1)):
			var new_dist = cur_dist + 9
			if (cur.y > 0 and cur_dist == distance_map[cur.y - 1][cur.x]) or \
				cur.y == 0 or INF == distance_map[cur.y - 1][cur.x]:
				new_dist = cur_dist + 1.0
			elif game.tilemap_ladder.get_cell_tile_data(cur + game.map.map_used_rect.position) != null:
				new_dist = cur_dist + 1.0
			elif up_is_water(cur + Vector2i(0, 1)):
				new_dist = cur_dist + 2.0
			
			if new_dist < distance_map[cur.y + 1][cur.x]:
				distance_map[cur.y + 1][cur.x] = new_dist
				heap.push(new_dist, cur + Vector2i(0, 1))
				#heap.push_back([new_dist, cur + Vector2i(0, 1)])

func is_accessible(coords: Vector2i) -> bool:
	var tilemap_c = coords + game.map.map_used_rect.position
	var block_up1 = game.tilemap_block.get_cell_tile_data(tilemap_c - Vector2i(0, 1))
	var block_up2 = game.tilemap_block.get_cell_tile_data(tilemap_c - Vector2i(0, 2))
	if block_up1 == null and block_up2 == null:
		return true
	return false


func up_is_water(coords: Vector2i) -> bool:
	var tilemap_c = coords + game.map.map_used_rect.position + Vector2i(0, -1)
	var tiledata_water = game.tilemap_water.get_cell_tile_data(tilemap_c)
	if tiledata_water != null:
		return true
	return false


func is_standable(coords: Vector2i) -> bool:
	var tilemap_c = coords + game.map.map_used_rect.position
	var tiledata_block = game.tilemap_block.get_cell_tile_data(tilemap_c)
	var tiledata_ladder = game.tilemap_ladder.get_cell_tile_data(tilemap_c)
	var tiledata_water = game.tilemap_water.get_cell_tile_data(tilemap_c + Vector2i(0, -1))
	if tiledata_block == null and tiledata_ladder == null and tiledata_water == null:
		return false
	
	var block_up1 = game.tilemap_block.get_cell_tile_data(tilemap_c - Vector2i(0, 1))
	var block_up2 = game.tilemap_block.get_cell_tile_data(tilemap_c - Vector2i(0, 2))
	if block_up1 == null and block_up2 == null:
		return true
	return false
