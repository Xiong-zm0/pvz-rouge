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
		"sun_value": 50.0,
		"first_cooldown": 0.0,
		"cooldown": 8.0,
		"card_path": "res://character/sunflower/sunflower_card.tscn",
		"char_path": "res://character/sunflower/sunflower.tscn",
	},
	PlantType.FLOWER_POT: {
		"sun_value": 25.0,
		"first_cooldown": 0.0,
		"cooldown": 4.0,
		"card_path": "res://character/flower_pot/flower_pot_card.tscn",
		"char_path": "res://character/flower_pot/flower_pot.tscn",
	},
	PlantType.PEASHOOTER: {
		"sun_value": 100.0,
		"first_cooldown": 0.0,
		"cooldown": 16.0,
		"card_path": "res://character/pea_shooter/pea_shooter_card.tscn",
		"char_path": "res://character/pea_shooter/pea_shooter.tscn",
	},
}
