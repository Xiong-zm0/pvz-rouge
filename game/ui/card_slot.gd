extends PanelContainer


@onready var button: Button = $Button
@export var card_path: PackedScene
var card: Control
var plantable: bool = false


func refresh_status_tip(rate: float, sun_enough: bool):
	plantable = rate >= 1
	%CooldownTip.position.y = -rate * %CooldownTip.size.y
	if plantable and sun_enough:
		%UnplantableTip.visible = false
	else:
		%UnplantableTip.visible = true


func _ready() -> void:
	if card_path != null:
		card = card_path.instantiate()
		$MarginContainer.add_child(card)
	else:
		$MarginContainer/Tips.visible = false


func _on_button_toggled(toggled_on: bool) -> void:
	if card != null and plantable:
		if toggled_on:
			card.modulate = Color(0.431, 0.431, 0.431)
		else:
			card.modulate = Color(1,1,1)
