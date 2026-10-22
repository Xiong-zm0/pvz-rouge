extends Node


@export var card_type: Global.PlantType


func _ready() -> void:
	$Cost/Label.text = str(int(Global.plant_data[card_type]["sun_value"]))
