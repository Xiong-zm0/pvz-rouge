extends Camera2D


@onready var game = get_parent().get_parent().get_parent()

var is_deploying = false
var tween: Tween
var base_offset: Vector2
var mouse_offset: Vector2


func _process(delta: float) -> void:
	if is_deploying:
		offset.x += clamp(Input.get_axis("left", "right") * 3, -1, 1) * delta * 1000
		offset.y += clamp(Input.get_axis("top", "bottom") * 3, -1, 1) * delta * 1000
		
		var dave_position = game.dave.position
		var view_size = get_viewport_rect().size
		offset.x = clamp(
			offset.x + dave_position.x,
			min(dave_position.x, limit_left + view_size.x/2),
			max(dave_position.x, limit_right - view_size.x/2)
		) - dave_position.x
		offset.y = clamp(
			offset.y + dave_position.y,
			min(dave_position.y, limit_top + view_size.y/2),
			max(dave_position.y, limit_bottom - view_size.y/2)
		) - dave_position.y


func _on_main_game_ui_predeploy_char(is_start: bool, _card_type: Global.PlantType) -> void:
	is_deploying = is_start
	if is_deploying:
		visible = true
		tween = create_tween()
		base_offset = Vector2(48, 24) \
			+ game.way.dave_grid_position * 96.0 \
			- game.dave.position
		
		var dave_position = game.dave.position
		var view_size = get_viewport_rect().size
		var limit_offset = Vector2(
			clamp(
				base_offset.x + dave_position.x,
				min(dave_position.x, limit_left + view_size.x/2),
				max(dave_position.x, limit_right - view_size.x/2)
			) - dave_position.x,
			clamp(
				base_offset.y + dave_position.y,
				min(dave_position.y, limit_top + view_size.y/2),
				max(dave_position.y, limit_bottom - view_size.y/2)
			) - dave_position.y
		)
		
		mouse_offset = base_offset - limit_offset
		tween.tween_property(self, "offset", limit_offset, 0.2) \
			.set_trans(Tween.TRANS_SINE) \
			.set_ease(Tween.EASE_IN_OUT)
	else:
		visible = false
		tween = create_tween()
		tween.tween_property(self, "offset", Vector2.ZERO, 0.2) \
			.set_trans(Tween.TRANS_SINE) \
			.set_ease(Tween.EASE_IN_OUT)
