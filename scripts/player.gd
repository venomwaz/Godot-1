extends CharacterBody2D
class_name Player
# --- WĘZŁY ---
@onready var weapon_ui
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var hitbox_punch_tip: GenericHitbox = $HitboxPunchTip
@onready var hitbox_punch: GenericHitbox = $HitboxPunch
@onready var health_bar: Node2D = $HealthBar
@onready var halo: PointLight2D = $Halo
@onready var short_animation_timer: Timer = $ShortAnimationTimer

@onready var die_sfx: AudioStreamPlayer2D = $DieSFX
@onready var hurt_sfx: AudioStreamPlayer2D = $HurtSFX
var tween
@onready var current_gun: Node2D
var current_gun_index: int = 0
var guns: Array[Node2D] = []
@onready var marker_2d: Marker2D = $Marker2D
@onready var terrainbox: CollisionShape2D = $Terrainbox
@onready var standup_check_box: GenericHitbox = $Can_standup
var gun = preload("res://scenes/base_gun.tscn")
@onready var leftRaycast: RayCast2D = $Raycasts/LeftRaycast
@onready var middleRaycast: RayCast2D = $Raycasts/MiddleRaycast
@onready var rightRaycast: RayCast2D = $Raycasts/RightRaycast
@onready var inv_frames: Timer = $InvFrames
@onready var camera: Camera2D = $Camera2D

var knockback_time := 0.0
var knockback_stoppage: float = 0.0
var knockback_dir: float = 0.0
var last_scroll_time: int = 0
var scroll_cooldown: int = 100


# --- EKSPORTY ---
@export var inv: Inventory
@export var SPEED: float = 400.0
@export var punch_damage: float = 10.0
var temp_punch_damage: float = punch_damage
@export var health: float = 100.0
@export var max_hp: float = 100.0 
var reload_table = [null, null, null, null, null, null, null, null, null, null]
var zoom_min = Vector2(0.01, 0.01)
var zoom_max = Vector2(2.5, 2.5)
var zoom_speed = Vector2(0.1, 0.1)
# --- STAŁE ---
const JUMP_VELOCITY: float = -800.0
const correctionAmount: float = 1.5
var knockback: Vector2 = Vector2.ZERO
var jetpack_rampup = 0.0
var knockback_timer = 0.0
var jetpack_fuel = 100.0
# --- STAN GRACZA ---
var y_offset: float = 0.0
var request_speed_update: bool = false
var reduce_on_land: bool = false
var is_alive: bool = true
var is_knocked_back: bool = false
var landed: bool = true
var can_stand_back_up: bool = true
var can_move: bool = true
var can_jump: bool = true
var queue_jump: bool = false
var is_punching: bool = false
var is_able_to_punch: bool = true
var is_shooting: bool = false
var is_crawling: bool = false
var is_staring: bool = false
var is_gunman: bool = true
var god_mode: bool = false
var stop_animations: bool = false


var hit_iframes = false
@onready var punch_cooldown: Timer = $PunchCooldown

var hitbox_offset: Vector2
var gun_offset: Vector2
var terrain_offset: Vector2



signal wall_entered
signal wall_exited

@export var flip_h: bool: set = set_flip_h

@export_group("Horizontal Movement")
@export var max_speed: float
@export_range(1.0, 5.0) var max_h_velocity_ratio: float # Multiplied by max_speed

@export_subgroup("On Floor")
@export_range(0.0, 1.0) var running_acc_time: float
@export_range(0.0, 1.0) var running_dec_time: float

@export_subgroup("In Air")
@export_range(0.0, 1.0) var jumping_acc_time: float
@export_range(0.0, 1.0) var jumping_dec_time: float
@export_range(0.0, 1.0) var falling_acc_time: float
@export_range(0.0, 1.0) var falling_dec_time: float

@export_group("Vertical Movement")
@export_subgroup("Gravity")
@export_range(1.0, 2.0) var jump_not_held_gravity_ratio: float
@export_range(1.0, 2.0) var down_held_gravity_ratio: float
@export var gravity_limit: float
@export_range(1.0, 2.0) var down_held_gravity_limit_ratio: float

