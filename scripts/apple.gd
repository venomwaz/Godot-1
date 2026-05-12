extends Area2D
signal collect_apple
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
var collected = false



func _on_body_entered(body: Node2D) -> void:
		animated_sprite_2d.animation = "got"
		animated_sprite_2d.play()
		if body.name == "Player" and body.alive:
			emit_signal("collect_apple")
			call_deferred("_disable")
	
func _disable() -> void:
	collision_shape_2d.disabled = true
	collected = true





func _on_timer_timeout() -> void:
	print("time")
	if collected:
		print("respawn")
		collision_shape_2d.disabled = false
		animated_sprite_2d.animation = "idle"
		show()
		collected = false


func _on_animated_sprite_2d_animation_finished() -> void:
	if animated_sprite_2d.animation == "got":
		print("collected")
		hide()
		$Timer.start()
