extends State
class_name WalkState

func enter():
	print("walk ******************************")
	player.animated_sprite_2d.play("running_gun")  # dopasuj nazwę

func physics_update(delta: float):
	var direction = Input.get_axis("left", "right")

	if direction != 0:
		player.velocity.x = direction * player.SPEED        # natychmiast pełna prędkość
	else:
		player.velocity.x = move_toward(player.velocity.x, 0, player.SPEED)  # natychmiast stop

	player.move_and_slide()

	if Input.is_action_just_pressed("jump") and player.is_on_floor():
		state_machine.change_state("jumpstate")
		return
		
	if Input.is_action_just_pressed("punch"):
		print("DSADSGAAGSASASA")
		state_machine.change_state("punchstate")
		return
	if Input.is_action_just_pressed("shoot"):
		state_machine.change_state("shootstate")
		return
	if not player.is_on_floor():
		state_machine.change_state("fallstate")
		return
		
	if direction == 0:
		state_machine.change_state("idlestate")
