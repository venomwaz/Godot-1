extends State
class_name WalkState

const ACCELERATION = 1500.0 

func enter():
	print("walk ******************************")
	
func physics_update(delta: float):
	var direction = Input.get_axis("left", "right")

	if direction == 0:
		state_machine.change_state("idlestate")
		return
	
	var character = state_machine.player
	character.velocity.x = move_toward(character.velocity.x, direction * character.SPEED, ACCELERATION * delta)
	character.move_and_slide()
	
func handle_input(event: InputEvent):
	if Input.is_action_pressed("jump"):
		state_machine.change_state("jumpstate")
