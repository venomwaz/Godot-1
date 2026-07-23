extends Panel

@onready var weapon_number: Label = $WeaponNumber
@onready var weapon_sprite: Sprite2D = $WeaponSprite 

# Zmienne przechowujące dane startowe
var _num_to_set: int = 000
@export var _sprite_to_set: Texture 



func _ready() -> void:
	weapon_number.text = "%s" % _num_to_set
	if _sprite_to_set:
		weapon_sprite.texture = _sprite_to_set
	else:
		weapon_sprite.texture = preload("res://assets/images/ui/punch.png")
	
func set_weapon_number(wep_name = 0, sprite = null):
	_num_to_set = wep_name
	if sprite != null:
		_sprite_to_set = sprite

	if is_inside_tree():
		weapon_number.text = "%s" % _num_to_set
		weapon_sprite.texture = _sprite_to_set
