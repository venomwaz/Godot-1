extends State

@export var move_state : State
@export var crawl_state : State
@export var hurt_state : State
@export var jump_state : State
@export var shoot_state : State
@export var attack_state : State
func enter_state() -> void:

	if state_owner.is_gunman:
		state_owner.animated_sprite_2d.play("idle_gun")
	else:
		state_owner.animated_sprite_2d.play("idle")

func update(_delta:float) -> void:
	if state_owner.velocity.x != 0:
		switch_state.emit(move_state)
	if Input.is_action_just_pressed("shoot") and state_owner.is_shooting:
		switch_state.emit(shoot_state)
