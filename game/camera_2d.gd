extends Camera2D


@onready var game = get_parent().get_parent().get_parent()

var is_deploying = false
var tween: Tween
var base_position: Vector2
var mouse_position: Vector2


func _process(delta: float) -> void:
	if is_deploying:
		position.x += clamp(Input.get_axis("left", "right") * 3, -1, 1) * delta * 1000
		position.y += clamp(Input.get_axis("top", "bottom") * 3, -1, 1) * delta * 1000
		
		var dave_position = game.dave.position
		var view_size = get_viewport_rect().size
		position.x = clamp(
			position.x + dave_position.x,
			limit_left + view_size.x/2,
			limit_right - view_size.x/2
		) - dave_position.x
		position.y = clamp(
			position.y + dave_position.y,
			limit_top + view_size.y/2,
			limit_bottom - view_size.y/2
		) - dave_position.y
		
		position = (position - base_position).limit_length(92*7.8) + base_position


func _on_main_game_ui_predeploy_char(is_start: bool, _card_type: Global.PlantType) -> void:
	is_deploying = is_start
	if is_deploying:
		base_position = Vector2(48, 24) \
			+ game.way.dave_grid_position * 96.0 \
			- game.dave.position
		
		var dave_position = game.dave.position
		var view_size = get_viewport_rect().size
		var limit_position = Vector2(
			clamp(
				base_position.x + dave_position.x,
				min(dave_position.x, limit_left + view_size.x/2),
				max(dave_position.x, limit_right - view_size.x/2)
			) - dave_position.x,
			clamp(
				base_position.y + dave_position.y,
				min(dave_position.y, limit_top + view_size.y/2),
				max(dave_position.y, limit_bottom - view_size.y/2)
			) - dave_position.y
		)
		
		mouse_position = base_position - limit_position
		position = limit_position
		tween = create_tween()
		tween.tween_property(self, "position_smoothing_speed", 15, 0.8)
	else:
		position = Vector2.ZERO
		position_smoothing_speed = 5
