extends State
class_name JumpState
var jump_force = 600.0

func enter():
	print("jump","******************************")
	if player.jump_force:
		jump_force = player.jump_force
	if player.landed:
		player.landed = false
	player.velocity.y = jump_force
	

func physics_update(delta:float):
	player.velocity.y += player.GRAVITY * delta
	var direction = Input.get_axis("left", "right")
	if direction != 0:
		player.velocity.x = move_toward(player.velocity.x, direction * player.SPEED, 1000 * delta)
	else:
		player.velocity.x = move_toward(player.velocity.x, 0, player.GRAVITY * delta)
	player.move_and_slide()
	
	if player.is_on_floor():
		if direction != 0:
			state_machine.change_state("walkstate")
		else:
			state_machine.change_state("idlestate")
