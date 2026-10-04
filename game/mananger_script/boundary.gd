extends Node


@onready var game = get_parent().get_parent()


func init_boundary_manager() -> void:
	_set_boundaries_wall()
	_set_camera_limit()


func _set_boundaries_wall():
	game.get_node("WorldLayer/Boundary/Left").shape.distance = game.map.map_used_rect.position.x * 96
	game.get_node("WorldLayer/Boundary/Right").shape.distance = - (
		game.map.map_used_rect.position.x + game.map.map_used_rect.size.x
	) * 96
	game.get_node("WorldLayer/Boundary/Bottom").shape.distance = - 75 - (
		game.map.map_used_rect.position.y + game.map.map_used_rect.size.y
	) * 96


func _set_camera_limit():
	game.get_node("EntitiesLayer/Dave/Camera2D").limit_left = game.map.map_used_rect.position.x * 96
	game.get_node("EntitiesLayer/Dave/Camera2D").limit_right = (
		game.map.map_used_rect.position.x + game.map.map_used_rect.size.x
	) * 96
	game.get_node("EntitiesLayer/Dave/Camera2D").limit_bottom = 75 + (
		game.map.map_used_rect.position.y + game.map.map_used_rect.size.y
	) * 96
