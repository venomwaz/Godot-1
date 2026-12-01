extends State
class_name IdleState

const FRICTION = 1500.0

func enter():
	print("idle ******************************")

func physics_update(delta: float):
	#print(player)

	if !player: return
	
	if player and "landed" in player and player.is_on_floor() and player.landed == false :
		player.landed = true
	player.velocity.x = move_toward(player.velocity.x, 0, FRICTION * delta)
	player.move_and_slide()

	var direction = Input.get_axis("left", "right")
	if direction != 0:
		state_machine.change_state("walkstate")

func handle_input(event: InputEvent):
	if Input.is_action_pressed("jump"):
		state_machine.change_state("jumpstate")
