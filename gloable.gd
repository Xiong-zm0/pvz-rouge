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

var zombie_data = {
	ZombieType.NORMAL: {
		"token": 5.0,
		"char_path": "res://character/normal_zombie/normal_zombie.tscn",
	}
}

var plant_data = {
	PlantType.SUNFLOWER: {
		"char_pach": "res://character/sunflower/sunflower.tscn"
	}
}
