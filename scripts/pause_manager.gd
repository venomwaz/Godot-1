extends Control
@onready var main: Node2D = $"../.."

func _ready() -> void:
	visible = false
	process_mode = Node.PROCESS_MODE_ALWAYS

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause") and main.game_paused == false:
		if get_tree().paused:
			resume()
		else:
			pause()

func resume(from_other_source:bool = false):
	if not from_other_source:
		visible = false
	get_tree().paused = false
	main.game_paused = false

func pause(from_other_source:bool = false):
	if not from_other_source:
		visible = true
	get_tree().paused = true
	main.game_paused = true
	

func _on_resume_pressed() -> void:
	visible = false
	get_tree().paused = false
	main.game_paused = false
