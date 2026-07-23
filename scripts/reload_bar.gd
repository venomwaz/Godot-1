extends Node2D
@onready var reload_bar: Sprite2D = $Reload
@onready var timer: Timer = $Timer
@onready var reload_sfx: AudioStreamPlayer2D = $ReloadSFX
var tween
@onready var default_width = reload_bar.region_rect.size.x
@onready var default_height = reload_bar.region_rect.size.y
var reload_owner
@onready var reload_sprite: Sprite2D = $Reload
var index
func start(body, reload_time, i):
	index = i
	reload_sfx.play()
	reload_owner = body
	if is_instance_valid(reload_owner):
		reload_owner.is_reloading = true
		
	
	$Timer.wait_time = reload_time
	print(reload_time, "   " , reload_owner,  " started reload")
	if tween and tween.is_valid():
		tween.kill()
	show()
	timer.start()
	var start_rect = Rect2(0, 0, default_width, default_height)
	var end_rect = Rect2(0, 0, 0, default_height)
	tween = create_tween()
	reload_bar.region_rect = start_rect
	tween.tween_property(reload_bar, "region_rect", end_rect, reload_time)




func _on_timer_timeout() -> void:
	if is_instance_valid(reload_owner) and reload_owner.is_reloading:
		if tween and tween.is_valid():
			tween.kill()
		reload_owner.bullets_fired = 0
		reload_owner.is_reloading = false
		reload_sfx.stop()
		reload_owner.free_queue(index)
		queue_free()
	
	
func modulate(mod_value):
	reload_sprite.modulate = Color(1 - 0.3 * mod_value, 1- 0.3 * mod_value , 1, 1 )


func _on_reload_sfx_finished() -> void:
	if is_instance_valid(reload_owner) and reload_owner.is_reloading:
		reload_sfx.play()
