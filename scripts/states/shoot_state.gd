extends State
class_name ShootState
var _just_entered := false

var attack_duration: float = 0
func enter():
	print("shoot ******************************")
	
	if abs(player.velocity.y) > 0.01:
		player.animated_sprite_2d.play("shoot_jump")
	else:
		if abs(player.velocity.x)>0.01:
			player.animated_sprite_2d.play("shoot_running")
		else:
			player.animated_sprite_2d.play("shoot")
	
	
	
	player.shoot()
	attack_duration = 0

func physics_update(delta: float):
	var direction = Input.get_axis("left", "right")
	attack_duration += delta
	#if direction != 0:
	
	if attack_duration >= 0.05:
		state_machine.change_state("idlestate")
