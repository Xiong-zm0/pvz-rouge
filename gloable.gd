extends Node


enum DamageType { PHYSICAL, BURN }

enum PlantType {
	SUNFLOWER,
	FLOWER_POT,
	PEASHOOTER,
}

enum ZombieType {
	NORMAL,
}

var char_data = {
	ZombieType.NORMAL: {
		"token": 5.0,
		"char_path": "res://character/normal_zombie/normal_zombie.tscn",
	}
}
