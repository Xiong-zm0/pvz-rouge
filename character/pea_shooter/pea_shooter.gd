extends StaticBody2D


@export var health: float

var bullet_scene = preload("res://bullet/green_pea.tscn")
var bullets_container
var out_cool_time = true
var flash_tween


func _ready() -> void:
	bullets_container = get_parent().get_parent().get_node("BulletsContainer")


func _physics_process(_delta: float) -> void:
	if $RayCast2D.is_colliding() and out_cool_time:
		shoot()
		out_cool_time = false
		$Timer.start()


func shoot():
	var bullet = bullet_scene.instantiate()
	bullet.flip_h = sign(scale.x) == -1
	bullets_container.add_child(bullet)
	bullet.global_position = $Muzzle.global_position
	bullet.global_rotation = global_rotation


func take_damage(value: float, type: Gloable.DamageType) -> void:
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


func check_position_validity(position, map) -> bool:
	map[0][0] = "a"
	print(map[0])
	return false


func _on_timer_timeout() -> void:
	out_cool_time = true
