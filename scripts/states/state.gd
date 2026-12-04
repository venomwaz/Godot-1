extends Node
class_name State
var ignore_gravity: bool = false  
var state_machine: StateMachine

var player: CharacterBody2D
func setup(_player: CharacterBody2D, _state_machine: StateMachine):
	player = _player
	state_machine = _state_machine

func enter():
	pass

func exit():
	pass

func update(delta:float):
	pass

func physics_update(delta:float):
	pass

func handle_input(event: InputEvent):
	pass
