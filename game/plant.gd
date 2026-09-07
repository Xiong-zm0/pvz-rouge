extends Node2D


@onready var game = get_parent().get_parent()


var plant_used_rect: Array[Array]


func set_plant():
	plant_used_rect = []
	for i in range(game.map.map_used_rect.size.y):
		var t = []
		for j in range(game.map.map_used_rect.size.x):
			t.push_back({
				"base": null,
				"wrap": null,
				"root": null,
				"lily": null,
			})
		plant_used_rect.push_back(t)


func _is_plantable(coordinate: Vector2i, char: Node2D) -> bool:
	coordinate = coordinate - game.map.map_used_rect.position
	print(coordinate, char)
	if plant_used_rect[coordinate.y][coordinate.x]["lily"] == null:
		return false
	
	if coordinate.y >= len(plant_used_rect):
		return false
	
	return false


func _on_main_game_ui_deploy(destination: Vector2) -> void:
	if %MouseTip.is_deploying:
		var plant = %MouseTip.char.instantiate()
		if _is_plantable(%MouseTip.point_position, plant):
			print(true)
		plant.position = %MouseTip.point_position * 96 + Vector2(48, 96 + 48 + 27)
		game.get_node("EntitiesLayer/Plants").add_child(plant)
		if destination.x < 0:
			plant.scale.x *= -1