@export_subgroup("Jump")
@export var jump_height: float
@export_range(0.0, 1.0) var jump_time_to_peak: float
@export_range(0.0, 1.0) var jump_time_to_land: float
@export_range(1.0, 5.0) var max_up_velocity_ratio: float # Multiplied by jump_velocity
@export var jump_peak_boost: float # Boost applied to horizontal velocity after reaching jump peak
@export_range(0.0, 1.0) var jump_peak_gravity_ratio: float
@export var corner_correction_distance: int
@export var oneway_platform_assist_distance: int

@export_group("On Wall")
@export_subgroup("Wall Slide")
@export var max_wall_slide_speed: float
@export_range(1.0, 2.0) var down_held_wall_slide_ratio: float
@export_range(0.0, 1.0) var wall_slide_acc_time: float # Downward acceleration

@export_subgroup("Wall Jump")
@export_range(0.0, 1.0) var wall_jump_v_velocity_ratio: float # Multiplied by jump_velocity
@export var wall_jump_h_velocity: float
# Horizontal acceleration/deceleration after wall jumping.
@export_range(0.0, 1.0) var wall_jumping_acc_time: float
@export_range(0.0, 1.0) var wall_jumping_dec_time: float
@export_range(0.0, 1.0) var wall_jumping_towards_wall_dec_time: float # While the player is moving towards the wall

@export_group("Dash")
@export var dash_speed: float
@export var dash_distance: float
@export var after_dash_speed: float
@export_range(0.0, 1.0) var after_dash_gravity_ratio: float

@export_group("Animation")
@export_range(-90.0, 90.0, 0.1, "degrees") var max_move_skew: float
@export_range(0.0, 1.0) var shape_rescale_weight: float

@export_subgroup("Squash")
@export_range(1.0, 2.0) var squash_width_scale_at_rest: float
@export_range(1.0, 2.0) var squash_width_scale_at_max_fall: float
@export_range(0.0, 1.0) var squash_height_scale_at_rest: float
@export_range(0.0, 1.0) var squash_height_scale_at_max_fall: float

@export_subgroup("Stretch")
@export_range(0.0, 1.0) var stretch_width_scale: float
@export_range(1.0, 2.0) var stretch_height_scale: float

var dash_allowed: bool = false
var _on_wall: bool = false: # This variable mustn't be edited manually
	set(value):
		if value != _on_wall:
			if value:
				wall_entered.emit()
			else:
				wall_exited.emit()
		
		_on_wall = value

@onready var jump_velocity: float = -(2.0 * jump_height) / jump_time_to_peak
@onready var max_up_velocity: float = jump_velocity * max_up_velocity_ratio
@onready var max_h_velocity: float = max_speed * max_h_velocity_ratio
@onready var jumping_gravity: float = (2.0 * jump_height) / (jump_time_to_peak * jump_time_to_peak)
@onready var falling_gravity: float = (2.0 * jump_height) / (jump_time_to_land * jump_time_to_land)

@onready var state_machine: StateMachine = $StateMachine as StateMachine
@onready var jump_peak_gravity_timer: Timer = %JumpPeakGravity as Timer
@onready var jump_coyote_timer: Timer = %JumpCoyote as Timer
@onready var jump_buffer_timer: Timer = %JumpBuffer as Timer
@onready var wall_jump_coyote_timer: Timer = %WallJumpCoyote as Timer
@onready var wall_jump_buffer_timer: Timer = %WallJumpBuffer as Timer
@onready var dash_cooldown_timer: Timer = %DashCooldown as Timer
@onready var after_dash_gravity_timer: Timer = %AfterDashGravity as Timer




func get_facing_dir() -> float:
	return -1.0 if flip_h else 1.0

func set_flip_h(value: bool) -> void:
	if not is_node_ready():
		await ready
	

func update_flip_h() -> void:
	var h_input_dir: float = signf(get_input_vector().x)
	
	if h_input_dir:
		flip_h = h_input_dir != 1.0

