extends Node2D


@onready var dave = $EntitiesLayer/Dave
@onready var tilemap_block: TileMapLayer = $WorldLayer/TileMap/Block
@onready var tilemap_water: TileMapLayer = $WorldLayer/TileMap/Water
@onready var tilemap_ladder: TileMapLayer = $WorldLayer/TileMap/Ladder

@onready var tide = $Managers/Tide
@onready var way = $Managers/Way
@onready var boundary = $Managers/Boundary
@onready var plant = $Managers/Plant
@onready var map = $Managers/Map

var in_dit_map_cooldown = false
var is_creating_char = false
var token = 0.0

var last_dave_grid_position = Vector2i(0, 0)
var dave_grid_position = Vector2i(0, 0)


func _ready() -> void:
	map.set_map()
	way.refresh_distance_map()
	boundary.set_boundary()


func _physics_process(_delta: float) -> void:
	if not in_dit_map_cooldown:
		dave_grid_position = Vector2i(floor(dave.global_position/96))
		if (last_dave_grid_position != dave_grid_position):
			last_dave_grid_position = dave_grid_position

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
