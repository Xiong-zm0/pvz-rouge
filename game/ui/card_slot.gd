extends PanelContainer


@onready var button: Button = $Button
@export var card_path: PackedScene
var card: Control


func _ready() -> void:
	if card_path != null:
		card = card_path.instantiate()
		$MarginContainer.add_child(card)


func _on_button_toggled(toggled_on: bool) -> void:
	if card != null:
		if toggled_on:
			card.modulate = Color(0.431, 0.431, 0.431)
		else:
			card.modulate = Color(1,1,1)