func get_input_vector() -> Vector2:
	return Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")

func apply_movement(delta: float, acc_time: float, dec_time: float) -> void:
	var speed_dir: float = max_speed * get_input_vector().x
	var h_velocity_dir: float = signf(velocity.x)
	var apply_acc: bool = (
			h_velocity_dir == 0.0
			or (velocity.x - speed_dir) * h_velocity_dir <= 0.0
	)
	
	var step: float = max_speed / (acc_time if apply_acc else dec_time)
	
	velocity.x = move_toward(velocity.x, speed_dir, step * delta)
	velocity.x = clampf(velocity.x, -max_h_velocity, max_h_velocity)




func get_default_gravity() -> float:
	return falling_gravity if velocity.y >= 0.0 else jumping_gravity

func calculate_gravity() -> float:
	return get_default_gravity() * (
			jump_peak_gravity_ratio if not jump_peak_gravity_timer.is_stopped()
			else after_dash_gravity_ratio if not after_dash_gravity_timer.is_stopped()
			else jump_not_held_gravity_ratio if not Input.is_action_pressed("jump")
			else down_held_gravity_ratio if Input.is_action_pressed("down") and velocity.y > 0
			else 1.0
	)

func calculate_gravity_limit() -> float:
	return gravity_limit * (
			down_held_gravity_ratio if Input.is_action_pressed("ui_down") and velocity.y > 0
			else 1.0
	)

func jump() -> void:
	velocity.y = jump_velocity
	apply_stretch()

func try_jump() -> void:
	if Input.is_action_just_pressed("jump"):
		jump()

func try_coyote_jump() -> void:
	if not jump_coyote_timer.is_stopped():
		try_jump()

func try_jump_buffer_timer() -> void:
	if Input.is_action_just_pressed("jump"):
		jump_buffer_timer.start()

func try_buffer_jump() -> void:
	if not jump_buffer_timer.is_stopped():
		jump()

func stop_jump_timers() -> void:
	jump_coyote_timer.stop()
	jump_buffer_timer.stop()
	wall_jump_coyote_timer.stop()
	wall_jump_buffer_timer.stop()

func get_last_wall_dir() -> float:
	return -signf(get_wall_normal().x)

func apply_wall_slide(delta: float) -> void:
	var step: float = max_wall_slide_speed / wall_slide_acc_time
	velocity.y = move_toward(velocity.y, calculate_wall_slide_speed(), step * delta)

func can_wall_slide() -> bool:
	# Can wall slide if the player is touching the wall and moving towards it.
	return is_on_wall() and get_input_vector().x * get_last_wall_dir() > 0

func try_wall_slide() -> void:
	if can_wall_slide():
		state_machine.activate_state_by_name("WallSlideState")

func calculate_wall_slide_speed() -> float:
	return max_wall_slide_speed * (
			down_held_wall_slide_ratio if Input.is_action_pressed("down")
			else 1.0
	)

func wall_jump() -> void:
	var wall_jump_dir: float = -get_last_wall_dir()
	
	velocity.y = jump_velocity * wall_jump_v_velocity_ratio
	velocity.x = wall_jump_h_velocity * wall_jump_dir
	apply_stretch()
	
	state_machine.activate_state_by_name("WallJumpState")

func try_wall_jump(ignore_wall: bool = false) -> void:
	if Input.is_action_just_pressed("jump") and (is_on_wall() or ignore_wall):
		wall_jump()

func try_coyote_wall_jump() -> void:
	if not wall_jump_coyote_timer.is_stopped():
		try_wall_jump(true)

func try_wall_jump_buffer_timer() -> void:
	if Input.is_action_just_pressed("jump"):
		wall_jump_buffer_timer.start()

func _on_wall_entered() -> void:
	if not wall_jump_buffer_timer.is_stopped():
		wall_jump()

func _on_wall_exited() -> void:
	if velocity.y > 0:
		wall_jump_coyote_timer.start()

