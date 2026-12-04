extends State
class_name JumpState

var _just_entered := false

func enter():
	print("jump ******************************")
	player.landed = false
	player.velocity.y = player.jump_force
	player.animated_sprite_2d.play("jump_gun")
	_just_entered = true          

func physics_update(delta: float):
	var direction = Input.get_axis("left", "right")

	if direction != 0:
		player.velocity.x = move_toward(player.velocity.x, direction * player.SPEED, 3000 * delta)
	else:
		player.velocity.x = move_toward(player.velocity.x, 0, player.GRAVITY * delta)

	player.move_and_slide()

	if _just_entered:
		_just_entered = false
		return

	if player.is_on_floor():
		state_machine.change_state("idlestate" if direction == 0 else "walkstate")
		return
	if player.velocity.y > 0:
		state_machine.change_state("fallstate")
