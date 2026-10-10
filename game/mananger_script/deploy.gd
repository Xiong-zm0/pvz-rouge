extends Node


@onready var game = get_parent().get_parent()


var entity_used_rect: Array[Array]
var is_deploying: bool = false
var card_resource: Resource
var invoked_cards: Array = []


func _physics_process(delta: float) -> void:
	for c in invoked_cards:
		c["elapsed_cooldown"] += delta
	game.main_game_ui.refresh_cards_cooldown(invoked_cards)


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
	print(invoked_cards)


func is_predeployable(card_type) -> bool:
	print(card_type, invoked_cards)
	for c in invoked_cards:
		if c["card"] == card_type:
			var target_cooldown = Global.plant_data[card_type]["cooldown"]
			var target_sun_value = Global.plant_data[card_type]["sun_value"]
			var elapsed_cooldown = c["elapsed_cooldown"]
			var total_sun = game.sun.sun_amount
			print(target_cooldown, elapsed_cooldown, target_sun_value, total_sun)
			return target_cooldown <= elapsed_cooldown and target_sun_value <= total_sun
	return false


func _on_main_game_ui_deploy(destination: Vector2) -> bool:
	if not is_deploying:
		return false
	var entity = card_resource.instantiate().char.instantiate()
	var point_position = %MouseTip.point_position - game.map.map_used_rect.position
	if not entity.check_position_validity(point_position, entity_used_rect, game):
		return false
	print(game.sun.sun_amount)
	if not game.sun.try_spend_sun(entity.sun_value):
		return false
	entity.set_in_entity_used_rect(point_position, entity_used_rect)
	entity.position = %MouseTip.point_position * 96 + Vector2i(48, 96 + 48 + 27)
	game.get_node("EntitiesLayer/Plants").add_child(entity)
	if destination.x < 0:
		entity.scale.x *= -1
		
	game.main_game_ui.cancel_deploying()
	return true


func _on_main_game_ui_predeploy_char(is_start: bool, card_resource: Resource) -> void:
	self.is_deploying = is_start
	if is_start:
		self.card_resource = card_resource