func calculate_wall_jumping_dec_time() -> float:
	var h_input_dir: float = signf(get_input_vector().x)
	
	return (
			wall_jumping_towards_wall_dec_time if h_input_dir == get_last_wall_dir()
			else wall_jumping_dec_time
	)

func can_dash() -> bool:
	return dash_allowed and dash_cooldown_timer.is_stopped()

func try_dash() -> void:
	if Input.is_action_just_pressed("dash") and can_dash():
		state_machine.activate_state_by_name("DashState")

func try_corner_correction(delta: float) -> void:
	var v_motion: Vector2 = Vector2(0.0, velocity.y * delta)
	
	if not test_move(global_transform, v_motion):
		return
	
	# Multiplied by 2 so each offset increments by 0.5 instead of 1.0.
	for offset_step: int in range(1, corner_correction_distance * 2 + 1):
		var offset: float = offset_step / 2.0
	
		for dir: float in [-1.0, 1.0]:
			var h_offset: Vector2 = Vector2(offset * dir, 0)
			var test_transform: Transform2D = global_transform.translated(h_offset)
			
			if not test_move(test_transform, v_motion):
				translate(h_offset)
				
				# Stop the player if they are moving opposite to the corner's direction.
				if velocity.x * dir < 0.0:
					velocity.x = 0.0
				
				return

func try_oneway_platform_assist() -> void:
	pass
	
	#if test_move(global_transform, Vector2.DOWN):
		#return
	#
	## Multiplied by 2 so each offset increments by 0.5 instead of 1.0.
	#for offset_step: int in range(oneway_platform_assist_distance * 2 + 1):
		#var offset: float = offset_step / 2.0
		#var v_offset: Vector2 = Vector2.UP * offset
		#
		#var test_transform: Transform2D = global_transform.translated(v_offset)
		#
		#if test_move(test_transform, Vector2.DOWN):
			## Make sure the player doesn't get stuck.
			#if not test_move(test_transform, Vector2.UP):
				#translate(v_offset)
			#
			#return

func apply_move_anim() -> void:
	pass

	

func update_shape_scale(delta: float) -> void:
	pass

func apply_squash() -> void:
	pass
func apply_stretch() -> void:
	pass



func _ready() -> void:
	weapon_ui = get_tree().get_first_node_in_group("ui")
	hitbox_offset = hitbox_punch.position
	add_gun(5, 1, 1, 0.5,15, 2, 1, 1, 1, 10)
	current_gun = $Gun
	if(current_gun):
		gun_offset = current_gun.position
		
	terrain_offset = terrainbox.position
	add_to_group("player")


func _process(delta: float) -> void:
	if knockback_time > 0:
		knockback_time-=delta
		move_and_slide()
		return
	elif is_knocked_back:
		is_knocked_back = false

		
		
	if request_speed_update:
		if(landed):
			if(reduce_on_land):
				punch_damage = temp_punch_damage
				SPEED /= 4
				punch_damage /= 3
				temp_punch_damage = punch_damage
				standup_check_box.monitoring = true
				request_speed_update = false
			else:
				
				
				SPEED *= 4
				punch_damage *= 3
				temp_punch_damage = punch_damage
				standup_check_box.monitoring = false
				request_speed_update  = false

func take_damage(damage: float, force: float, _critical_hit: bool, body: Node2D) -> void:
	if god_mode:
		return
	if !hit_iframes:
		health -= damage
		hurt_sfx.play()
		print(health)
		if health <= 0:
			die()
			return
		animated_sprite_2d.modulate = Color(1.0, 0.0, 0.0, 0.824)
		inv_frames.start()
		hit_iframes = true
		apply_knockback( body ,force)
		
			#await get_tree()._load_level(0)
	else: return
		
func _on_timer_timeout() -> void:
	if hit_iframes:
		hit_iframes = false
		animated_sprite_2d.modulate = Color.WHITE

