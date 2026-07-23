extends Control
#@onready var rang_up_button: Button = $"PanelContainer/VBoxContainer/RANG UP"
#@onready var mat_up_button: Button = $"PanelContainer/VBoxContainer/MAT UP"
#@onready var cld_dwn_button: Button = $"PanelContainer/VBoxContainer/CLD DWN"
#@onready var pir_up_button: Button = $"PanelContainer/VBoxContainer/PIR UP"
var player
@onready var main: Node2D = $"../.."

func _ready() -> void:
	visible = false
	process_mode = Node.PROCESS_MODE_ALWAYS
	player = get_tree().get_first_node_in_group("player")
	print(player)
#
#func _process(delta: float) -> void:
	#if Input.is_action_just_pressed("pause") and main.game_paused == true:
		#resume()

func show_menu()-> void:
	player = get_tree().get_first_node_in_group("player")
	#if is_instance_valid(player) and is_instance_valid(player.current_gun):
		#rang_up_button.disabled = false
		#mat_up_button.disabled = false
		#cld_dwn_button.disabled = false
		#pir_up_button.disabled = false
	#else:
		#rang_up_button.disabled = true
		#mat_up_button.disabled = true
		#cld_dwn_button.disabled = true
		#pir_up_button.disabled = true
	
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
#
#func _on_dmg_up_pressed() -> void:
	#player = get_tree().get_first_node_in_group("player")
	#if player:
		#player.damage_up(10)
	#resume()
#
#func _on_spd_up_pressed() -> void:
	#player = get_tree().get_first_node_in_group("player")
	#if player:
		#player.speed_up(50)
	#resume()
#
#func _on_hp_up_pressed() -> void:
	#player = get_tree().get_first_node_in_group("player")
	#if player:
		#player.hp_up(10)
	#resume()
	#
#
#func _on_rang_up_pressed() -> void:
	#player = get_tree().get_first_node_in_group("player")
	#if player:
		#player.rang_up(0.07)
	#resume()
#
#func _on_mat_up_pressed() -> void:
	#player = get_tree().get_first_node_in_group("player")
	#if player:
		#player.mat_up(10)
	#resume()
#
#func _on_cld_dwn_pressed() -> void:
	#player = get_tree().get_first_node_in_group("player")
	#if player:
		#player.cld_dwn(0.5)
	#resume()
#
#func _on_pir_up_pressed() -> void:
	#player = get_tree().get_first_node_in_group("player")
	#if player:
		#player.pir_up(1)
	#resume()


func _on_level_up_slot_13_mouse_entered() -> void:
	resume()
