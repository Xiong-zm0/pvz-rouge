extends Node2D


@onready var game = get_parent().get_parent()


var map_used_rect: Rect2i


func _ready() -> void:
	pass # Replace with function body.


func _process(delta: float) -> void:
	pass


func set_map():
	map_used_rect = get_map_used_rect()


func get_map_used_rect() -> Rect2i:
	var min_x = INF
	var min_y = INF
	var max_x = -INF
	var max_y = -INF
	
	print(game, game.tilemap_block)
	for layer in [game.tilemap_block, game.tilemap_ladder, game.tilemap_water]:
		var rect: Rect2i = layer.get_used_rect()
		if (rect.size.x <= 0 or rect.size.y <= 0):
			continue
		
		var end_pos = rect.position + rect.size
		min_x = min(min_x, rect.position.x)
		min_y = min(min_y, rect.position.y)
		max_x = maxi(max_x, end_pos.x)
		max_y = maxi(max_y, end_pos.y)
	return Rect2i(min_x, min_y, max_x - min_x, max_y - min_y)