func _physics_process(delta: float) -> void:
	_on_wall = is_on_wall()

	if not is_alive:
		apply_gravity(delta)
		return 

	handle_input()
	apply_gravity(delta)
	handle_movement()
	handle_flipping_and_hitbox()
	update_animations()
	
	move_and_slide()
	health_bar.update_health(health, max_hp)

# --- MECHANIKI INPUTU ---
func handle_input() -> void:
	if is_knocked_back:
		return
	
	
	if Input.is_action_just_pressed("switch_to_meele") and !request_speed_update:
		if is_gunman:
			is_gunman = false
			punch_damage *= 2
			current_gun.hide()
		else:
			is_gunman = true
			punch_damage /= 2
			current_gun.show()
			
		
	
	# Celowanie
	marker_2d.look_at(get_global_mouse_position())
	if Input.is_action_pressed("zoom_out") and camera.zoom > zoom_min:
		camera.zoom -= zoom_speed
	elif Input.is_action_pressed("zoom_in") and camera.zoom < zoom_max :
		camera.zoom += zoom_speed
	# Strzelanie i Atak
	if Input.is_action_pressed("shoot") and is_gunman and not is_punching:
		shoot()

		

	if Input.is_action_just_pressed("crawl") and not is_punching and not request_speed_update:
		if(is_crawling):
			if can_stand_back_up:
				is_crawling = false
				can_jump = true
				request_speed_update = true
				reduce_on_land = false
				#terrainbox.rotate(deg_to_rad(90))
				#terrainbox.rotation_degrees = 90
			
		else:
			is_crawling = true
			#print("Dmg ", punch_damage, "Temp ", temp_punch_damage )
			temp_punch_damage = punch_damage
			punch_damage *= 4
			request_speed_update = true
			reduce_on_land = true
			can_jump = false
			#terrainbox.rotate(deg_to_rad(90))
			#terrainbox.rotation_degrees = 0
	
		
	
	if Input.is_action_just_pressed("attack") and not is_punching and is_alive and not is_knocked_back and is_able_to_punch:
		attack()
		
	# Lockowanie wzroku (is_staring)
	is_staring = Input.is_action_pressed("lock")


func _input(event):
	
	if event is InputEventMouseButton:
		if Time.get_ticks_msec() - last_scroll_time < scroll_cooldown:
			return 
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			if event.shift_pressed:
				camera.zoom += zoom_speed
				return
			last_scroll_time = Time.get_ticks_msec()
			
			#print(guns.size(), "up", current_gun_index+1)
			if guns.size() > current_gun_index+1:
				equip_gun(current_gun_index+1)
			else:
				equip_gun(0)
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			if event.shift_pressed:
				camera.zoom -= zoom_speed
				return
			last_scroll_time = Time.get_ticks_msec()
			#print(current_gun_index - 1, "down")
			if current_gun_index - 1 >= 0:
				equip_gun(current_gun_index-1)
			else:
				equip_gun(guns.size()-1)


# --- RUCH I FIZYKA ---
func apply_gravity(delta: float) -> void:
	if not is_on_floor():
		velocity.y += calculate_gravity() * delta
		velocity.y = clampf(velocity.y, max_up_velocity, calculate_gravity_limit())
	else:
		landed = true

