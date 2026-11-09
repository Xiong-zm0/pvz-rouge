extends CharacterBody2D


@export var health: float

const SPEED_MAX = 400.0
const JUMP_RUSH = 650
const ACCELERATION = 2400.0
const FRICTION = 750.0
const JUMP_COUNT_MAX = 2
const JUMP_VELOCITY = -750.0

var jump_count = 0
var circle_count = 0
var fast_rotate_rate = 1
var target_rotation
var depth_can_burst_out = false

func _physics_process(_delta: float) -> void:
	var delta = 1 / 60.0
	var on_ladder = false
	var foot_in_water = false
	
	for body in $FootArea.get_overlapping_bodies():
		if body.name == "Ladder":
			on_ladder = true
		elif body.name == "Water":
			foot_in_water = true
	
	if $BodyArea.has_overlapping_bodies():
		depth_can_burst_out = true
		jump_count = min(jump_count, 1)
	
	var direction = clamp(Input.get_axis("left", "right") * 3, -1, 1)
	if direction:
		var target_x = direction * SPEED_MAX
		velocity.x = move_toward(velocity.x, target_x, ACCELERATION * delta)
		$Sprite2D.flip_h = direction < 0
		target_rotation = 0.2 * direction + 2 * PI * circle_count
	else:
		velocity.x = move_toward(velocity.x, 0.0, FRICTION * delta)
		target_rotation = 0 + 2 * PI * circle_count

	if Input.is_action_just_pressed("jump") and \
		jump_count < JUMP_COUNT_MAX and \
		not $BodyArea.has_overlapping_bodies():
			jump_count += 1
			if jump_count == 2:
				circle_count += sign(direction)
				velocity.y = JUMP_VELOCITY * 0.75
				velocity.x += JUMP_RUSH * sign(direction)
			else:
				velocity.y = JUMP_VELOCITY
	elif on_ladder and Input.is_action_pressed("jump"):
		velocity.y = move_toward(velocity.y, -400, 300 * delta * 60)
	elif depth_can_burst_out and Input.is_action_pressed("jump"):
		velocity.y = move_toward(velocity.y, -300, 100 * delta * 60)
		depth_can_burst_out = foot_in_water
	elif is_on_floor():
		velocity.y -= abs(velocity.x) * 0.8
		jump_count = 0
	else:
		if velocity.y > 0:
			velocity += get_gravity() * delta * 2
		else:
			velocity += get_gravity() * delta
	
	if $BodyArea.has_overlapping_bodies():
		velocity += get_gravity() * delta
		velocity *= 0.8

	$Sprite2D.rotation += (target_rotation - $Sprite2D.rotation) * 8 * delta

	move_and_slide()

func take_damage(value: float, _type: Global.DamageType) -> void:
	health -= value
	rotate(0.25 * 2 * PI)
	if health <= 0:
		queue_free()
