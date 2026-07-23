extends Control
#
@onready var placeholder: Panel = $Placeholder
@onready var placeholder_sprite: Sprite2D = $Placeholder/Sprite
@onready var grid: GridContainer = $NinePatchRect/GridContainer
@onready var inv: Inventory
@onready var ui_slots: Array
@onready var ui_slot
var is_open = false
var slots_initialized = false
var og_item_being_moved_id  = -1
var carried_slot 
var carried_slot_ui
var og_texture

var currently_hovered_panel = 0
func _ready():
	ui_slot = preload("res://inventory/inv_ui_slot.tscn")
	ui_slots = $NinePatchRect/GridContainer.get_children()
func initialize_slots(slotcount, inventory):
	if slots_initialized:
		return
	slots_initialized = true
	#var indexes = 0
	for i in slotcount:
		var new_slot = ui_slot.instantiate()
		print("created slot", i )
		inv = inventory
		new_slot.slot = inv.slots[i]
		new_slot.panel_index = i
		#print(new_slot.slot, " newslot")
		grid.add_child(new_slot)
		#indexes += 1
	#var special_slots = []
	#special_slots.append($NinePatchRect2/HBoxContainer/VBoxContainer.get_children(true))
	#special_slots.append($NinePatchRect2/HBoxContainer/VBoxContainer2.get_children(true))
	#for slot in special_slots:
		#
		#slot.panel_index = indexes
		#indexes +=1
	#print("Children     ", special_slots)
	update_ui_slots()
	
 

func update_ui_slots():
	ui_slots = $NinePatchRect/GridContainer.get_children()
	#print("updated", ui_slots)
	for uislot in ui_slots:
		uislot.update_visuals()
	
#
func _process(_delta: float) -> void:
	if carried_slot:
		placeholder.position = get_local_mouse_position() - Vector2 (-2, -2)


	if Input.is_action_just_pressed("inv"):
		if is_open:
			close()
			get_tree().get_first_node_in_group("pause_manager").resume(true)
		else:
			open()
			get_tree().get_first_node_in_group("pause_manager").pause(true)
	
func move_slot(slot, slot_ui_index, slot_ui):
	#print (slot, " normal      id: ",slot.index)
	
	#jesli nic nie jest podniesione
	if not carried_slot:
	#jesli probujesz podniesc pusty slot
		if slot == null:
			print(" no such slot")
			return
		if slot.item == null:
			print(slot.index, " slot is empty")
			return
		slot_ui.amount_label.visible = false
		og_item_being_moved_id = slot_ui_index
		og_texture = slot_ui.slot_visual.texture
		slot_ui.slot_visual.texture = null
		carried_slot_ui = slot_ui
		carried_slot = slot
		cursor_sprite(og_texture)
	else:
		
		if currently_hovered_panel.index == og_item_being_moved_id:
			print("Same slot, not doing anything")
			revert_pickup()
			return
		
		if carried_slot.item.item_type != currently_hovered_panel.slot_type:
			print("Can't fit this (",carried_slot.item.item_type ,") into this slot (", currently_hovered_panel.slot_type, ")")
			revert_pickup()
			return
		
		if currently_hovered_panel.item == null or currently_hovered_panel.item == carried_slot.item :
			print("TRYING TO INSERT " ,carried_slot.item, carried_slot.amount, ", to index:", currently_hovered_panel.index, "=======-------------=========----------------")
			inv.insert(carried_slot.item, carried_slot.amount, currently_hovered_panel.index, og_item_being_moved_id)
			finish_pickup()
			update_ui_slots()
			
		else:
			print("Cant move, reverting")
			revert_pickup()
			return
	pass

func finish_pickup():
	carried_slot = null
	placeholder.position = Vector2(200,200)
	placeholder_sprite.texture = null
	og_texture = null
	og_item_being_moved_id = -1
	
	
func revert_pickup():
	carried_slot_ui.slot_visual.texture = og_texture
	carried_slot_ui.amount_label.visible = true
	finish_pickup()
	
	
	
func open():
	visible = true
	is_open = true

	
func close():
	if carried_slot:
		revert_pickup()
	visible = false
	is_open = false
	
func cursor_sprite(tex):
	placeholder_sprite.texture = tex
	
	