func handle_movement() -> void:
	if is_knocked_back:
		return
	if (landed and is_on_floor_only() and jetpack_fuel < 100) or god_mode:
		jetpack_fuel = min(jetpack_fuel + 0.5, 100.0)
		
	if Input.is_action_just_pressed("godmode"):
		god_mode = !god_mode
		halo.visible = god_mode
		print("god mode:", god_mode)
		
	if Input.is_action_pressed("jetpack") and jetpack_fuel> 0 and !is_crawling:
		print(jetpack_fuel)
		if jetpack_rampup > -200:
			jetpack_rampup -= 15
		velocity.y = -100 + jetpack_rampup
		jetpack_fuel -= 1
		
	if Input.is_action_just_released("jetpack"):
		jetpack_rampup = 0
		
	if true:
		if Input.is_action_just_pressed("weapon1"):
			if guns.size()-1 >= 0 and guns[0] != null and is_instance_valid(guns[0]):
				equip_gun(0)
		if Input.is_action_just_pressed("weapon2"):
			if guns.size()-1 >= 1 and guns[1] != null and is_instance_valid(guns[1]):
				equip_gun(1)
		if Input.is_action_just_pressed("weapon3"):
			if guns.size()-1 >= 2 and guns[2] != null and is_instance_valid(guns[2]):
				equip_gun(2)
		if Input.is_action_just_pressed("weapon4"):
			if guns.size()-1 >= 3 and guns[3] != null and is_instance_valid(guns[3]):
				equip_gun(3)
		if Input.is_action_just_pressed("weapon5"):
			if guns.size()-1 >= 4 and guns[4] != null and is_instance_valid(guns[4]):
				equip_gun(4)
		if Input.is_action_just_pressed("weapon6"):
			if guns.size()-1 >= 5 and guns[5] != null and is_instance_valid(guns[5]):
				equip_gun(5)
	
	if not can_move:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		return
	
	if landed and queue_jump:
		velocity.y = JUMP_VELOCITY
		landed = false
		queue_jump = false
		
	if velocity.y < 0 and leftRaycast.is_colliding() and !rightRaycast.is_colliding() and !middleRaycast.is_colliding():
		position.x += correctionAmount
		if velocity.y < 0 and !leftRaycast.is_colliding() and rightRaycast.is_colliding() and !middleRaycast.is_colliding():
			position.x -= correctionAmount
		
	if Input.is_action_just_pressed("jump") and can_jump:
		if landed:
			velocity.y = JUMP_VELOCITY
			landed = false
		elif velocity.y > 600:
			queue_jump = true
		
		
	# Poruszanie na boki
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

# --- WIZUALIA I HITBOXY ---
func handle_flipping_and_hitbox() -> void:
	
	var direction := Input.get_axis("left", "right")
	if direction != 0 and !is_staring:
		animated_sprite_2d.flip_h = (direction == -1.0)
	if is_crawling:
		y_offset = 5
	else:
		y_offset = 0
		
		if animated_sprite_2d.flip_h:
			hitbox_punch_tip.rotation = deg_to_rad(0)
			hitbox_punch.position = Vector2(-hitbox_offset.x+30, hitbox_offset.y + y_offset * 5)
			terrainbox.position = Vector2(-terrain_offset.x, terrain_offset.y + y_offset * 44)
		else:
			hitbox_punch_tip.rotation = deg_to_rad(180)
			hitbox_punch.position = Vector2(hitbox_offset.x, hitbox_offset.y + y_offset * 5)
			terrainbox.position = Vector2(terrain_offset.x, terrain_offset.y + y_offset * 3.5)
	#else:
		#if animated_sprite_2d.flip_h:
			#hitbox_punch.position = Vector2(-hitbox_offset.x+30, hitbox_offset.y + 25)
			#hitbox_punch_tip.rotation = 180
			#current_gun.position = Vector2(-gun_offset.x-15, gun_offset.y +30)
			#terrainbox.position = Vector2(-terrain_offset.x, terrain_offset.y+18.5)
		#else:
			#hitbox_punch.position = Vector2(hitbox_offset.x, hitbox_offset.y + 25)
			#hitbox_punch_tip.rotation = 0
			#current_gun.position = Vector2(gun_offset.x+15, gun_offset.y +30)
			#terrainbox.position = Vector2(terrain_offset.x, terrain_offset.y+18.5)
			
	if global_position.x >= get_global_mouse_position().x:
		current_gun.position = Vector2(-gun_offset.x-25, gun_offset.y+5 + y_offset * 4)
		current_gun.get_node("GunSprite").flip_v = true
	else:
		current_gun.position = Vector2(gun_offset.x+25, gun_offset.y+5 + y_offset * 4)
		current_gun.get_node("GunSprite").flip_v = false
		
		

