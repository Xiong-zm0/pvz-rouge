extends Node2D


@onready var dave = $EntitiesLayer/Dave
@onready var camera_2d = $EntitiesLayer/Dave/Camera2D
@onready var tilemap_block: TileMapLayer = $WorldLayer/TileMap/Block
@onready var tilemap_water: TileMapLayer = $WorldLayer/TileMap/Water
@onready var tilemap_ladder: TileMapLayer = $WorldLayer/TileMap/Ladder

@onready var tide = $Managers/Tide
@onready var way = $Managers/Way
@onready var boundary = $Managers/Boundary
@onready var deploy = $Managers/Deploy
@onready var map = $Managers/Map
@onready var sun = $Managers/Sun
@onready var time = $Managers/Time

@onready var main_game_ui = $UILayer/MainGameUI
@onready var stop_menu = $UILayer/StopMenu

var in_dit_map_cooldown = false
var is_creating_char = false
var pause_stack = 0


func _ready() -> void:
	map.set_map()
	way.refresh_distance_map()
	boundary.init_boundary_manager()
	deploy.init_plant_manager()
	sun.init_sun_manager(50.0)


func _physics_process(_delta: float) -> void:
	pass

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


func _pause_game():
	pause_stack += 1
	
	$WorldLayer.process_mode = Node.PROCESS_MODE_DISABLED
	
	$EntitiesLayer.process_mode = Node.PROCESS_MODE_DISABLED
	
	$Managers/Tide.process_mode = Node.PROCESS_MODE_DISABLED
	$Managers/Way.process_mode = Node.PROCESS_MODE_DISABLED
	$Managers/Deploy.process_mode = Node.PROCESS_MODE_DISABLED
	$Managers/Sun.process_mode = Node.PROCESS_MODE_DISABLED
	$Managers/Time.process_mode = Node.PROCESS_MODE_DISABLED
	$Managers/Timer.process_mode = Node.PROCESS_MODE_DISABLED


func _continue_game():
	if pause_stack <= 1:
		pause_stack = 0
		
		$WorldLayer.process_mode = Node.PROCESS_MODE_INHERIT
		
		$EntitiesLayer.process_mode = Node.PROCESS_MODE_INHERIT
		
		$Managers/Tide.process_mode = Node.PROCESS_MODE_INHERIT
		$Managers/Way.process_mode = Node.PROCESS_MODE_INHERIT
		$Managers/Deploy.process_mode = Node.PROCESS_MODE_INHERIT
		$Managers/Sun.process_mode = Node.PROCESS_MODE_INHERIT
		$Managers/Time.process_mode = Node.PROCESS_MODE_INHERIT
		$Managers/Timer.process_mode = Node.PROCESS_MODE_INHERIT
	else:
		pause_stack -= 1


func _pause_game_deeply():
	%MouseTip.process_mode = Node.PROCESS_MODE_DISABLED
	%DeployRangeTip.process_mode = Node.PROCESS_MODE_DISABLED
	$EntitiesLayer/Dave/Camera2D.process_mode = Node.PROCESS_MODE_DISABLED


func _continue_game_deeply():
	%MouseTip.process_mode = Node.PROCESS_MODE_ALWAYS
	%DeployRangeTip.process_mode = Node.PROCESS_MODE_ALWAYS
	$EntitiesLayer/Dave/Camera2D.process_mode = Node.PROCESS_MODE_ALWAYS


func _on_timer_timeout() -> void:
	in_dit_map_cooldown = false


func _on_main_game_ui_pop_stop_menu() -> void:
	_pause_game()
	_pause_game_deeply()
	stop_menu.visible = true


func _on_stop_menu_continue_game() -> void:
	_continue_game()
	_continue_game_deeply()
	stop_menu.visible = false
