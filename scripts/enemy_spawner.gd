extends Node2D
@onready var level_root: Node2D = $"../.."
@onready var main = get_tree().current_scene
var enemy_scene:= preload("res://scenes/enemy.tscn")
var fat_enemy_scene:= preload("res://scenes/lard_zombie.tscn")
var fast_enemy_scene:= preload("res://scenes/fast_zombie.tscn")
var ranged_enemy_scene:= preload("res://scenes/ranged_enemy.tscn")
var tank_enemy_scene:= preload("res://scenes/tank_zombie.tscn")
@export var infinite:bool = false
var spawn_points := []
var max_zombie_types
var zombie_types := [enemy_scene, fat_enemy_scene, fast_enemy_scene, ranged_enemy_scene, tank_enemy_scene, ranged_enemy_scene, enemy_scene, enemy_scene, enemy_scene, enemy_scene]
var types_chance = [55, 15, 15, 13, 2]
var queue = []
var rng
var index = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in get_children():
		if i is Marker2D:
			spawn_points.append(i)
	queue.resize(10)

	#print(abs(int(randfn(0, 5)))%queue.size())

	

func fill_queue(spawn_types, maxx):
	queue = spawn_types.duplicate()
	max_zombie_types = maxx
	#print("queue for spawnersss", queue)
	queue.resize(max_zombie_types)
	zombie_types.resize(max_zombie_types)
	

func _on_timer_timeout() -> void:
	#print("spawner timeout")
	if queue == null:
		#print("q null")
		return
	rng = randf_range(0.5,0.6)
	var spawn = spawn_points[randi() % spawn_points.size()]
	var zombie
	#print(queue, " is the queue")
	var in_order = false
	
	if in_order:
		for i in queue.size():
			#print(i, " indexxxxxxxxxxxxxxx")
			if queue[i] != null and queue[i] > 0:
				zombie = zombie_types[i].instantiate()
				zombie.scale=Vector2(rng,rng)
				level_root.get_node("Enemies").add_child(zombie)
				zombie.global_position = spawn.global_position
				queue[i] -= 1
				return
	else:
		if queue.all(func(item): return item == null or item == 0):
			print("Spawner is empty")
			return
		var select_random = randi_range(0,100)
		var total = 0
		for i in types_chance.size():
			total += types_chance[i]
			#print ("random: ", select_random, "  total: ", total, "     try:", i)
			
			if select_random < total:
				while queue[i] == null or queue[i] <= 0:
					if i >= max_zombie_types:
						return
					i+= 1
				#print("Spawned zombie type ", i, " queue     ", queue)
				zombie = zombie_types[i].instantiate()
				zombie.scale=Vector2(rng,rng)
				level_root.get_node("Enemies").add_child(zombie)
				zombie.global_position = spawn.global_position
				queue[i] -= 1
				return
		#var offset = randfn(0, queue.size())
		#offset = clamp(offset, 0, arc)

		
	
