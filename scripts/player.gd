extends CharacterBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var hitbox: Area2D = $Hurtbox
@onready var health_bar: Node2D = $HealthBar


const SPEED = 400.0
const JUMP_VELOCITY = -800.0
var alive = true
var can_move = true
var landed: bool = true
var attacking: bool = false
var stare: bool = false
var hitbox_offset: Vector2
var damage = 45
var health = 100.0

func _ready() -> void:
	hitbox_offset = hitbox.position
	

func _physics_process(delta: float) -> void:
	health_bar.update_health(health)
	if !alive:
		return
	
	hitbox.monitoring = false 
	
	if Input.is_action_pressed("lock"):
		stare = true
	else:
			stare = false
	
	update_hitbox_offset()
	if Input.is_action_just_pressed("attack") and !attacking:
		attack()
	

	
	if is_on_floor():
		if !landed:
			landed = true
			

	if !attacking:
		if velocity.x > 1 or velocity.x < -1:
			animated_sprite_2d.play("running")
		else:
			if velocity.y > 1 or velocity.y < -1:
				animated_sprite_2d.play("jump")
			else:
					animated_sprite_2d.play("idle")
	
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	if can_move and !attacking:
		if Input.is_action_just_pressed("jump") and landed == true :
			landed = false
			velocity.y = JUMP_VELOCITY
		

	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	if !stare:
		if direction == 1.0:
			animated_sprite_2d.flip_h = false
		elif direction == -1.0:
				animated_sprite_2d.flip_h = true
	
	move_and_slide()

			
			
func die() -> void:
	alive = false
	can_move = false
	animated_sprite_2d.animation = "die"
	
func attack() -> void:
	hitbox.monitoring = true
	attacking = true
	can_move = false
	animated_sprite_2d.play("attack")


func _on_animated_sprite_2d_animation_finished() -> void:
	if attacking:
		attacking = false
		can_move = true

		
func update_hitbox_offset() -> void:
	var direction := Input.get_axis("left", "right")
	var x := hitbox_offset.x
	var y := hitbox_offset.y
	var left: bool
	var right: bool
	if direction == 1.0:
		right = true
		left = false

	if direction == -1.0:
		left = true
		right = false


	if right and !stare:
		hitbox.position = Vector2(x,y)
	else:
		if left and !stare:
			hitbox.position = Vector2(-x,y)

	
func _on_hurtbox_body_entered(body: Node2D) -> void:
	if body.has_method("take_damage"):
		body.take_damage(damage)
