extends Node2D


@onready var game = get_parent().get_parent().get_parent()


func _on_child_entered_tree(node: Node2D) -> void:
	var viewport_size = get_viewport_rect().size
	var dave: CharacterBody2D = game.get_node("EntitiesLayer/Dave")
	var left_top = - Vector2(
		viewport_size.x * 0.9 / 2,
		1080 * 0.6 / 2
	) + dave.position
	var right_bottom = Vector2(
		viewport_size.x * 0.9 / 2,
		0
	) + dave.position
	
	var x = randf_range(left_top.x, right_bottom.x)
	var y = randf_range(left_top.y, right_bottom.y)
	
	var sun_ui_container = game.get_node("UILayer/SunContainer")
	
	node.position = Vector2(x, y) - Vector2(0, 1080)
	node.modulate = Color(1, 1, 1, 0)
	var tween = create_tween()
	tween.tween_property(node, "position", Vector2(x, y), 6) \
		.set_trans(Tween.TRANS_SINE) \
		.set_ease(Tween.EASE_OUT)
	tween.parallel() \
		.tween_property(node, "modulate", Color(1,1,1,1), 0.2)
	tween.finished.connect(func():
		node.position = Vector2(x, y) \
			- game.dave.get_node("Camera2D").get_screen_center_position() \
			+ get_viewport_rect().size / 2
		node.reparent(sun_ui_container)	
		game.sun.collect_sun(node.sun_value)
	)
