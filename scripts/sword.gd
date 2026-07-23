extends Area2D
@export var min_slash_speed: float = 1000.0 # Prędkość wymagana do zadania obrażeń
@export var damage: int = 10
@export var max_trail_length: int = 5
@onready var trail: Line2D = $Trail
@export var max_range: float = 190.0 
@onready var player: CharacterBody2D = $".."
var last_position: Vector2
var is_slashing: bool = false
@onready var sprite_2d: Sprite2D = $Sprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	trail.top_level = true 
	last_position = global_position

func _physics_process(delta: float) -> void:
	if player.is_knocked_back or not player.is_alive:
		if trail.get_point_count() > 0:
			trail.remove_point(0)
			return
	if player.is_gunman:
		hide()
		self.monitoring = false
	else:
		show()
		self.monitoring = true
	if not is_instance_valid(player):
		push_warning("Brak referencji do gracza w MouseSword!")
		return
	look_at(get_global_mouse_position())
	var current_mouse_pos = get_global_mouse_position()
	var player_pos = player.global_position
	var direction_vector = current_mouse_pos - player_pos
	var clamped_vector = direction_vector.limit_length(max_range)
	var target_position = player_pos + clamped_vector
	var distance = target_position.distance_to(last_position)
	var speed = distance / delta
	is_slashing = speed > min_slash_speed
	global_position = target_position
	last_position = target_position
	_update_trail(target_position)

func _update_trail(new_pos: Vector2) -> void:
	trail.add_point(new_pos)
		# Usuwamy najstarszy punkt, jeśli smuga jest za długa
	if trail.get_point_count() > max_trail_length:
		trail.remove_point(0)
		
	# Jeśli myszka stoi w miejscu (nie tniemy), skracamy smugę, żeby zniknęła
	if not is_slashing and trail.get_point_count() > 0:
		trail.remove_point(0)


func _on_area_entered(area: Area2D) -> void:

	if area.has_method("take_damage") and is_slashing:
		area.take_damage(damage, 0)
		#Engine.time_scale = 0.1
		#await get_tree().create_timer(0.1, true, false, true).timeout
		#Engine.time_scale = 1.0
		
	


func _on_body_entered(body: Node2D) -> void:
	if body.has_method("take_damage") and is_slashing and !body.is_in_group("enemy"):
		body.take_damage(damage, 0)
