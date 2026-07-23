extends Node
class_name State
signal switch_state(state: State)
var state_owner 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func enter_state() -> void:
	pass 


func exit_state() -> void:
	pass
	
func update(_delta:float) -> void:
	pass

func physics_update(_delta:float) -> void:
	pass
