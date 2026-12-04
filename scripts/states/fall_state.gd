extends State
class_name FallState

func enter():
	print("fall ******************************")
	player.landed = false
	player.velocity.y = max(player.velocity.y, 0.0)   # ← KLUCZ: nie pozwól "pływać w górę"
	player.animated_sprite_2d.play("jump_gun")
	
func exit():
	pass

func physics_update(delta: float):
	var direction = Input.get_axis("left", "right")

	if direction != 0:
		player.velocity.x = move_toward(player.velocity.x, direction * player.SPEED, 3000 * delta)
	else:
		player.velocity.x = move_toward(player.velocity.x, 0, 1000 * delta)

	player.move_and_slide()

	# Wylądowaliśmy
	if player.is_on_floor():
		player.landed = true
		player.velocity.y = 0
		if direction != 0:
			state_machine.change_state("walkstate")
		else:
			state_machine.change_state("idlestate")
		return

	# (opcjonalnie) coyote jump — patrz niżej
	if Input.is_action_just_pressed("jump"):
		# bez coyote: nic się nie dzieje, bo jesteśmy w powietrzu
		pass
