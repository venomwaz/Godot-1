extends Node2D
@onready var label: Label = $Label

@onready var health_bar: Sprite2D = $Health
@onready var deafault_width = health_bar.region_rect.size.x
@onready var deafault_height = health_bar.region_rect.size.y

func _ready():
	pass

func update_health(new_health: float, max_health: float = 100.0) -> void:
	var new_width = (new_health/max_health) * deafault_width
	health_bar.region_rect = Rect2(0,0, new_width,deafault_height)
	label.text = "%s / %s" % [int(new_health),int(max_health)]
