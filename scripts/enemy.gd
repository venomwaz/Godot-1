class_name Enemy
extends CharacterBody2D
var player
@onready var hitbox: Area2D = $Hitbox
@onready var inv_frames: Timer = $InvFrames
@onready var main = get_tree().current_scene
@export var health = 100.0
var max_distance = 0.0
@onready var shot_cooldown_timer: Timer 
var base_health
@export var gravity_mass: float = 1.0
@export var jump_on_attack: bool = false
@onready var head_sfx: AudioStreamPlayer2D = $HeadSFX
@export var SPEED = 130.0
@export var knockback_apply_force = 25.0
@export var JUMP_VELOCITY = -800.0
@export var damage = 15.0
@export var points_value = 10
@export var xp_value = 10
@export var stop_at_range_to_player: float = 20.0
@onready var body_hurtbox = $Hitbox/CollisionShape2D
@onready var head_hurtbox = $HeadHurtbox/CollisionShape2D
@onready var punch_sfx: AudioStreamPlayer2D = $PunchSFX
var reload_table = [null, null, null]
@onready var charge_bar
var current_gun: Gun 
var knockback_time := 0.0
var knockback_stoppage = 0.0
var knockback_dir := 0.0
@export_range(0,1) var knockback_weight: float = 10
var hit_iframes: bool = false
var is_attacking: bool = false
var last_thing_inside 
var hit_queue = []
@export var is_ranged: bool = false
var tween
var hit_on_cooldown = false
var player_inside = null
var is_alive = true
@onready var health_bar: Node2D = $HealthBar
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@export_range(0,360) var arc: float = 0
@onready var hurtbox_offset
@onready var head_hurtbox_offset
@onready var astar_manager
var gun = preload("res://scenes/base_gun.tscn")
var charge_duration: float 
var remaining_charge: float 
var current_path: PackedVector2Array = []
var path_index: int = 0
var path_update_timer: float = 0.0
var is_shooting
func _ready() -> void:
	if has_node("ShotCooldown"):
		shot_cooldown_timer =  $ShotCooldown
	hurtbox_offset = body_hurtbox.position
	player = get_tree().get_first_node_in_group("player")
	add_to_group("enemy")
	if player == null:
		print("Nie znaleziono gracza w grupie 'player'")
	base_health = health
	health_bar.update_health(health, base_health)
	#print("print   ",head_hurtbox.position, "  ", head_hurtbox_offset)
	head_hurtbox_offset = head_hurtbox.position
	if is_ranged:
		charge_bar =  $ProgressBar
		charge_duration = shot_cooldown_timer.wait_time
		remaining_charge =  charge_duration
		var new_gun = gun.instantiate()
		new_gun.gun_owner = self
		new_gun.gun_sprite_name = "wand"
		new_gun.gun_bullet_damage = 15
		new_gun.gun_bullet_count = 1
		new_gun.gun_bullet_pierce = 1
		new_gun.gun_bullet_speed = 7
		new_gun.gun_fire_rate = 1
		new_gun.gun_knockback = 10
		new_gun.gun_rng_max = 0
		new_gun.arc = 0
		new_gun.gun_max_range = 0.6
		new_gun.gun_damage_falloff = 3
		new_gun.mag_size = 5
		new_gun.reload_time = 2.5
		new_gun.has_spread = true
		add_child(new_gun)
		current_gun = new_gun
		current_gun.ready_to_fire = false
		current_gun.set_process(true)
		current_gun.set_physics_process(true)
		current_gun.is_current_gun = true
		current_gun.ready_to_fire = true
		

		
