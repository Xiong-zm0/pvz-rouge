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

var zombie_token = {
	ZombieType.NORMAL: 5.0
}
