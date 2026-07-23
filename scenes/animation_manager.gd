extends Node2D
@onready var sprite: AnimatedSprite2D = $"../AnimatedSprite2D"
@onready var player: CharacterBody2D = get_parent()


func play_run():
	if player.is_gunman:
		sprite.play("running_gun")
	else:
		sprite.play("running")
		

func play_idle():
	if player.is_gunman:
		sprite.play("idle_gun")
	else:
		sprite.play("idle")
	
func play_shoot():
	if player.velocity.y > 0.1:
		sprite.play("jump_shoot")
	else:
		if player.velocity.x < 0.1:
			sprite.play("shoot")
		else:
			sprite.play("shoot_running")
		
