extends StaticBody2D


@export var health: float

var flash_tween


func take_damage(value: float, type: GloableEnum.DamageType) -> void:
	health -= 1
	start_white_flash()
	
	if health <= 0:
		queue_free()


func start_white_flash():
	if flash_tween and flash_tween.is_valid():
		flash_tween.kill()
	
	modulate = Color(1.4, 1.4, 1.4)
	
	flash_tween = create_tween()
	flash_tween.tween_property(self, "modulate", Color(1, 1, 1), 0.3)
