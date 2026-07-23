extends StaticBody2D
@export var wall_health:float = 100.0
@onready var damage_sfx: AudioStreamPlayer2D = $DamageSFX
@onready var die_sfx: AudioStreamPlayer2D = $DieSFX
var is_alive = true
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func take_damage(amount: int, _kb: float, _is_head := false, _body= null):
	if !is_alive:
		return
	damage_sfx.play()
	wall_health -= amount
	if(wall_health<0):
		die()

	

func die():
	$CollisionShape2D.set_deferred("disabled",true)
	die_sfx.play()
	hide()

	


func _on_die_sfx_finished() -> void:
	self.queue_free()
