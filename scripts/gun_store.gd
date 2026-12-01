extends Control
var player
@onready var main: Node2D = $"../.."
@onready var h_box_container: HBoxContainer = $PanelContainer/HBoxContainer

func _ready() -> void:
	print("gun store ready")
	visible = false
	process_mode = Node.PROCESS_MODE_ALWAYS
	player = get_tree().get_first_node_in_group("player")
	for child in h_box_container.get_children():
		print(child)
		if child.get_class() == "button" and child.name != "CANCEL":
			print(child.name)
			
			child.pressed.connect(
				func(): give_weapon(child.name)
			)


func show_menu()-> void:
	player = get_tree().get_first_node_in_group("player")
	if get_tree().paused:
		resume()
	else:
		pause()
	

func resume():
	visible = false
	get_tree().paused = false
	main.game_paused = false

func pause():
	visible = true
	get_tree().paused = true

func _on_resume_pressed() -> void:
	resume()


func _on_cancel_pressed() -> void:
	resume()




func give_weapon(weapon_name: String):
	var weapon = WeaponData.weapons[weapon_name]

	player.add_gun(
	weapon.damage,
	weapon.bullet_count,
	weapon.pierce,
	weapon.bullet_speed,
	weapon.fire_rate,
	weapon.falloff,
	weapon.arc,
	weapon.rng,
	weapon.knockback,
	weapon.magazine,
	weapon.reload_time,
	weapon.sprite_name,
	weapon.has_spread
	)
