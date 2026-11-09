extends CharacterBody2D


@export var health: float

@onready var game = get_parent().get_parent().get_parent()

const ACCELERATION = 1000.0
const FRICTION = 750.0
const TILE_SIZE = 96
var SPEED_MAX = 140.0 - randf() * 15
var JUMP_MAX = 600 - randf() * 10

var need_as_ladder: bool = false
var might_on_head: bool = false
var target_damage_obj: Node2D
var depth_can_burst_out = false
var flash_tween

func _physics_process(_delta: float) -> void:
	var delta = 1 / 60.0
	var body_in_water = $BodyArea.has_overlapping_bodies()
	var on_ladder = false
	var foot_in_water
	
	for body in $FootWaterArea.get_overlapping_bodies():
		if body.name == "Ladder":
			on_ladder = true
		elif body.name == "Water":
			foot_in_water = true
	
	if not foot_in_water:
		depth_can_burst_out = false
	elif $BodyArea.has_overlapping_bodies():
		depth_can_burst_out = true
	
	if is_on_floor():
		velocity.y -= min(abs(velocity.x) * 1.6, 256)
	else:
		velocity += get_gravity() * delta
	
	$Head.rotation = move_toward($Head.rotation, 0, 0.02)
	$Body.rotation = move_toward($Body.rotation, 0, 0.02)

	var direction = find_way()
	if direction:
		var target_x = direction.x * SPEED_MAX
		velocity.x = move_toward(velocity.x, target_x, ACCELERATION * delta)
		if direction.x < -0.5 or direction.x > 0.5:
			if direction.x < 0:
				$Head.flip_h = true
				$Body.flip_h = true
				$DamageArea.scale.x = -1
			else:
				$Head.flip_h = false
				$Body.flip_h = false
				$DamageArea.scale.x = 1
		
		if direction.y < 0:
			if foot_in_water:
				if not body_in_water and direction.x == 0:
					if depth_can_burst_out:
						velocity.y = direction.y * JUMP_MAX * 0.75
				else:
					var target_y = direction.y * SPEED_MAX
					velocity.y = move_toward(velocity.y, target_y, ACCELERATION * delta * 60)
			elif direction.x == 0:
				var some_under_foot = on_ladder or $FootArea.has_overlapping_bodies()
				var some_on_shoulder = $ShoulderArea.has_overlapping_bodies()
				
				if some_on_shoulder:
					might_on_head = true
					$Timer.start(0.7)
					
				if some_under_foot and velocity.y >= 0:
					if might_on_head and need_as_ladder:
						velocity.y = direction.y * JUMP_MAX * 0.5
					else:
						velocity.y = direction.y * JUMP_MAX
				elif is_on_floor():
					if might_on_head and need_as_ladder:
						velocity.y = direction.y * JUMP_MAX * 0.5 + randf() * 10
					else:
						velocity.y = direction.y * JUMP_MAX
		elif body_in_water:
			if direction.y == 0:
				velocity.y = 0
	else:
		if game.dave.position.x < position.x:
			$Head.flip_h = true
			$Body.flip_h = true
			$DamageArea.scale.x = -1
		else:
			$Head.flip_h = false
			$Body.flip_h = false
			$DamageArea.scale.x = 1
		velocity.x = move_toward(velocity.x, 0.0, FRICTION * delta)
	
	if body_in_water:
		velocity *= 0.8
	
	move_and_slide()

func find_way() -> Vector2:
	
	var grid_position = Vector2i(floor(global_position/TILE_SIZE))
	#if (position - game.dave.position).distance_squared_to(Vector2(0, 0)) < 6400:
	if target_damage_obj != null:
		return Vector2(0, 0)
	
	var x = grid_position.x - game.map.map_used_rect.position.x
	var y = grid_position.y - game.map.map_used_rect.position.y
	if x < 0 or game.map.map_used_rect.size.x - 1 < x \
		or y < 0 or game.map.map_used_rect.size.y - 1 < y:
		print("error: normal_zombie try find way out of map", Vector2(x, y), game.map.map_used_rect.size)
		return Vector2(0, 0)
	
	var curent_dis = game.way.distance_map[y][x]
	var resoult: Vector2 = Vector2(0, 0)
	
	if game.way.distance_map[y][x - 1] < curent_dis:
		resoult.x = -1
	elif game.way.distance_map[y][x + 1] < curent_dis:
		resoult.x = 1
	else:
		var d_x = posmod(global_position.x, TILE_SIZE)
		if d_x > TILE_SIZE - 35:
			resoult.x = -1
		elif d_x < 35:
			resoult.x = 1
		
		for i in range(y - 1, -1, -1):
			var distance_map_i_x = game.way.distance_map[i][x]
			if distance_map_i_x == INF:
				break
		
			if game.way.distance_map[i][x - 1] < distance_map_i_x:
				if d_x > 36:
					resoult.x = -1
				elif d_x < 34:
					resoult.x = 0.2
				else:
					resoult.x = 0
					
				if i == y - 1:
					need_as_ladder = false
				else:
					need_as_ladder = true
				break
			elif game.way.distance_map[i][x + 1] < distance_map_i_x:
				if d_x < TILE_SIZE - 36:
					resoult.x = 1
				elif d_x > TILE_SIZE - 34:
					resoult.x = -0.2
				else:
					resoult.x = 0
					
				if i == y - 1:
					need_as_ladder = false
				else:
					need_as_ladder = true
				break
	
	if game.way.distance_map[y - 1][x] < curent_dis:
		resoult.y = -1.0
	elif y + 1 >= len(game.way.distance_map):
		resoult.y = 1.0
	elif game.way.distance_map[y + 1][x] < curent_dis:
		resoult.y = 1.0
		
	return resoult

func take_damage(value: float, type: Global.DamageType) -> void:
	health -= value
	start_white_flash()
	
	if health <= 0:
		match type:
			Global.DamageType.PHYSICAL: hit_die()
			Global.DamageType.BURN: burn_die()


func start_white_flash():
	if flash_tween and flash_tween.is_valid():
		flash_tween.kill()
	
	modulate = Color(1.4, 1.4, 1.4)
	
	flash_tween = create_tween()
	flash_tween.tween_property(self, "modulate", Color(1, 1, 1), 0.3)


func hit_die() -> void:
	queue_free()

func burn_die() -> void:
	queue_free()

func take_crush(vect: Vector2) -> void:
	velocity += vect
	
	$Body.rotation = 0.04 * 2 * PI * sign(vect.x)
	$Head.rotation = 0.04 * 2 * PI * sign(vect.x)


func _on_damage_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("plant"):
		$AttackPre.start()
		$AttackGap.start()
		target_damage_obj = body
	elif body.name == "Dave":
		$AttackPre.start()
		$AttackGap.start()
		target_damage_obj = body


func _on_damage_area_body_exited(body: Node2D) -> void:
	var overlapping_bodies: Array[Node2D]= $DamageArea.get_overlapping_bodies()
	if len(overlapping_bodies) == 0:
		$AttackGap.stop()
		target_damage_obj = null
	else:
		target_damage_obj = overlapping_bodies.pop_front()


func _on_attack_gap_timeout() -> void:
	$AttackPre.start()


func _on_attack_pre_timeout() -> void:
	if target_damage_obj != null:
		target_damage_obj.take_damage(1, Global.DamageType.PHYSICAL)


func _on_timer_timeout() -> void:
	might_on_head = false