func update_animations() -> void:
	# Priorytet 1: Animacje akcji przerywają wszystko inne
	if is_knocked_back or stop_animations:
		return



	#if(!is_gunman):
		#if(!is_crawling):
			#if !landed:
				#animated_sprite_2d.play("jump")
			#elif abs(velocity.x) > 1.0:
				#animated_sprite_2d.play("running")
			#else:
				#animated_sprite_2d.play("idle")
		#else:
			#if abs(velocity.x) > 1.0:
				#animated_sprite_2d.play("running_crawl")
			#else:
				#animated_sprite_2d.play("idle_crawl")
	#else:
		#if(!is_crawling):
			#if !landed:
				#animated_sprite_2d.play("jump_gun")
			#elif abs(velocity.x) > 1.0:
				#animated_sprite_2d.play("running_gun")
			#else:
				#animated_sprite_2d.play("idle_gun")
		#else:
			#if abs(velocity.x) > 1.0:
				#animated_sprite_2d.play("running_crawl_gun")
			#else:
				#animated_sprite_2d.play("idle_crawl_gun")


# --- AKCJE ---
func shoot() -> void:
	if current_gun and current_gun.has_method("shoot"):
		is_shooting = true
		stop_animations = true
		current_gun.shoot()
		animated_sprite_2d.flip_h = get_global_mouse_position().x < global_position.x
		if abs(velocity.y) > 0.01:
			short_animation("jump_shoot", 0.05)
		else:
			if abs(velocity.x)>0.01:
				short_animation("shoot_running", 0.05)
			else:
				short_animation("shoot", 0.05)

func attack() -> void:
	hitbox_punch.monitoring = true
	hitbox_punch_tip.monitoring = true
	is_punching = true
	punch_cooldown.start()
	if is_crawling:
		short_animation("attack_crawl", 0.2)
	else:
		short_animation("attack", 0.2)
	

func die() -> void:
	if is_alive:
		die_sfx.play()
		is_alive = false
		velocity = Vector2.ZERO
		animated_sprite_2d.play("die")
		hitbox_punch.queue_free() 
		hitbox_punch_tip.queue_free()
		is_alive = false




# --- UPGRADES ---
func damage_up(amount: float) -> void: punch_damage += amount
func hp_up(amount: float) -> void: max_hp += amount; health = max_hp
func speed_up(amount: float) -> void: SPEED += amount
func collect(item) -> void: inv.insert(item)


#func change_gun(ng_damage, ng_bullet_count, ng_pierce, ng_max_range,speed, ng_fire_rate, falloff, ng_arc, ng_rng, ng_knockback, gun_sprite = "pistol"):
	#var old_gun = get_tree().get_first_node_in_group("gun")
	#guns[0] = old_gun 
	#if is_instance_valid(old_gun):
		#old_gun.queue_free()
		##
	#var new_gun = gun.instantiate()
	#new_gun.gun_sprite_name = gun_sprite
	#new_gun.gun_bullet_damage = ng_damage
	#new_gun.gun_bullet_count = ng_bullet_count
	#new_gun.gun_bullet_pierce = ng_pierce
	#new_gun.gun_bullet_speed = speed
	#new_gun.gun_fire_rate = ng_fire_rate
	#new_gun.gun_knockback = ng_knockback
	#new_gun.gun_rng_max = ng_rng
	#new_gun.arc = ng_arc
	#new_gun.gun_max_range = ng_max_range
	#new_gun.gun_damage_falloff = falloff
	#current_gun = new_gun
	#guns[1] = current_gun 
	#print(guns)
	#add_child(current_gun)

