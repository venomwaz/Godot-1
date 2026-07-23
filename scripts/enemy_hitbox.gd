extends Area2D

@export var is_head: bool = false

func take_damage(damage: float, knockback: float):
	if owner.has_method("take_damage"):
		owner.take_damage(damage, knockback, is_head)
