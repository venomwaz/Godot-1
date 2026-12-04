extends State
class_name IdleState

func enter():
	print("idle ******************************")
	if player and player.animated_sprite_2d:
		player.animated_sprite_2d.play("idle_gun")


func physics_update(delta: float):
	# Grawitacja jest w StateMachine — tutaj tylko ruch poziomy
	# Stary kod: velocity.x = move_toward(velocity.x, 0, SPEED) — natychmiast stop
	player.velocity.x = move_toward(player.velocity.x, 0, player.SPEED)

	player.move_and_slide()

	# Przejścia
	if Input.is_action_just_pressed("jump") and player.is_on_floor():
		state_machine.change_state("jumpstate")
		return
		
	if Input.is_action_just_pressed("punch"):
		state_machine.change_state("punchstate")
		return
		
	if Input.is_action_just_pressed("shoot"):
		state_machine.change_state("shootstate")
		return
		
		
	if not player.is_on_floor():
		state_machine.change_state("fallstate")
		return
	var direction = Input.get_axis("left", "right")
	if direction != 0:
		state_machine.change_state("walkstate")
