extends Node2D


var last_viewport_rect_size = Vector2(1920.0, 1080.0)


func _ready() -> void:
	_on_window_resized()
	get_viewport().size_changed.connect(_on_window_resized)


func _on_window_resized():
	var viewport_rect_size = get_viewport_rect().size
	var sc: float = minf(viewport_rect_size.x / 1920.0, viewport_rect_size.y / 1080.0)
	
	$FarParallax2D/Control.size = viewport_rect_size
	
	$Parallax2D2.scroll_offset.x += (
		viewport_rect_size.x -
		last_viewport_rect_size.x
	) / 2 * 0.95
	$Parallax2D2.repeat_times = viewport_rect_size.x / (2304.0) * 2
	$Parallax2D2/Control.size.y = viewport_rect_size.y
	
	last_viewport_rect_size = viewport_rect_size
