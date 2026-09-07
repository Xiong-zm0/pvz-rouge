extends Node2D


@onready var game = get_parent().get_parent()


var tide: Tide
var token = 0.0


class Tide:
	var token: float
	var min_keep_token: float
	var max_time: float
	var available_zombie: Array[Dictionary] = []
	
	func _init(token: float, min_keep_token: float, max_time: float, available_zombie: Array[Dictionary]) -> void:
		self.token = token
		self.min_keep_token = min_keep_token
		self.max_time = max_time
		self.available_zombie = available_zombie


@export var zombie_tide = [
	Tide.new(0, 0, 20.0, []),
	Tide.new(10.0, 10.0, 1.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 1.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 1.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 1.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 1.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 1.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
	Tide.new(10.0, 20.0, 2.0, [{"zombie": Gloable.ZombieType.NORMAL, "weight": 5.0}]),
]


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	tide = zombie_tide.pop_front()
	set_tide()


func set_tide():
	token += tide.token
	
	var t_w = 0.0
	for type in tide.available_zombie:
		t_w += type.weight
	
	while token > 0:
		var r = randf() * t_w
		for type in tide.available_zombie:
			r -= type.weight
			if r < 0:
				token -= Gloable.char_data[type.zombie]["token"]
				var zombie = load(Gloable.char_data[type.zombie]["char_path"])
				zombie = zombie.instantiate()
				zombie.position = game.get_node("WorldLayer/SpawnPoint/Land2").position
				game.get_node("EntitiesLayer/Zombies").add_child(zombie)
				print(zombie)
				break
	
	game.get_node("Managers/SpawnTimer").start(tide.max_time)


func _on_spawn_timer_timeout() -> void:
	print("tide end")
	tide = zombie_tide.pop_front()
	if tide:
		set_tide()
	else:
		print("game ending step")
