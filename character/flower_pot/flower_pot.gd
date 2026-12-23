class_name FlowerPot
extends StaticBody2D


@export var health: float
@export var sun_value: float = 25

var flash_tween
var inner_plant


func take_damage(value: float, type: Global.DamageType) -> void:
	if inner_plant:
		print("transmit damage")
		inner_plant.take_damage(value, type)
	else:
		health -= 1
		start_white_flash()
		
		if health <= 0:
			queue_free()


func start_white_flash():
	if flash_tween and flash_tween.is_valid():
		flash_tween.kill()
	
	modulate = Color(1.4, 1.4, 1.4)
	
	flash_tween = create_tween()
	flash_tween.tween_property(self, "modulate", Color(1, 1, 1), 0.3)


func check_position_validity(point_position: Vector2i, plant_rect_map: Array[Array], game: Node2D) -> bool:
	var plant_cell = plant_rect_map[point_position.y][point_position.x]
	var plant_cell_bottom
	var tilemap_block_cell: TileData = game.tilemap_block.get_cell_tile_data(point_position + game.map.map_used_rect.position)
	var tilemap_water_cell: TileData = game.tilemap_water.get_cell_tile_data(point_position + game.map.map_used_rect.position)
	var tilemap_block_cell_bottom_dirt_type
	
	if point_position.y < len(plant_rect_map):
		plant_cell_bottom = plant_rect_map[point_position.y + 1][point_position.x]
		var tilemap_block_cell_bottom: TileData = game.tilemap_block.get_cell_tile_data(point_position + Vector2i(0, 1) + game.map.map_used_rect.position)
		if tilemap_block_cell_bottom:
			tilemap_block_cell_bottom_dirt_type = tilemap_block_cell_bottom.get_custom_data("dirt_type")
	
	if plant_cell["base"] != null or \
		plant_cell["root"] != null:
		print("has some entity")
		return false
		
	if tilemap_water_cell != null or \
		tilemap_block_cell != null:
		print("has some block")
		return false
	
	if tilemap_block_cell_bottom_dirt_type == null:
		print("without under support")
		return false
	
	return true


func set_in_entity_used_rect(point_position: Vector2i, plant_rect_map):
	plant_rect_map[point_position.y][point_position.x]["base"] = self
	print("set_in_entity_used_rect() (", point_position.y, ",", point_position.x, ") ", plant_rect_map[point_position.y][point_position.x])


func link_inner_plant(plant):
	inner_plant = plant
