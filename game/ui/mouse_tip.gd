extends Node2D


@onready var tile_map = get_parent()

var is_deploying = false
var point_position = Vector2i(0, 0)
var char: PackedScene


func _process(delta: float) -> void:
	if is_deploying:
		point_position = (
			tile_map.get_local_mouse_position() / 16
		).floor()
		position = point_position * 16 + Vector2(8, 8)


func _on_main_game_ui_predeploy_char(is_start: bool, card_resource: Resource) -> void:
	is_deploying = is_start
	if is_deploying:
		visible = true
		var card_packedsence = card_resource.instantiate()
		char = card_packedsence.char
	else:
		visible = false
