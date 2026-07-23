extends Node2D
class_name Gun
@export var is_current_gun: bool = false
@onready var gun_sound: AudioStreamPlayer2D = $GunSound
@export var gun_bullet_damage = 25.0
@export var gun_max_range = 0.4
@export var gun_bullet_pierce = 1
@export_range(0, 30) var gun_bullet_speed = 15
@export var gun_bullet_count = 1
@export var gun_fire_rate = 3.0
@export var gun_knockback = 10.0
@export_range(0,2) var gun_rng_max = 0.3
@export var gun_damage_falloff= 1.0
var can_shoot: bool = true
@export_range(0, 360) var arc: float = 2
@onready var barrel: Node2D = $Barrel
@onready var barrel_origin: = barrel.global_position
@onready var gun_sprite: Sprite2D = $GunSprite
@export var mag_size = 20
@export var reload_time = 2.0
@export var has_spread: bool = false
#@onready var ray_cast_2d: RayCast2D 

var bullets_fired = 0
var ready_to_fire = false
@onready var crosshair: Marker2D
var rng 
var is_enemy: bool = false
var gun_base_sound
var gun_sprite_name = "pistol"
var is_reloading: bool = false
var player: CharacterBody2D
var bullet = preload("res://scenes/bullet.tscn")
var reload_bar = preload("res://scenes/reload_bar.tscn")
var player_offset 
var marker_pos: Vector2
@onready var gun_owner
func _ready() -> void:
	if gun_owner.name == "Player":
		crosshair = $"../Marker2D"
		player = get_parent() as CharacterBody2D
		#print(gun_owner.name, " name of gun owner")
		
	else:
		
		player = get_tree().get_first_node_in_group("player")
		#print(player, " playeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeer")
		is_enemy = true
		crosshair = get_parent().find_child("Crosshair")
		#ray_cast_2d = get_parent().find_child("RayCast2D")
		
		#print(crosshair)
	gun_sprite.texture = load("res://assets/images/weapons/%s.png" % gun_sprite_name)
	


func _physics_process(_delta: float) -> void:
	if is_enemy:
		player = get_tree().get_first_node_in_group("player")
	#print(self.is_node_ready() , is_instance_valid(crosshair) ,is_instance_valid(player), player, "enemy: ",is_enemy)
	if self.is_node_ready() and is_instance_valid(crosshair) and is_instance_valid(player):
		if gun_owner == player:
			look_at(get_global_mouse_position())
		else:
			look_at(player.global_position)
		barrel_origin = barrel.global_position
		if(!ready_to_fire):
			ready_to_fire = true
		if (is_enemy):
			#ray_cast_2d.target_position = player.position
			pass
	




func shoot():
	if not ready_to_fire:
		return
	if bullets_fired >= mag_size and !is_reloading:
		weapon_reload()
		return
	if can_shoot and gun_owner != null and !is_reloading:
		#print(gun_owner, " gun owner")
		can_shoot = false
		bullets_fired += 1
		for i in gun_bullet_count:
			rng = randf_range(gun_rng_max/6, gun_rng_max)
			var rng2 = 1 if randf() < 0.5 else -1
			if gun_owner == player:
				player.is_shooting = true
			var bullet_instance = bullet.instantiate()
			bullet_instance.bullet_owner = gun_owner
			bullet_instance.bullet_damage = self.gun_bullet_damage
			bullet_instance.bullet_speed = self.gun_bullet_speed
			bullet_instance.max_range = self.gun_max_range
			bullet_instance.kb_force_bullet = self.gun_knockback
			bullet_instance.pierce = self.gun_bullet_pierce
			bullet_instance.damage_falloff = self.gun_damage_falloff
			bullet_instance.global_position = barrel_origin if barrel_origin else global_position
			if has_spread:
				var deviation = deg_to_rad(arc) / 3.0
				var offset = randfn(0.0, deviation)
				offset = clamp(offset, -arc, arc)
				if gun_owner == player:
					bullet_instance.rotation = crosshair.global_rotation + offset
				else:
					bullet_instance.rotation = self.rotation
			else:
				if gun_bullet_count == 1:
					if gun_owner == player:
						bullet_instance.rotation = crosshair.global_rotation 
					else:
						bullet_instance.rotation = self.rotation
				else:
					var arc_rad = deg_to_rad(arc)
					var increment = arc_rad / (gun_bullet_count)
					
					bullet_instance.global_rotation = (
						crosshair.global_rotation + 
						increment * i - 
						arc_rad/2
						+ (rng2*rng)
					)
			
			get_tree().root.call_deferred("add_child", bullet_instance)
			
			#if(gun_base_sound > 1):
				
			gun_sound.pitch_scale = randf_range(0.9,1.1)
			gun_sound.play()
		await get_tree().create_timer(1.0/gun_fire_rate).timeout
		can_shoot = true
		if gun_owner == player:
			player.is_shooting = false

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("reload") and !is_reloading and bullets_fired != 0 and is_current_gun:
		weapon_reload()

		
	if event.is_action_pressed("debug") :
		#print("    ", is_reloading)
		pass
		
		
func weapon_reload():

	var parent = get_parent()
	#print ("player offset",    player_offset)
	var reload_bar_instance = reload_bar.instantiate()
	gun_owner.get_node("Reloads").add_child(reload_bar_instance)
	
	
	
	var index = parent.reload_table.find(null) # Znajduje pierwszy indeks, gdzie jest null
	if index != -1:
		parent.reload_table[index] = 0
		print("Dodano na indeksie: ", index)
	else:
		print("Tablica jest pełna!")
	#var active_reloads_number = parent.reload_table.filter(func(item): return item != null).size()
		
	reload_bar_instance.start(self, reload_time, index)
	var bar_offset  = reload_bar_instance.position
	reload_bar_instance.position = Vector2(bar_offset.x , bar_offset.y - index  * 10)
	reload_bar_instance.modulate(index)
	return


func free_queue(index):
	if get_parent().reload_table:
		print("removed ", index)
		get_parent().reload_table[index] = null
		print(get_parent().reload_table)
			
