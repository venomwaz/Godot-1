extends Control
@export var slot_icon: Texture2D:
	set(value):
		slot_icon = value
		# Ten warunek zapobiega błędom, jeśli tekstura ładuje się zanim Sprite2D się zmaterializuje
		if is_node_ready():
			$CenterContainer/Panel/item_display.texture = value

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if slot_icon:
		$CenterContainer/Panel/item_display.texture = slot_icon


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
