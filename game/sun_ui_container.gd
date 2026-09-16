extends Node2D


@onready var game = get_parent().get_parent()


func _on_child_entered_tree(node: Node2D) -> void:
	var tween = create_tween()
	var target_rect: Rect2 = game.main_game_ui.get_sun_tip_global_rect()
	var target_position = target_rect.position + target_rect.size / 2
	tween.tween_property(node, "position", target_position, 0.6) \
		.set_trans(Tween.TRANS_SINE) \
		.set_ease(Tween.EASE_OUT)
	tween.parallel() \
		.tween_property(node, "modulate", Color(1,1,1,0), 0.2) \
		.set_delay(0.4)
	tween.finished.connect(func(): node.queue_free())
