extends Node2D


@onready var dave = $EntitiesLayer/Dave
@onready var tilemap_block: TileMapLayer = $WorldLayer/TileMap/Block
@onready var tilemap_water: TileMapLayer = $WorldLayer/TileMap/Water
@onready var tilemap_ladder: TileMapLayer = $WorldLayer/TileMap/Ladder


@export var zombie_tide = [
	Tide.new(0, 0, 10.0, []),
	Tide.new(10.0, 10.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
]


var distance_map: Array[Array]
var in_dit_map_cooldown = false
var map_used_rect: Rect2i
var is_creating_char = false
var token = 0.0
var tide: Tide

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


class Tide:
	var token: float
	var min_keep_token: float
	var max_time: float
	var available_zombie: Array[Dictionary] = []
	
	func _init(token: float, min_keep_token: float, max_time: float, available_zombie: Array[Dictionary]) -> void:
		self.token = token
		self.min_keep_token = min_keep_token
		self.max_time = max_time
		self.available_zombie = available_zombie


func _ready() -> void:
	map_used_rect = get_map_used_rect()
	set_boundaries()
	set_camera_limit()
	
	tide = zombie_tide.pop_front()
	set_tide()
	
	refresh_distance_map()


func set_boundaries():
	$WorldLayer/Boundry/Left.shape.distance = map_used_rect.position.x * 96
	$WorldLayer/Boundry/Right.shape.distance = - (
		map_used_rect.position.x + map_used_rect.size.x
	) * 96
	$WorldLayer/Boundry/Buttom.shape.distance = - 75 - (
		map_used_rect.position.y + map_used_rect.size.y
	) * 96


func set_camera_limit():
	$EntitiesLayer/Dave/Camera2D.limit_left = map_used_rect.position.x * 96
	$EntitiesLayer/Dave/Camera2D.limit_right = (
		map_used_rect.position.x + map_used_rect.size.x
	) * 96
	$EntitiesLayer/Dave/Camera2D.limit_bottom = 75 + (
		map_used_rect.position.y + map_used_rect.size.y
	) * 96

func set_tide():
	token += tide.token
	
	var t_w = 0.0
	for type in tide.available_zombie:
		t_w += type.weight
	
	while token > 0:
		var r = randf() * t_w
		for type in tide.available_zombie:
			r -= type.weight
			if r < 0:
				token -= Gloable.char_data[type.zombie]["token"]
				var zombie = load(Gloable.char_data[type.zombie]["char_path"])
				zombie = zombie.instantiate()
				zombie.position = $WorldLayer/SpawnPoint/Land2.position
				$EntitiesLayer/Zombies.add_child(zombie)
				print(zombie)
				break
	
	$Managers/SpawnTimer.start(tide.max_time)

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
	
	expand(Vector2i(x, y))


func expand(origin: Vector2i) -> void:
	var heap = MinHeap.new()
	heap.push(0.0, origin)

	var width: int = map_used_rect.size.x
	var height: int = map_used_rect.size.y
	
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
			elif tilemap_ladder.get_cell_tile_data(cur + map_used_rect.position) != null:
				new_dist = cur_dist + 1.0
			elif up_is_water(cur + Vector2i(0, 1)):
				new_dist = cur_dist + 2.0
			
			if new_dist < distance_map[cur.y + 1][cur.x]:
				distance_map[cur.y + 1][cur.x] = new_dist
				heap.push(new_dist, cur + Vector2i(0, 1))
				#heap.push_back([new_dist, cur + Vector2i(0, 1)])

func is_accessible(coords: Vector2i) -> bool:
	var tilemap_c = coords + map_used_rect.position
	var block_up1 = tilemap_block.get_cell_tile_data(tilemap_c - Vector2i(0, 1))
	var block_up2 = tilemap_block.get_cell_tile_data(tilemap_c - Vector2i(0, 2))
	if block_up1 == null and block_up2 == null:
		return true
	return false


func up_is_water(coords: Vector2i) -> bool:
	var tilemap_c = coords + map_used_rect.position + Vector2i(0, -1)
	var tiledata_water = tilemap_water.get_cell_tile_data(tilemap_c)
	if tiledata_water != null:
		return true
	return false


func is_standable(coords: Vector2i) -> bool:
	var tilemap_c = coords + map_used_rect.position
	var tiledata_block = tilemap_block.get_cell_tile_data(tilemap_c)
	var tiledata_ladder = tilemap_ladder.get_cell_tile_data(tilemap_c)
	var tiledata_water = tilemap_water.get_cell_tile_data(tilemap_c + Vector2i(0, -1))
	if tiledata_block == null and tiledata_ladder == null and tiledata_water == null:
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
		if (rect.size.x <= 0 or rect.size.y <= 0):
			continue
		
		var end_pos = rect.position + rect.size
		min_x = min(min_x, rect.position.x)
		min_y = min(min_y, rect.position.y)
		max_x = maxi(max_x, end_pos.x)
		max_y = maxi(max_y, end_pos.y)
	return Rect2i(min_x, min_y, max_x - min_x, max_y - min_y)


func _physics_process(_delta: float) -> void:
	if not in_dit_map_cooldown:
		dave_grid_position = Vector2i(floor(dave.global_position/96))
		if (last_dave_grid_position != dave_grid_position):
			tilemap_block.get_cell_tile_data(dave_grid_position) # is the tile cell under char foot
			last_dave_grid_position = dave_grid_position
			refresh_distance_map()
			in_dit_map_cooldown = true
			$Managers/Timer.start()
	
	#if Input.is_action_just_pressed("ui_accept"):
		#print(dave_grid_position)
		#var output := ""
		#for i in distance_map:
			#for j in i:
				#if j == INF:
					#output += "  <>"
				#else:
					#output += "%4d" % j
			#output += "\n"
		#print(output)
		
		#for i in range(map_used_rect.size.y):
			#output += "%3d" % i + " |"
			#for j in range(map_used_rect.size.x):
				#if tilemap_water.get_cell_tile_data(Vector2i(j, i) + map_used_rect.position) == null:
					#output += " 0"
				#else:
					#output += " 1"
			#output += "\n"
		#print(output)
		#var t_c = Vector2i(20, 5)
		#print(t_c + map_used_rect.position)
		#print(tilemap_water.get_cell_tile_data(t_c + map_used_rect.position) == null)
		#print("\n\n")


func _on_timer_timeout() -> void:
	in_dit_map_cooldown = false


func _on_main_game_ui_deploy(destination: Vector2) -> void:
	if %MouseTip.is_deploying:
		var plant = %MouseTip.char.instantiate()
		plant.position = %MouseTip.point_position * 96 + Vector2(48, 96 + 48 + 27)
		$EntitiesLayer/Plants.add_child(plant)
		if destination.x < 0:
			plant.scale.x *= -1


func _on_spawn_timer_timeout() -> void:
	print("tide end")
	tide = zombie_tide.pop_front()
	if tide:
		set_tide()
	else:
		print("game ending step")
