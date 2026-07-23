extends State

@export var idle_state : State
func enter_state() -> void:
	if state_owner.is_gunman:
		state_owner.animated_sprite_2d.play("running_gun")
	else:
		state_owner.animated_sprite_2d.play("running")

func update(_delta:float) -> void:
	if get_parent().get_parent().velocity.x == 0:
			switch_state.emit(idle_state)
