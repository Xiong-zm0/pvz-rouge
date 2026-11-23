extends TileMapLayer


@onready var game = get_parent().get_parent().get_parent()
@onready var tile_map = get_parent()

var is_deploying = false


func _process(_delta: float) -> void:
	if is_deploying:
		var camera: Camera2D = game.camera_2d
		var viewport_size = get_viewport_rect().size
		var top_left = camera.global_position + camera.offset - viewport_size * camera.zoom
		var buttom_right = camera.global_position + camera.offset + viewport_size * camera.zoom
		top_left = local_to_map(to_local(top_left)) - Vector2i(1, 1)
		buttom_right = local_to_map(to_local(buttom_right)) + Vector2i(2, 2)
		
		var central: Vector2i = game.way.dave_grid_position
		
		for i in range(top_left.y, buttom_right.y):
			for j in range(top_left.x, buttom_right.x):
				if (j - central.x)**2.0 + (i+1 - central.y)**2.0 <= 7.9 ** 2.0:
					set_cell(Vector2i(j, i))
				else:
					set_cell(Vector2i(j, i), 0, Vector2i.ZERO)


func _on_main_game_ui_predeploy_char(is_start: bool, _card_type: Global.PlantType) -> void:
	is_deploying = is_start
	if is_deploying:
		visible = true
	else:
		visible = false
