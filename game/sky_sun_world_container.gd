extends Node2D


@onready var game = get_parent().get_parent().get_parent()


func _on_child_entered_tree(node: Node2D) -> void:
	var viewport_size = get_viewport_rect().size
	var dave: CharacterBody2D = game.get_node("EntitiesLayer/Dave")
	var left_top = - Vector2(
		viewport_size.x * 0.9 / 2,
		viewport_size.y * 0.9 / 2
	) + dave.position
	var right_buttom = Vector2(
		viewport_size.x * 0.9 / 2,
		0
	) + dave.position
	
	node.position = right_buttom
	var tween = create_tween()
