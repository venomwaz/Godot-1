extends Area2D
class_name GenericHitbox 
@export var base_damage: float = 10.0
@export var is_tip: bool = false
@export var hit_knockback: float = 15.0
var creator: Node2D = null
@onready var player: CharacterBody2D = $".."

func _ready() -> void:
	# Podłączamy sygnały automatycznie w kodzie, żeby nie klikać w edytorze
	body_entered.connect(_on_target_entered)
	area_entered.connect(_on_target_entered)

func _on_target_entered(target: Node) -> void:
	# 1. Ignoruj samego siebie i swojego stwórcę
	if target == creator or target == get_parent():
		return
		
	# 2. Sprawdź czy trafiony obiekt ma metodę take_damage
	if target.has_method("take_damage"):
		var damage = player.punch_damage + base_damage
		if is_tip: damage*=2 
		target.take_damage(damage, hit_knockback)
		_after_hit_effects()
		return
		
	# 3. Często obiekty mają strukturę: Ciało(CharacterBody2D) -> Hurtbox(Area2D).
	# Jeśli trafiliśmy w Hurtbox, sprawdzamy czy jego rodzic (Ciało) potrafi przyjąć obrażenia.
	#if target.get_parent() and target.get_parent().has_method("take_damage"):
		#
		#target.get_parent().take_damage(base_damage, 100)
		#_after_hit_effects()
		#
func _after_hit_effects() -> void:
	pass
