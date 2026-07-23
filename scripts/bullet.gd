extends Area2D

var enemies_hit = 0
var bullet_speed = 15
var damage_falloff = 1.0
var kb_force_bullet = 10
var bullet_damage: float = 15
var pierce: int = 1
var max_range: float = 0.4
var is_enemy: bool = false
var bullet_owner
var airtime = 0.0
var player
# Te zmienne zostaną ustawione przez broń w momencie wystrzału!


func _ready() -> void:

	add_to_group("bullet")
	if is_enemy: 
		player = get_tree().get_first_node_in_group("player")

func _physics_process(delta: float) -> void:
	position += (Vector2.RIGHT * bullet_speed).rotated(rotation)
	airtime += delta
	
	# Używamy własnej, bezpiecznej zmiennej
	if airtime > max_range:
		queue_free()

func _on_visible_on_screen_enabler_2d_screen_exited() -> void:
	queue_free()

func _on_area_entered(area: Area2D) -> void:
	#print("area: ",area.get_parent().name, area.get_parent()," owner: ",bullet_owner)
	player = get_tree().get_first_node_in_group("player")

	if area.has_method("take_damage") and area.get_parent() != bullet_owner or area.get_parent().name == "Player":
		#print(area.get_parent().name)
		if area.get_parent().name == "Player":
			player.take_damage(max(0,(bullet_damage-airtime*damage_falloff)), kb_force_bullet, false, self)
			return

		#print("hit area", enemies_hit, "  ", pierce)
		#print("damage", bullet_damage, " falloff  ", airtime*damage_falloff, " final  ", max(0,(bullet_damage-airtime*damage_falloff)))
		area.take_damage(max(0,(bullet_damage-airtime*damage_falloff)), kb_force_bullet)
		enemies_hit += 1
		if enemies_hit >= self.pierce:
			#print("freed", enemies_hit, "  ", pierce)
			queue_free()

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and is_enemy:
		#print(body, " shot!!!!!!")
		pass

	if  not body.is_in_group("player") and  not body.is_in_group("enemy"):
		if body.has_method("take_damage"):
			#print("hit body")
			body.take_damage(max(0,(bullet_damage-airtime*damage_falloff)), kb_force_bullet)
			queue_free()
		else:
			queue_free()
