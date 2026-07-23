extends Node
class_name StateMachine

var active_state : State
@export var initial_state : State

func initialize() -> void:
	for child_state: State in get_children():
		child_state.switch_state.connect(change_state)
		child_state.state_owner = get_parent()
		
	if initial_state:
		change_state(initial_state)
		

func _process(delta: float) -> void:
	if active_state:
		active_state.update(delta)

func update(delta: float) -> void:
	active_state.update(delta)


func _physics_process(delta: float) -> void: 
	if active_state:
		active_state.physics_update(delta)

func change_state(new_state : State) -> void:
	if new_state == active_state:
		return
	if active_state and new_state:
		print("Changing state from: ", active_state.name) 
		print("to: ", new_state.name, "       =======================")
		active_state.exit_state()
	
	
	
	active_state  = new_state
	
	if active_state:
		active_state.enter_state()