func _physics_process(delta: float) -> void:
	
	if !is_alive:
		velocity.x = 0 
		return
		
	if player == null or not is_instance_valid(player):
		player = get_tree().get_first_node_in_group("player")
		
	# Grawitacja
	if not is_on_floor():
		velocity += get_gravity() * gravity_mass * delta
	
	
	if remaining_charge > 0 and knockback_time <= 0:
		remaining_charge -= delta
		charge_bar.value = (remaining_charge/charge_duration) * charge_bar.max_value
	# Obsługa knockbacku i resetu animacji
	if knockback_time > 0:
		knockback_time-=delta
		move_and_slide()
		return
	else:
		if  shot_cooldown_timer and shot_cooldown_timer.paused:
			shot_cooldown_timer.paused = false

	if is_attacking:
		velocity.x = 0
		move_and_slide()
		return
		
	if abs(velocity.y) > 0.1 and not is_on_floor():
		animated_sprite_2d.play("jump")
	elif abs(velocity.x) > 0.1:
		animated_sprite_2d.play("run")
	else:
		animated_sprite_2d.play("idle")
	
	## Logika A* Pathfindingu
	#astar_manager = get_tree().get_first_node_in_group("astar")
	#path_update_timer -= delta
	#if path_update_timer <= 0.0 and is_instance_valid(player):
		#current_path = astar_manager.get_path_to_target(global_position, player.global_position)
		#path_index = 0
		#path_update_timer = 0.5
#
	#if current_path.size() > 0 and path_index < current_path.size():
		#var target_pos = current_path[path_index]
		#var direction_x = sign(target_pos.x - global_position.x)
		#
		#velocity.x = direction_x * SPEED
		#
		## Obrót grafiki
		#if direction_x != 0:
			#var is_right = direction_x > 0
			#animated_sprite_2d.flip_h = is_right
			#head_hurtbox.position = Vector2(head_hurtbox_offset.x * (-1 if is_right else 1), head_hurtbox_offset.y)
			#body_hurtbox.position = Vector2(hurtbox_offset.x * (-1 if is_right else 1), hurtbox_offset.y)
#
		## Skok gdy punkt jest wyżej
		#if target_pos.y < global_position.y - 20 and is_on_floor():
			#velocity.y = JUMP_VELOCITY
#
		## Postęp po ścieżce
		#if global_position.distance_to(target_pos) < 25.0:
			#path_index += 1
	#else:
		#velocity.x = 0
#
	## Animacje
	#if abs(velocity.y) > 0.1 and !is_on_floor():
		#animated_sprite_2d.play("jump")
	#elif abs(velocity.x) > 0.1:
		#animated_sprite_2d.play("run")
	#else:
		#animated_sprite_2d.play("idle")
#
	#move_and_slide()
	#
	
	
	# Skakanie
	if is_on_wall() and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# PATHFINDING: Podajemy agentowi pozycję gracza jako cel
	if is_instance_valid(player):
		$NavigationAgent2D.target_position = player.global_position

	# Sprawdzamy, gdzie jest kolejny krok do wykonania na bezpiecznej ścieżce
	var next_path_pos = $NavigationAgent2D.get_next_path_position()
	
	# Obliczamy kierunek do kolejnego punktu, a nie bezpośrednio do gracza
	var direction = global_position.direction_to(next_path_pos)
	
	
	# Ruch poziomy oparty na ścieżce AI
	#print(head_hurtbox.position, "  ", head_hurtbox_offset)
	if direction.x > 0:
		velocity.x = SPEED
		$AnimatedSprite2D.flip_h = true
		
		head_hurtbox.position = Vector2(-head_hurtbox_offset.x, head_hurtbox_offset.y)
		body_hurtbox.position = Vector2(-hurtbox_offset.x, hurtbox_offset.y)
	elif direction.x < 0:
		velocity.x = -SPEED
		$AnimatedSprite2D.flip_h = false
		head_hurtbox.position = head_hurtbox_offset
		body_hurtbox.position = hurtbox_offset
	else:
		velocity.x = 0

	# Zatrzymywanie się blisko gracza
	if abs(player.global_position.x - global_position.x) < stop_at_range_to_player:
		velocity.x = 0

	move_and_slide()









func take_damage(amount: int, kb: float, is_head := false):
	if !is_alive or hit_iframes:
		return
	if is_head:
		@warning_ignore("narrowing_conversion")
		amount *= 1.5
		head_sfx.play()
	else:
		punch_sfx.play()
	health -= amount 
	health_bar.update_health(health, base_health)
	#print("Otrzymano obrażenia:", amount, "HP:", health, " / ", base_health)
	if health <= 0:
		die()
		return
	apply_knockback(kb)
	animated_sprite_2d.modulate = Color.RED
	inv_frames.start()
	#hit_iframes = true

	
