extends Node


signal sun_amount_changed(sun_amount)


@onready var game = get_parent().get_parent()


var sun_amount = 0.0


func updata_sky_sun() -> bool:
	if game.time.time > 6 and game.time.time < 18:
		$Timer.start()
		return true
	else:
		$Timer.stop()
		return false


func set_sun(amount: float):
	sun_amount = amount
	updata_sky_sun()
	sun_amount_changed.emit(sun_amount)


func try_spend_sun(amount: float) -> bool:
	if amount > sun_amount:
		return false
	else:
		sun_amount -= amount
		sun_amount_changed.emit(sun_amount)
		return true


func collect_sun(amount: float):
	sun_amount += amount
	sun_amount_changed.emit(sun_amount)


func _on_timer_timeout() -> void:
	var sun = load("res://bullet/sun/sun.tscn").instantiate()
	sun.position = Vector2(1920, 1080)/2
	game.get_node("WorldLayer/SunContainer/SkySun").add_child(sun)
	collect_sun(50)
