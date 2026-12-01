extends Node
class_name WeaponData

const weapons = {
	"pistol": {
		"damage": 10,
		"bullet_count": 1,
		"pierce": 1,
		"bullet_speed": 0.5,
		"fire_rate": 15,
		"falloff": 2,
		"arc": 1,
		"rng": 1,
		"knockback": 1,
		"magazine": 10,
		"reload_time": 12,
		"sprite_name": "pistol",
		"has_spread": false
	},

	"shotgun": {
		"damage": 13,
		"bullet_count": 5,
		"pierce": 2,
		"bullet_speed": 0.3,
		"fire_rate": 11,
		"falloff": 1.3,
		"arc": 10,
		"rng": 0.4,
		"knockback": 0.3,
		"magazine": 22,
		"reload_time": 6,
		"sprite_name": "shotgun",
		"has_spread": false
	},

	"sawedoff": {
		"damage": 24,
		"bullet_count": 6,
		"pierce": 1,
		"bullet_speed": 0.2,
		"fire_rate": 8,
		"falloff": 0.6,
		"arc": 60,
		"rng": 0.2,
		"knockback": 0.3,
		"magazine": 38,
		"reload_time": 4,
		"sprite_name": "sawedoff",
		"has_spread": false
	},

	"elephant": {
		"damage": 80,
		"bullet_count": 1,
		"pierce": 10,
		"bullet_speed": 2,
		"fire_rate": 30,
		"falloff": 1,
		"arc": 1,
		"rng": 0.3,
		"knockback": 0.3,
		"magazine": 5,
		"reload_time": 1,
		"sprite_name": "elephant",
		"has_spread": false
	},

	"mg": {
		"damage": 6.5,
		"bullet_count": 1,
		"pierce": 2,
		"bullet_speed": 0.4,
		"fire_rate": 15,
		"falloff": 9,
		"arc": 3,
		"rng": 0.5,
		"knockback": 0.5,
		"magazine": 6,
		"reload_time": 22,
		"sprite_name": "mg",
		"has_spread": true
	},

	"negev": {
		"damage": 3,
		"bullet_count": 1,
		"pierce": 2,
		"bullet_speed": 0.6,
		"fire_rate": 15,
		"falloff": 105,
		"arc": 3,
		"rng": 5,
		"knockback": 0.5,
		"magazine": 2,
		"reload_time": 200,
		"sprite_name": "negev",
		"has_spread": true
	},

	"sniper": {
		"damage": 55,
		"bullet_count": 1,
		"pierce": 1,
		"bullet_speed": 2,
		"fire_rate": 20,
		"falloff": 0.5,
		"arc": 1,
		"rng": 0,
		"knockback": 0,
		"magazine": 36,
		"reload_time": 10,
		"sprite_name": "sniper",
		"has_spread": false
	},

	"aa": {
		"damage": 10,
		"bullet_count": 6,
		"pierce": 1,
		"bullet_speed": 0.4,
		"fire_rate": 15,
		"falloff": 2.2,
		"arc": 10,
		"rng": 1,
		"knockback": 0.5,
		"magazine": 18,
		"reload_time": 14,
		"sprite_name": "aa",
		"has_spread": false
	},

	"thanatos": {
		"damage": 40,
		"bullet_count": 3,
		"pierce": 5,
		"bullet_speed": 2,
		"fire_rate": 15,
		"falloff": 100,
		"arc": 0,
		"rng": 0.2,
		"knockback": 0.2,
		"magazine": 10,
		"reload_time": 1000,
		"sprite_name": "thanatos",
		"has_spread": false
	},

	"thanatos_2": {
		"damage": 97,
		"bullet_count": 1,
		"pierce": 1,
		"bullet_speed": 4,
		"fire_rate": 20,
		"falloff": 0.6,
		"arc": 1,
		"rng": 0,
		"knockback": 0,
		"magazine": 20,
		"reload_time": 3,
		"sprite_name": "thanatos",
		"has_spread": false
	},

	"flint": {
		"damage": 80,
		"bullet_count": 1,
		"pierce": 1,
		"bullet_speed": 0.06,
		"fire_rate": 20,
		"falloff": 0.7,
		"arc": 1,
		"rng": 15,
		"knockback": 5,
		"magazine": 30,
		"reload_time": 1,
		"sprite_name": "flint",
		"has_spread": false
	},

	"uzi": {
		"damage": 7.5,
		"bullet_count": 1,
		"pierce": 1,
		"bullet_speed": 0.15,
		"fire_rate": 18,
		"falloff": 15,
		"arc": 3,
		"rng": 45,
		"knockback": 0.8,
		"magazine": 3,
		"reload_time": 40,
		"sprite_name": "uzi",
		"has_spread": true
	},

	"akimbo": {
		"damage": 9,
		"bullet_count": 1,
		"pierce": 1,
		"bullet_speed": 0.5,
		"fire_rate": 15,
		"falloff": 4,
		"arc": 1,
		"rng": 1,
		"knockback": 1,
		"magazine": 10,
		"reload_time": 24,
		"sprite_name": "akimbo",
		"has_spread": false
	},

	"deagle": {
		"damage": 35,
		"bullet_count": 1,
		"pierce": 1,
		"bullet_speed": 0.5,
		"fire_rate": 15,
		"falloff": 1.6,
		"arc": 1,
		"rng": 1,
		"knockback": 1,
		"magazine": 10,
		"reload_time": 9,
		"sprite_name": "deagle",
		"has_spread": false
	}
}
