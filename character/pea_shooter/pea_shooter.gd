class_name PeaShooter
extends StaticBody2D


@export var health: float
@export var sun_value: float = 100

var bullet_scene = preload("res://bullet/green_pea/green_pea.tscn")
var bullets_container
var out_cool_time = true
var flash_tween
var support


func _ready() -> void:
	$AnimationPlayer.play("Idle")
	bullets_container = get_parent().get_parent().get_node("BulletsContainer")


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if $RayCast2D.is_colliding() and out_cool_time:
		shoot()
		out_cool_time = false
		$Timer.start()
		$AnimationPlayer.play("Shoot")
	else:
		$AnimationPlayer.play("Idle")


func shoot():
	var bullet = bullet_scene.instantiate()
	bullet.flip_h = sign(scale.x) == -1
	bullets_container.add_child(bullet)
	bullet.global_position = $Head/Muzzle.global_position
	bullet.global_rotation = global_rotation


func take_damage(value: float, type: Global.DamageType) -> void:
	health -= 1
	start_white_flash()
	
	if health <= 0:
		if support:
			support.link_inner_plant(null)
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
		(plant_cell["root"] != null and not plant_cell["root"] is LilyPad):
		print("has some entity")
		return false
		
	if tilemap_water_cell != null or \
		tilemap_block_cell != null:
		print("has some block")
		return false
	
	if (plant_cell["root"] == null or not plant_cell["root"] is LilyPad) and \
		(plant_cell_bottom["base"] == null or not plant_cell_bottom["base"] is FlowerPot) and \
		(tilemap_block_cell_bottom_dirt_type == null or tilemap_block_cell_bottom_dirt_type not in ["dirt"]):
		print("without under support")
		return false
	
	return true


func set_in_entity_used_rect(point_position: Vector2i, plant_rect_map):
	plant_rect_map[point_position.y][point_position.x]["base"] = self
	var bottom_block = plant_rect_map.get(point_position.y+1).get(point_position.x)
	if bottom_block["base"] and bottom_block["base"].get_script().get_global_name() == "FlowerPot":
		support = bottom_block["base"]
	elif false:
		pass # waiting for lily_pad
	if support:
		print("setted support \n")
		support.link_inner_plant(self)
	print("set_in_entity_used_rect() (", point_position.y, ",", point_position.x, ") ", plant_rect_map[point_position.y][point_position.x])


func _on_timer_timeout() -> void:
	out_cool_time = true