func add_gun(ng_damage, ng_bullet_count, ng_pierce, ng_max_range, speed, ng_fire_rate, falloff, ng_arc, ng_rng, ng_knockback, mg_size= 20, rel_time = 2.0,  gun_sprite = "pistol", has_spread = false) -> void:
	if guns.size()>5:
		return
	
	var new_gun = gun.instantiate()
	new_gun.gun_owner = self
	new_gun.gun_sprite_name = gun_sprite
	new_gun.gun_bullet_damage = ng_damage
	new_gun.gun_bullet_count = ng_bullet_count
	new_gun.gun_bullet_pierce = ng_pierce
	new_gun.gun_bullet_speed = speed
	new_gun.gun_fire_rate = ng_fire_rate
	new_gun.gun_knockback = ng_knockback
	new_gun.gun_rng_max = ng_rng
	new_gun.arc = ng_arc
	new_gun.gun_max_range = ng_max_range
	new_gun.gun_damage_falloff = falloff
	new_gun.mag_size = mg_size
	new_gun.reload_time = rel_time
	new_gun.has_spread = has_spread
	
	
	# Dodajemy broń do drzewa i do tablicy
	add_child(new_gun)
	guns.append(new_gun)
	
	# Wyposażamy nowo podniesioną broń (ostatni element tablicy)
	equip_gun(guns.size() - 1)
	if weapon_ui:
		weapon_ui.add_slot()
	
func equip_gun(index: int) -> void:
	if index < 0 or index >= guns.size():
		return
	if(is_instance_valid(current_gun)):
		current_gun.is_current_gun = false
	for g in guns:
		#print(g.name, "     and ", g.is_current_gun)
		g.hide()
		g.set_process(false)
		g.set_physics_process(false)
	current_gun_index = index
	current_gun = guns[current_gun_index]
	current_gun.ready_to_fire = false
	if is_gunman:
		current_gun.show()
	current_gun.set_process(true)
	current_gun.set_physics_process(true)
	current_gun.is_current_gun = true
	#print(" finally   ", current_gun.name, " finally    and ", current_gun.is_current_gun)
	if weapon_ui:
		weapon_ui.update_ui()
	#print(guns)


# Skrócona i bezpieczna funkcja do ulepszeń broni
func _upgrade_gun_property(property: String, amount: float) -> void:
	if is_instance_valid(current_gun) and property in current_gun:
		current_gun.set(property, current_gun.get(property) + amount)
		print(current_gun.get(property))
	else:
		print("Błąd ulepszenia broni: ", property)
		
		

				

func cld_dwn(amount: float) -> void: _upgrade_gun_property("gun_fire_rate", amount)
func mat_up(amount: float) -> void: _upgrade_gun_property("gun_bullet_damage", amount)
func rang_up(amount: float) -> void: _upgrade_gun_property("gun_max_range", amount)
func pir_up(amount: float) -> void: _upgrade_gun_property("gun_bullet_pierce", amount)


func _on_can_standup_body_entered(body: Node2D) -> void:
	if is_crawling  and body.name == "TileMapLayer":
		can_stand_back_up = false
		#print("blocked")




func _on_can_standup_body_exited(body: Node2D) -> void:
	if is_crawling and body.name == "TileMapLayer":
		can_stand_back_up = true
		#print("exited")

func short_animation(animation_name: String, time: float = 0.2) -> void:
	stop_animations = true
	short_animation_timer.wait_time = time
	if animation_name == null:
		return
	animated_sprite_2d.play(animation_name)
	short_animation_timer.start()
	

func apply_knockback(body: Node2D, kb_force: float) -> void:
	is_knocked_back = true
	knockback_dir = sign(self.global_position.x - body.global_position.x)
	if knockback_dir == 0: 
		knockback_dir = 1.0
	knockback_time = kb_force / 60
	animated_sprite_2d.play("hurt")
	var target_velocity_x = (kb_force * 5.0 * knockback_dir) 
	tween = create_tween()
	tween.set_ease(Tween.EASE_OUT)
	tween.set_trans(Tween.TRANS_QUAD)
	tween.tween_property(self, "velocity:x", 0.0, knockback_time).from(target_velocity_x)


func _on_punch_cooldown_timeout() -> void:
	is_punching = false

	


func _on_short_animation_timer_timeout() -> void:
	if !is_alive:
		return
	##animated_sprite_2d.play("idle")
	#stop_animations = false
	#hitbox_punch.monitoring = false
	#hitbox_punch_tip.monitoring = false 
	#is_shooting = false
	##print("finished animation")
	#
