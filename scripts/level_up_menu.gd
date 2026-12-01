extends Control
var player
@onready var main: Node2D = $"../.."

func _ready() -> void:
	visible = false
	player = get_tree().get_first_node_in_group("player")
	print(player)

func show_menu()-> void:
	player = get_tree().get_first_node_in_group("player")
	if get_tree().paused:
		resume()
	else:
		pause()
	

func resume():
	main.game_paused = false
	visible = false
	get_tree().paused = false

func pause():
	visible = true
	get_tree().paused = true

func _on_resume_pressed() -> void:
	resume()

func _on_level_up_slot_13_mouse_entered() -> void:
	resume()