func apply_knockback(kb_force: float):
	if !is_instance_valid(player) or !is_alive:
		return
	if shot_cooldown_timer:
		shot_cooldown_timer.paused = true
	var temp_jump
	knockback_dir = sign(global_position.x - player.global_position.x)
	if knockback_dir == 0: 
		knockback_dir = 1.0
	if is_on_floor():
		#///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
		temp_jump =  max((JUMP_VELOCITY * (0.01 * kb_force)) * (1.05-knockback_weight), -300)
		#print(temp_jump, "time")
		if temp_jump < -10:
			velocity.y = temp_jump
	knockback_time = max(0.01,(0.05 * kb_force) * (1.05-knockback_weight))

	if knockback_time > 0.2:
			animated_sprite_2d.play("hurt")
	#///////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	var target_velocity_x = (kb_force * 10.0 * knockback_dir * (1.05-knockback_weight)) 

	
	
	#print(velocity.y, " y         ", knockback_time , " time        ", target_velocity_x , " vel         ", kb_force , "kb force")
	tween = create_tween()
	tween.set_ease(Tween.EASE_OUT)
	tween.set_trans(Tween.TRANS_QUAD)
	tween.tween_property(self, "velocity:x", 0.0, knockback_time).from(target_velocity_x)


	

func die():
	animated_sprite_2d.modulate = Color.WHITE
	
	if shot_cooldown_timer:
		shot_cooldown_timer.paused = true
	is_alive =false
	if tween and tween.is_valid():
		tween.kill()
	$HeadHurtbox/CollisionShape2D.set_deferred("disabled",true)
	$BodyHurtbox/CollisionShape2D.set_deferred("disabled",true)
	if $ProgressBar:
		$ProgressBar.queue_free()
	if current_gun:
		current_gun.queue_free()
	knockback_time = 0
	velocity.x = 0
	hitbox.set_deferred("disabled",true)
	$TerrainBox.set_deferred("disabled",true)
	health_bar.hide()
	if main != null:
		main._add_points(points_value)
		main._add_xp(xp_value)
	animated_sprite_2d.play("die")


	


func _on_hitbox_body_entered(body: Node2D) -> void:
	if not is_alive:
		return
	if(body.has_method("take_damage") and !body.is_in_group("enemy") and !hit_queue.has(body)):
		if body.is_in_group("player"):
			hit_queue.insert(0, body)
		else:
			hit_queue.append(body)
		if !hit_on_cooldown and is_alive:
			try_hit()
		
	
		

	
func _on_hitbox_body_exited(body: Node2D) -> void:
	if not is_alive:
		return
	hit_queue.erase(body)


func try_hit():
	if hit_on_cooldown or !is_alive:
		return
		
	if not hit_queue.is_empty():
		if hit_queue[0].has_method("take_damage") and hit_queue[0].is_alive != false:
			hit_queue[0].take_damage(damage, knockback_apply_force, false, self)
			hit_on_cooldown = true
			animated_sprite_2d.play("attack")
			is_attacking = true
			if jump_on_attack:
				velocity.y = JUMP_VELOCITY/2
			$HitCooldown.start()


func _on_hit_cooldown_timeout() -> void:
	if not is_alive:
		return
	is_attacking = false
	if not is_alive:
		return
	animated_sprite_2d.play("idle")
	if is_alive:
		hit_on_cooldown=false
		try_hit()
	




func _on_animated_sprite_2d_animation_finished() -> void:
	if animated_sprite_2d.animation == "die":
		queue_free()


func _on_inv_frames_timeout() -> void:
	if not is_alive:
		return
	#if hit_iframes:
		#hit_iframes = false
	animated_sprite_2d.modulate = Color.WHITE
		
		


func _on_shot_cooldown_timeout() -> void:
	if not is_alive:
		return
	if not is_ranged:
		shot_cooldown_timer.stop()
	if abs(player.global_position.x - global_position.x) < stop_at_range_to_player + 100:
		current_gun.shoot()
		animated_sprite_2d.play("attack")
		remaining_charge =  charge_duration
		
		


func _on_crosshair_tree_exited() -> void:
	if not is_alive:
		return
	current_gun.crosshair = null
