extends Node2D
@onready var current_inventory: Inventory 
@onready var current_special_inventory: Inventory 
@onready var inventory_template: Inventory = preload("res://inventory/player_inv.tres")
@onready var wood_item = preload("res://inventory/items/wood.tres")
@onready var stone_item = preload("res://inventory/items/stone.tres")
var all_inventories = []
var inventory_ui_manager
var player
var remove_absolute = false
func _ready() -> void:
	player = get_parent() as CharacterBody2D
	current_inventory = player.inv
	all_inventories.append(current_inventory)
	all_inventories.append(current_special_inventory)
	inventory_ui_manager = get_tree().get_first_node_in_group("ui_inventory")
	if not inventory_ui_manager.is_node_ready():
		await inventory_ui_manager.ready

	#for one_inventory in all_inventories:
		#one_inventory.inventory_index = index
		#inventory_ui_manager.initialize_slots(current_inventory.slots.size(), one_inventory)
		#inventory_ui_manager.update_ui_slots()
		#index += 1

func show_item_names(info = " no info"):
	print()
	print ("====================,  %s" %info)
	for i in current_inventory.slots:
		if i != null and i.item != null:
			print (i.item.name, "  : ", i.amount )
		else: 
			print("null i chuj")
	print ("====================")
	print()

func insert(it, nu:int = 1, opt:int = -1):
	current_inventory.insert(it,nu,opt)
	inventory_ui_manager.update_ui_slots()
	
func remove(it, nu:int = 1, can_afford_to:bool = false, opt:int = -1):
	current_inventory.remove(it,nu,can_afford_to,opt)
	inventory_ui_manager.update_ui_slots()

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("f2"):
		show_item_names("before")
		var random_item
		if randf() > 0.5:
			random_item = stone_item
		else:
			random_item = wood_item
		#random_item.name = "woody%s" [randi()%15]
		current_inventory.insert(random_item, max(1, randi()%15))
		show_item_names("after")
		inventory_ui_manager.update_ui_slots()
		
		print("-------------------------------------------")
	if Input.is_action_just_pressed("f3"):
		show_item_names("before")
		current_inventory.remove(wood_item, max(4,randi()%15), remove_absolute)
		show_item_names("after")
		inventory_ui_manager.update_ui_slots()
		print("-------------------------------------------")

		
	if Input.is_action_just_pressed("f8"):
		show_item_names()
	if Input.is_action_just_pressed("f9"):
		remove_absolute = !remove_absolute
		print("rem = " , remove_absolute)
	if Input.is_action_just_pressed("f10"):
		print("size:", current_inventory.slots.size())
