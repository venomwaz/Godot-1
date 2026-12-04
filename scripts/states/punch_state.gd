extends State
class_name PunchState
var _just_entered := false

var attack_duration: float = 0
func enter():
	print("punch ******************************")
	player.animated_sprite_2d.play("punch")
	attack_duration = 0

func physics_update(delta: float):
	var direction = Input.get_axis("left", "right")
	attack_duration += delta
	#if direction != 0:
	
	if attack_duration >= 0.1:
		state_machine.change_state("idlestate")
