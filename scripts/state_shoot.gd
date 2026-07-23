extends State

@export var idle_state : State
var shoot_duration: float = 0.4

func enter_state() -> void:
	state_owner.animated_sprite_2d.play("shoot")
	

func update(_delta:float) -> void:
	if shoot_duration <= 0:
			switch_state.emit(idle_state)
	else:
		shoot_duration -= _delta
