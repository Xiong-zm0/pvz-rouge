extends Node2D


@onready var game = get_parent().get_parent().get_parent()


func _on_child_entered_tree(node: Node2D) -> void:
	var x = randf_range(-48, 48)
	var y = randf_range(-12, 12)
	
	var sun_ui_container = game.get_node("UILayer/SunContainer")
	
	node.modulate = Color(1, 1, 1, 0)
	var tween = create_tween()
	tween.tween_property(node, "position", node.position + Vector2(x, y), 0.6) \
		.set_trans(Tween.TRANS_SINE) \
		.set_ease(Tween.EASE_OUT)
	tween.parallel() \
		.tween_property(node, "modulate", Color(1,1,1,1), 0.2)
	tween.finished.connect(func():
		node.position = node.position + Vector2(x, y) \
			- game.dave.get_node("Camera2D").get_screen_center_position() \
			+ get_viewport_rect().size / 2
		node.reparent(sun_ui_container)	
		game.sun.collect_sun(node.sun_value)
	)
