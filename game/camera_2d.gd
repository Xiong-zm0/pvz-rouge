extends Camera2D


var is_deploying = false
var tween: Tween


func _process(delta: float) -> void:
	if is_deploying:
		offset.x += clamp(Input.get_axis("left", "right") * 3, -1, 1) * delta * 1000
		offset.y += clamp(Input.get_axis("top", "bottom") * 3, -1, 1) * delta * 1000
	

func _on_main_game_ui_predeploy_char(is_start: bool, _card_type: Global.PlantType) -> void:
	is_deploying = is_start
	if is_deploying:
		visible = true
		if tween and tween.is_running():
			tween.pause()
	else:
		visible = false
		tween = create_tween()
		tween.tween_property(self, "offset", Vector2.ZERO, 0.4) \
			.set_trans(Tween.TRANS_SINE) \
			.set_ease(Tween.EASE_IN_OUT)
