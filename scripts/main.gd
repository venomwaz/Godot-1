extends Node2D
@onready var pause: Control = $UI/Pause
@onready var level_up_menu: Control = $UI/LevelUpMenu
@onready var score_label: Label = $UI/Panel/ScoreLabel
@onready var fade: ColorRect = $Fade
@onready var lv_label: Label = $UI/Panel2/LVLabel
@onready var weapon_ui: Control = $Weapon_UI

@onready var gun_store: Control = $UI/GunStore
var game_paused: bool = false

var max_health = 100.0
var health
var totalScore: int = 0
@export var level: int = 0
var level_ups_ready: int = 5
@onready var current_level_root = get_node("LevelRoot")
var player_xp: int = 0
var next_level_xp_req: float = 50.0
var player 
func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	current_level_root = get_node("LevelRoot")
	_load_level(level)
	fade.modulate.a = 1.0
	await _fade(0)

func _process(_delta: float) -> void:
	if(totalScore >=next_level_xp_req):
		level_ups_ready += 1
		totalScore -= int(next_level_xp_req)
		player = get_tree().get_first_node_in_group("player")
		player.health += 40
		next_level_xp_req+=20
	update_score()


func _input(event: InputEvent) -> void:
	if !game_paused:

		if event.is_action_pressed("reset") :
			game_paused = true
			_load_level(level)
			fade.modulate.a = 1.0
			await _fade(0)
		if event.is_action_pressed("level") and level_ups_ready > 0:
			game_paused = true
			level_ups_ready -= 1
			level_up_menu.show_menu()
			
		if event.is_action_pressed("gun_wheel"):
			game_paused = true
			gun_store.show_menu()
		



func _load_level(level_number: int) -> void:
	if current_level_root:
		current_level_root.queue_free()
	var level_path = "res://scenes/level%s.tscn" % level_number
	current_level_root = load(level_path).instantiate()
	add_child(current_level_root)
	current_level_root.name = "LevelRoot"
	_setup_level(current_level_root)
	await _fade(1.0)
	await _fade(0)


func _setup_level(level_root: Node) -> void:
	var exits = level_root.get_node_or_null("Flag")
	if exits:
		for exit in exits.get_children():
			exit.body_entered.connect(_on_exit_body_entered)
	
	
	#var enemies = level_root.get_node_or_null("Enemies")
	#if enemies:
		#for enemy in enemies.get_children():
			#if enemy.has_signal("player_hit"):
						#enemy.player_hit.connect(_on_player_hit)
			
	var apples = level_root.get_node_or_null("Apples")
	if apples:
		for apple in apples.get_children():
			apple.collect_apple.connect(_collect_ap)
	



func _collect_ap() -> void:
		totalScore += 40
		score_label.text = "SCORE: %s" % totalScore
		
		
func _add_points(amount) -> void:
	_add_xp(amount)


func _add_xp(amount) -> void:
		totalScore += amount
		update_score()


func update_score()-> void:
	score_label.text = "SCORE: %s" % totalScore
	lv_label.text = "LV: %s" % level_ups_ready

		
func _on_exit_body_entered(body: Node2D) -> void:
	if body.name == "Player" and body.alive:
		level += 1
		print (level)
		body.can_move = false
		await _load_level(level)
		
		
func _fade(to_alpha: float) -> void:
	var tween := create_tween()
	tween.tween_property(fade, "modulate:a", to_alpha, 1.5)
	await tween.finished

		
