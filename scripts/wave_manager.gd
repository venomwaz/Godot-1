extends Control
@export var wave_number: int = 0
var zombie_types: int = 5

var enemy_spawns = []
var ui_enemy_slot = preload("res://scenes/weapon_ui_slot.tscn")
var textures = [preload("res://assets/images/ui/normal_enemy_icon.png"),
	preload("res://assets/images/ui/lard_enemy_icon.png"),
	preload("res://assets/images/ui/fast_enemy_icon.png"),
	preload("res://assets/images/ui/ranged_enemy_icon.png"),
	preload("res://assets/images/ui/tank_enemy_icon.png")
]
var alive_enemies = 0
var last_enemy_has_spawned: bool = false
var spawners = []
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$NinePatchRect.size = Vector2(300, 60)
	enemy_spawns.resize(zombie_types)
	textures.resize(zombie_types)
	for i in enemy_spawns.size():
		enemy_spawns[i] = 15 - i 
	enemy_spawns[0] = 16
	
	#print(enemy_spawns)
	


func wave_ui_initialize():
	enemy_spawns[0] = randi() % 6
	var index = 0
	for enemy_type in enemy_spawns:
		if enemy_type == null:
			continue
		var new_ui_slot = ui_enemy_slot.instantiate()
		new_ui_slot._num_to_set = enemy_spawns[index]
		new_ui_slot._sprite_to_set = textures[index]
		$NinePatchRect/HBoxContainer.add_child(new_ui_slot)
		index += 1
	spawners = get_tree().get_nodes_in_group("spawner")
	#print("spawners ===============", spawners)
	var total_spawners = get_tree().get_node_count_in_group("spawner")
	if total_spawners == 0:
		return
	var copy_spawns = enemy_spawns.duplicate()
	for i in range(copy_spawns.size()):
		if copy_spawns[i] == null:
			continue
		copy_spawns[i] /= total_spawners
	#print("copy spawners ", copy_spawns)
	
	for spawner in spawners:
		if spawners.is_empty():
			push_warning("Brak spawnerów w grupie 'spawner'!")
		spawner.fill_queue(copy_spawns, zombie_types)


func _on_timer_timeout() -> void:
	wave_ui_initialize()
