extends CharacterBody2D
var player
@export var health = 100
const SPEED = 130.0
const JUMP_VELOCITY = -800.0
@onready var main: Node2D = $"../../.."
var knockback_time := 0.0
var knockback_dir := 0.0
var damage = 10.0
const KNOCKBACK_DURATION := 0.3
const KNOCKBACK_FORCE := 300.0
signal player_hit
var hit_on_cooldown = false
var player_inside = null
var is_alive = true
@onready var health_bar: Node2D = $HealthBar


func _ready() -> void:
	# Szuka gracza tylko raz po uruchomieniu sceny
	player = get_tree().get_first_node_in_group("player")

	if player == null:
		print("Nie znaleziono gracza w grupie 'player'")

		
func _physics_process(delta: float) -> void:
	
	if player == null or not is_instance_valid(player):
		player = get_tree().get_first_node_in_group("player")
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if knockback_time > 0:
		knockback_time -= delta

		velocity.x = knockback_dir * KNOCKBACK_FORCE
		move_and_slide()
		return
	
	if is_on_wall() and !is_on_wall_only():
		velocity.y = JUMP_VELOCITY
	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	if player.global_position.x > global_position.x:
		velocity.x = SPEED
		$AnimatedSprite2D.flip_h = true
	else:
		velocity.x = -SPEED
		$AnimatedSprite2D.flip_h = false

	if abs(player.global_position.x - global_position.x) <50:
		velocity.x = 0

	move_and_slide()


func take_damage(amount: int):
	health -= amount 
	health_bar.update_health(health)
	print("Otrzymano obrażenia:", amount, "HP:", health)
	if health <= 0:
		die()
	knockback_dir = sign(global_position.x - player.global_position.x)
	knockback_time = KNOCKBACK_DURATION

func die():
	is_alive =false
	if main != null:
		main._add_points(10)
	#$CollisionShape2D.set_deferred("disabled",true)
	#$Hurtbox.set_deferred("disabled",true)
	queue_free()


func _on_hitbox_body_entered(body: Node2D) -> void:
	if !hit_on_cooldown:
		if body.name == "Player" and body.alive:
			player_inside = body
			try_hit()

	
func _on_hitbox_body_exited(body: Node2D) -> void:
	if body == player_inside:
		player_inside = null


func try_hit():
	if hit_on_cooldown:
		return
	if(player_inside != null):
		emit_signal("player_hit",player_inside,damage)
		hit_on_cooldown = true
		$HitCooldown.start()

func _on_hit_cooldown_timeout() -> void:
	hit_on_cooldown=false
	try_hit()
