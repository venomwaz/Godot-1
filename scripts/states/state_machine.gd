extends Node
class_name StateMachine

@export var initial_state: State
var current_state: State
var states: Dictionary = {}
var player: CharacterBody2D

func _ready() -> void: 
	player = get_parent() as CharacterBody2D
	for child in get_children():
		if child is State:
			states[child.name.to_lower()] = child
			child.setup(player, self)
	if initial_state:
		change_state(initial_state.name.to_lower())

# func _process(delta): current_state.update(delta)

func _physics_process(delta: float) -> void:
	if not player:
		return
	
	if not player.is_on_floor() and not current_state.ignore_gravity:
		player.velocity.y += player.GRAVITY * delta
	
	if current_state:
		current_state.physics_update(delta)

func _input(event: InputEvent) -> void:
	if current_state:
		current_state.handle_input(event)

func change_state(new_state_name: String) -> void:
	var target_state = states.get(new_state_name.to_lower())
	if !target_state:
		push_warning("State not found: " + new_state_name)
		return
	if current_state:
		current_state.exit()
	current_state = target_state
	current_state.enter()
