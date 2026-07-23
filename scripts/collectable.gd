extends RigidBody2D
signal collect_apple
@onready var rigid_body_2d: RigidBody2D = $"."
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var timer: Timer = $Timer
@onready var light: PointLight2D = $Light
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var collect_zone: Area2D = $CollectZone


var collected = false
@export var item: Inventory_item
@export var quantity: int = 1
@export var respawn_time: float = 0.0
@export var glowing:bool = true
@export var moveable:bool = false
var player
var spawn_origin: Vector2

func _ready() -> void:
	spawn_origin = global_position
	if glowing:
		light.show()
	else:
		light.hide()
		
	if not moveable:
		rigid_body_2d.freeze = true

	
func _disable() -> void:
	collision_shape_2d.disabled = true
	collected = true
	





func _on_timer_timeout() -> void:
	if collected and respawn_time > 0:
		collision_shape_2d.disabled = false
		animated_sprite_2d.animation = "idle"
		self.position = spawn_origin
		show()
		collected = false


func _on_animated_sprite_2d_animation_finished() -> void:
	if animated_sprite_2d.animation == "got":
		player = get_tree().get_first_node_in_group("player")
		player.collect(item)
		if respawn_time > 0:
			timer.wait_time = respawn_time
			timer.start()
			hide()
		else:
			queue_free()
			print("item removed====================")
		





func _on_collect_zone_body_entered(body: Node2D) -> void:
	if body.name == "Player" and body.is_alive and not collected:
		print (body , " body")
		collected = true
		animated_sprite_2d.animation = "got"
		animated_sprite_2d.play()
		collect_zone.monitoring = false
		emit_signal("collect_apple")
		get_tree().get_first_node_in_group("inventory").insert(item,  quantity)
