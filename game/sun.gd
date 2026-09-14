extends Node


signal sun_amount_changed(sun_amount)


@onready var game = get_parent().get_parent()


var sun_amount = 0.0


func set_sun(amount: float):
	sun_amount = amount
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
