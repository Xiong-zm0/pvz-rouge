extends Node2D


@onready var game = get_parent().get_parent().get_parent()


func _on_child_entered_tree(node: Node2D) -> void:
	var x = randf_range(-48, 48)
	var y = randf_range(-12, 12)
	
	var sun_ui_container = game.get_node("UILayer/SunContainer")
	var start_position = node.position
	
	node.modulate = Color(1, 1, 1, 0)
	var tween = create_tween()
	tween.tween_property(node, "position:y", start_position.y - 80, 0.3) \
		.set_trans(Tween.TRANS_QUAD) \
		.set_ease(Tween.EASE_OUT)
	tween.parallel() \
		.tween_property(node, "position:x", start_position.x + x/2, 0.3)
	tween.parallel() \
		.tween_property(node, "modulate", Color(1,1,1,1), 0.2)
	tween.parallel() \
		.tween_property(node, "position:y", start_position.y + y, 0.3) \
		.set_trans(Tween.TRANS_QUAD) \
		.set_ease(Tween.EASE_IN_OUT) \
		.set_delay(0.3)
	tween.parallel() \
		.tween_property(node, "position:x", start_position.x + x, 0.3) \
		.set_delay(0.3)
	tween.parallel() \
		.tween_property(node, "position:x", start_position.x + x, 0.3) \
		.set_delay(1.2)
	tween.finished.connect(func():
		node.position = start_position + Vector2(x, y) \
			- game.dave.get_node("Camera2D").get_screen_center_position() \
			+ get_viewport_rect().size / 2
		node.reparent(sun_ui_container)	
		game.sun.collect_sun(node.sun_value)
	)
