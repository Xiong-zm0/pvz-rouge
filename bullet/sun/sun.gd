extends Node2D


@export var sun_value: float = 25.0


func _ready() -> void:
	$AnimationPlayer.play("shine")
