extends Panel
@onready var slot_visual: Sprite2D = $Sprite2D/CenterContainer/ItemPanel/ItemTexture
@onready var slot_panel: Panel = $Sprite2D/CenterContainer/ItemPanel
@onready var amount_label: Label = $Label
var UI_manager
@onready var background_sprite: Sprite2D = $Sprite2D
var panel_index
@export var slot: Inventory_slot
var invent
var placeholder_panel
var placeholder = preload("res://inventory/item_panel.tscn")
@export var has_label: bool = true
@export var background_texture: Texture2D

func _ready() -> void:
	UI_manager = get_tree().get_first_node_in_group("ui_inventory")
	invent = get_tree().get_first_node_in_group("inventory")
	if background_texture:
		background_sprite.texture = background_texture
	if not has_label:
		amount_label.hide()
	if slot and slot.index > 0:
		panel_index = slot.index



func update_visuals():

	if slot == null:
		print("slot null")
		return
	
	if !slot.item:
		#print("item null")
		
		slot_visual.visible = false
		amount_label.visible = false
	else:
		#print("updating slot:", slot, "  with texture  ", slot.item.texture)
		slot_visual.visible = true
		slot_visual.texture = slot.item.texture
	
	if slot.amount >1:
			amount_label.visible = true
			amount_label.text = str(slot.amount)



func _on_button_pressed() -> void:
	print("button clicked on panel: ", panel_index)
	UI_manager.move_slot(slot, panel_index, self)
	
#func get_current_slot_data():
	#invent = get_tree().get_first_node_in_group("inventory")
	#return invent.current_inventory.slots[UI_manager.og_item_being_moved_id]


func _on_button_mouse_entered() -> void:
	UI_manager.currently_hovered_panel = slot
	#print(" hovering over index:" ,UI_manager.currently_hovered_panel.index)
