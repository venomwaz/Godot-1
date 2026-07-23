extends Control

@onready var weapon_start: Marker2D = $CanvasLayer/WeaponStart
@onready var weapon_start_2: Marker2D = $CanvasLayer/WeaponStart2

@onready var ammo_count_label: Label = $CanvasLayer/AmmoCountLabel



var start_position: Vector2
var slot = preload("res://scenes/weapon_ui_slot.tscn")
var player 
var current_weapon

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	start_position = weapon_start.global_position



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	player = get_tree().get_first_node_in_group("player")
	if player == null:
		return
	current_weapon = player.current_gun
	if current_weapon != null and is_instance_valid(current_weapon) :
		if current_weapon.is_reloading:
			ammo_count_label.hide()
		else:
			ammo_count_label.show()
			ammo_count_label.text = "%s / %s" % [max(0,(current_weapon.mag_size- current_weapon.bullets_fired)),current_weapon.mag_size]
		if not player.is_gunman:
			ammo_count_label.hide()







			#var variable_name = "weapon_%s" % index
			#var current_weapon_panel = get(variable_name)

func update_ui():
	if !player:
		return
	var index = 1
	if(player.is_gunman):
		for i in $CanvasLayer/HBoxContainer.get_children():
			#print (i.name, "    ", index, "       ", player.current_gun_index)
			if (i.name == "WeaponSlot" or "Panel" in i.name):
				if player.current_gun_index+2 == index:
					i.modulate = Color.WHITE
				else:
					i.modulate = Color(0.3, 0.3, 0.3, 1.0)
				index += 1
	else:
		for i in $CanvasLayer/HBoxContainer.get_children():
			if (i.name == "WeaponSlot" or "Panel" in i.name):
				if index == 1:
					i.modulate = Color.WHITE
				else:
					i.modulate = Color(0.3, 0.3, 0.3, 1.0)
				index += 1



func add_slot(sprite_path: String = "res://assets/images/ui/revolver.png"):
	player = get_tree().get_first_node_in_group("player")
	var weapons = player.guns.size()
	print(weapons)
	var new_slot = slot.instantiate()
	var weapon_texture = load(sprite_path)
	if(weapons==1):
		new_slot.set_weapon_number(1)
	else:
		new_slot.set_weapon_number(weapons+1,weapon_texture)
	
	$CanvasLayer/HBoxContainer.add_child(new_slot)
	new_slot.show()
	
