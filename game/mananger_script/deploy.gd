extends Node


@onready var game = get_parent().get_parent()


var entity_used_rect: Array[Array]
var is_deploying: bool = false
var deploying_card_type: Global.PlantType
var invoked_cards: Array = []


func _physics_process(delta: float) -> void:
	for c in invoked_cards:
		c["elapsed_cooldown"] += delta
	game.main_game_ui.refresh_cards_status_tip(invoked_cards)


func init_plant_manager():
	entity_used_rect = []
	for i in range(game.map.map_used_rect.size.y):
		var t = []
		for j in range(game.map.map_used_rect.size.x):
			t.push_back({
				"base": null,
				"wrap": null,
				"root": null,
			})
		entity_used_rect.push_back(t)
	
	verify_invoked_cards([
		Global.PlantType.SUNFLOWER,
		Global.PlantType.FLOWER_POT,
		Global.PlantType.PEASHOOTER,
	])


func verify_invoked_cards(cards: Array[Global.PlantType]):
	invoked_cards = []
	for c in cards:
		invoked_cards.push_back({
			"card": c,
			"elapsed_cooldown": 0.0,
		})


func is_predeployable(card_type) -> bool:
	for c in invoked_cards:
		if c["card"] == card_type:
			var target_cooldown = Global.plant_data[card_type]["cooldown"]
			var target_sun_value = Global.plant_data[card_type]["sun_value"]
			var elapsed_cooldown = c["elapsed_cooldown"]
			var total_sun = game.sun.sun_amount
			return target_cooldown <= elapsed_cooldown and target_sun_value <= total_sun
	return false


func _on_main_game_ui_deploy(destination: Vector2) -> bool:
	if not is_deploying:
		return false
	var char_path: String = Global.plant_data[deploying_card_type]["char_path"]
	var entity = load(char_path).instantiate()
	var point_position = %MouseTip.point_position - game.map.map_used_rect.position
	var distance: Vector2i = game.way.dave_grid_position - %MouseTip.point_position - Vector2i(0, 1)
	if not distance.length() < 7.9:
		return false
	if not entity.check_position_validity(point_position, entity_used_rect, game):
		return false
	if not game.sun.try_spend_sun(entity.sun_value):
		return false
	entity.set_in_entity_used_rect(point_position, entity_used_rect)
	entity.position = %MouseTip.point_position * 96 + Vector2i(48, 96 + 48 + 27)
	game.get_node("EntitiesLayer/Plants").add_child(entity)
	if destination.x < 0:
		entity.scale.x *= -1
	
	game.main_game_ui.cancel_deploying()
	for card in invoked_cards:
		if card["card"] == deploying_card_type:
			card["elapsed_cooldown"] = 0
			break
	
	game.main_game_ui.refresh_cards_status_tip(invoked_cards)
	game._continue_game()
	return true


func _on_main_game_ui_predeploy_char(is_start: bool, card_type: Global.PlantType) -> void:
	self.is_deploying = is_start
	if is_start:
		game._pause_game()
		deploying_card_type = card_type
	else:
		game._continue_game()
