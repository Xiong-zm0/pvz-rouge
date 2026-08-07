extends Area2D


@export var flip_h = false
@export var crush_x: float = 360


var triggered := false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if flip_h:
		position.x -= 800 * delta
	else:
		position.x += 800 * delta

func _on_body_entered(body: Node2D) -> void:
	if triggered:
		return
	else:
		triggered = true
	
	if body.is_in_group("zombie"):
		if body.has_method("take_damage"):
			body.take_damage(1, GloableEnum.DamageType.PHYSICAL)
		if body.has_method("take_crush"):
			if flip_h:
				body.take_crush(Vector2(-crush_x, 0))
			else:
				body.take_crush(Vector2(crush_x, 0))
	$GPUParticles2D.emitting = true
	$Sprite2D.self_modulate = Color(0.0, 0.0, 0.0, 0.0)


func _on_gpu_particles_2d_finished() -> void:
	queue_free()
