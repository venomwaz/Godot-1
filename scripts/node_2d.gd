extends Node2D

@onready var score_label: Label = $UI/Panel/ScoreLabel
@onready var fade: ColorRect = $Fade
var health
var totalScore: int = 0
var level: int = 1
@onready var current_level_root = get_node("LevelRoot")
@onready var health_bar: Node2D = $HealthBar

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	current_level_root = get_node("LevelRoot")
	_load_level(level)
	fade.modulate.a = 1.0
	await _fade(0)


## Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(_delta: float) -> void:
	#pass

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
	
	
	var enemies = level_root.get_node_or_null("Enemies")
	if enemies:
		for enemy in enemies.get_children():
			if enemy.has_signal("player_hit"):
						enemy.player_hit.connect(_on_player_hit)
			
	var apples = level_root.get_node_or_null("Apples")
	if apples:
		for apple in apples.get_children():
			apple.collect_apple.connect(_collect_ap)
	

func _on_player_hit(body, damage):
	body.health -= damage
	print(body.health)
	if body.health <= 0:
		body.die()
		await _load_level(level)



	

func _collect_ap() -> void:
		totalScore += 1
		score_label.text = "SCORE: %s" % totalScore
		

func _add_points(amount) -> void:
		totalScore += amount
		score_label.text = "SCORE: %s" % totalScore

		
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

		
