extends Node


@onready var game = get_parent().get_parent()


var entity_used_rect: Array[Array]
var is_deploying: bool = false
var card_resource: Resource


func set_plant():
	entity_used_rect = []
	for i in range(game.map.map_used_rect.size.y):
		var t = []
		for j in range(game.map.map_used_rect.size.x):
			t.push_back({
				"base": null,
				"wrap": null,
				"root": null,
				"lily": null,
			})
		entity_used_rect.push_back(t)


func _on_main_game_ui_deploy(destination: Vector2) -> void:
	if is_deploying:
		var entity = card_resource.instantiate().char.instantiate()
		if entity.check_position_validity(%MouseTip.point_position, entity_used_rect):
			print(true)
		
		print("\n\n", entity_used_rect[0])
		entity.position = %MouseTip.point_position * 96 + Vector2(48, 96 + 48 + 27)
		game.get_node("EntitiesLayer/Plants").add_child(entity)
		if destination.x < 0:
			entity.scale.x *= -1


func _on_main_game_ui_predeploy_char(is_start: bool, card_resource: Resource) -> void:
	self.is_deploying = is_start
	if is_start:
		self.card_resource = card_resource
