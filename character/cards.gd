extends Node



@export var char: PackedScene
@export var char_size: Vector2
@export var cost: float
@export var cooldown: float


func _ready() -> void:
	$Cost/Label.text = str(int(cost))
