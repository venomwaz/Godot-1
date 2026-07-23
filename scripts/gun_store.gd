extends Control
var player
@onready var main: Node2D = $"../.."

func _ready() -> void:
	visible = false
	process_mode = Node.PROCESS_MODE_ALWAYS
	player = get_tree().get_first_node_in_group("player")
	print(player)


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

#(DMG, BC, PI, RANG, SPD, FR, FO, ARC, RNG, KB, MAG, RT)
func _on_wep_1_pressed() -> void:
  #              (DMG, BC,  PI, RANG, SPD, FR,  FO,  ARC, RNG, KB, MAG,  RT)
	player.add_gun(10,  1,   1,  0.5,  15,   2,   1,   1,   1,  10,  12,  1.5, "pistol")
	resume()


func _on_wep_2_pressed() -> void:
	#              (DMG, BC,  PI, RANG, SPD, FR,  FO,  ARC, RNG, KB, MAG,  RT)
	player.add_gun(  13,  5,  2,  0.3,  11,  1.3, 10,  0.4, 0.3, 22,  6,  2.0,  "shotgun")
	resume()

func _on_wep_3_pressed() -> void:
	#              (DMG, BC,  PI, RANG, SPD, FR,  FO,  ARC, RNG, KB, MAG,  RT)
	player.add_gun(  24,  6,  1,  0.2,  8,  0.6, 60,  0.2, 0.3, 38, 4, 1.5,      "sawedoff")
	resume()

func _on_wep_4_pressed() -> void:
	#              (DMG, BC,  PI, RANG, SPD, FR,  FO,  ARC, RNG, KB, MAG,  RT)
	player.add_gun(  80,  1, 10,  2,   30, 1,  1,  0.3, 0.3,  5, 1, 4.0 ,    "elephant")
	resume()
	
	
func _on_wep_5_pressed() -> void:
	#              (DMG, BC,  PI, RANG, SPD, FR,  FO,  ARC, RNG, KB, MAG,  RT)
	player.add_gun(   6.5,  1,  2,  0.4,  15,    9,  3,  0.5, 0.5,  6, 22, 2.0,  "mg" , true)
	resume()


func _on_wep_6_pressed() -> void:
	#              (DMG, BC,  PI, RANG, SPD, FR,  FO,  ARC, RNG, KB, MAG,  RT)
	player.add_gun( 3,  1,  2,  0.6,  15,  105,  3,  5, 0.5,  2, 200, 4.5,     "negev" , true )
	resume()
	
func _on_wep_7_pressed() -> void:
	#              (DMG, BC,  PI, RANG, SPD, FR,  FO,  ARC, RNG, KB, MAG,  RT)
	player.add_gun(  55,  1,  1,  2,    20, 0.5,  1,    0,   0, 36, 10, 2.5,     "sniper")
	resume()

func _on_wep_8_pressed() -> void:
	#              (DMG, BC,  PI, RANG, SPD, FR,  FO,  ARC, RNG, KB, MAG,  RT)
	player.add_gun(  10,  6,  1,  0.4,  15,  2.2, 10,    1, 0.5, 18, 14, 2.0 ,     "aa")
	resume()

func _on_wep_9_pressed() -> void:
	#              (DMG, BC,  PI, RANG, SPD, FR,  FO,  ARC, RNG, KB, MAG,  RT)
	player.add_gun(  40,  3,  5,  2,    15,  100,  0,  0.2, 0.2, 10,  1000,  1.0,      "thanatos")
	resume()

func _on_wep_10_pressed() -> void:
	#              (DMG, BC,  PI, RANG, SPD, FR,  FO,  ARC, RNG, KB, MAG,  RT)
	player.add_gun( 97,  1,  1,  4,    20,  0.6,  1,    0,   0, 20,   3,  3.3,      "thanatos")
	resume()

func _on_wep_11_pressed() -> void:
	#              (DMG, BC,  PI, RANG, SPD, FR,  FO,  ARC, RNG, KB, MAG,  RT)
	player.add_gun(  80,  1,  1, 0.06,  20,  0.7,  1,   15,   5, 30, 1,   3.0,    "flint")
	resume()

func _on_wep_12_pressed() -> void:
	#              (DMG, BC,  PI, RANG, SPD, FR,  FO,  ARC, RNG, KB, MAG,  RT)
	player.add_gun(   7.5,  1,  1,  0.15,  18,   15,  3,  45, 0.8,  3, 40,   2.0,      "uzi", true)
	resume()


func _on_wep_13_pressed() -> void:
	#              (DMG, BC,  PI, RANG, SPD, FR,  FO,  ARC, RNG, KB, MAG,  RT)
	player.add_gun(   9,  1,  1,  0.5,  15,    4,  1,    1,   1, 10,  24,   1.5,     "akimbo")
	resume()


func _on_wep_14_pressed() -> void:
	#              (DMG, BC,  PI, RANG, SPD, FR,  FO,  ARC, RNG, KB, MAG,  RT)
	player.add_gun(  35,  1,  1,  0.5,  15,  1.6,  1,    1,   1, 10,  9,   2.5,     "deagle")
	resume()
