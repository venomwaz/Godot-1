extends Node2D

@onready var main = get_tree().current_scene
var enemy_scene:= preload("res://scenes/enemy.tscn")
var spawn_points := []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in get_children():
		if i is Marker2D:
			spawn_points.append(i)
	




func _on_timer_timeout() -> void:
	var spawn = spawn_points[randi() % spawn_points.size()]
	var zombie = enemy_scene.instantiate()
	zombie.global_position = spawn.global_position
	main.add_child(zombie)
	zombie.scale = Vector2(3,3)
	
