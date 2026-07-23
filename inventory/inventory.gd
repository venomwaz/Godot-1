extends Resource

class_name Inventory

@export var inventory_index: int

@export var slots: Array[Inventory_slot]

func insert(item: Inventory_item, insert_amount: int = 1, insert_at_index:int =-1, original_move_from_index: int = -1):
	if item == null:
		print("no item to insert")
		return
	update_slots()
	
	if insert_at_index != -1 and original_move_from_index != -1:
		print("inserting  ", insert_amount, " " , item.name, "  items   at ",insert_at_index)
		if slots[insert_at_index].item != null:
			if slots[insert_at_index].item == item:
				print("Slot has the same item. Attempting to merge:")
				show_item_names("BEFORE MOVE:")
				var slots_left = item.max_stack_size - slots[insert_at_index].amount
				print("this slot has:", slots[insert_at_index].amount, " items and :", slots_left, " slots left, trying to insert:", insert_amount)
				if (insert_amount <= slots_left):
					slots[insert_at_index].amount += insert_amount
					print("now amount is ", slots[insert_at_index].amount)
					remove(item, insert_amount, true,  original_move_from_index)
					return
				else:
					print("found same item but its too small,  inserting: ", slots_left, " and returning", insert_amount)
					slots[insert_at_index].amount += slots_left
					remove(item, slots_left, true,  original_move_from_index)
					insert_amount -= slots_left
					show_item_names("AFTER MOVE:")
					return insert_amount
			else:
				print("Different item, cannot move it")
				return
		else:
			print()
			show_item_names("BEFORE MOVE:")
			slots[insert_at_index].item = item
			slots[insert_at_index].amount = insert_amount
			print("REMOVING OLD SLOT POSITION")
			remove(item, insert_amount, true,  original_move_from_index)
			show_item_names("AFTER MOVE:")
			return
			
	print("inserting  ", insert_amount, " " , item.name, "  items")
	#var itemSlots = slots.filter(func(slot): return slot.item == item)
	var index = 0
	for slot in slots:
		if item == slot.item:
			var slots_left = item.max_stack_size - slot.amount
			if (insert_amount <= slots_left):
				slot.amount += insert_amount
				print("found same item on i= ", index , "   inserting, now amount is ", slot.amount)
				return
			else:
				print("found same item on i= ", index, ", but its too small,  inserting: ", slots_left, " and moving on")
				slot.amount += slots_left
				insert_amount -= slots_left
		else:
			if slot.item != null:
				print("found other item on i= ", index, "  moving on")
			else:
				var slots_left = item.max_stack_size - slot.amount
				if (insert_amount <= slots_left):
					print("found empty slot on i= ", index, "  inserting")
					slot.item = item
					slot.amount = insert_amount
					return
				else:
					slot.item = item
					slot.amount = item.max_stack_size
					insert_amount -= slots_left
					print("found empty slot on i ", index, ", but its too small,  inserting: ", item.max_stack_size, " and moving on")
					
		index +=1
	print("inventory full, ",insert_amount, " items lost , fuck you")

func remove(item: Inventory_item, remove_amount: int = 1, remove_only_if_can_afford_to: bool = false, from_index = -1):
	if item == null:
		print("no item to remove")
		return
	print("removing  ", remove_amount, " " , item.name, "  items")
	
		
	if from_index != -1:
		print("from:", from_index)
		
		if slots[from_index].item == null:
			print("Error, cant remove from nothing")
			return
		else:
			slots[from_index].amount -= remove_amount
			update_slots()
			return
	
	
	

	var total_amount_we_have = 0
	for slot in slots:
		if slot != null and slot.item == item:
			total_amount_we_have += slot.amount
	
	if remove_only_if_can_afford_to and total_amount_we_have < remove_amount:
		print("Not enough items. Didn't remove anything")
		return

	# ETAP 2: Faktyczne usuwanie
	var amount_left_to_remove = remove_amount
	var index = 0
	
	for slot in slots:
		if slot != null and slot.item == item:
			if amount_left_to_remove <= slot.amount:
				slot.amount -= amount_left_to_remove
				print("found item on i= ", index , "   removing, now amount is ", slot.amount)
				amount_left_to_remove = 0
				break
			else:
				print("found item on i= ", index, ", but its not enough items, removing: ", slot.amount, " and moving on")
				amount_left_to_remove -= slot.amount
				slot.amount = 0
		index += 1

	if amount_left_to_remove > 0:
		print("Removed all I could, ", amount_left_to_remove , " items left to remove , fuck you")
	
	update_slots()
	
func update_slots():
	var index = 0
	for slot in slots:
		slot.index = index
		if slot.item != null and slot.amount == 0:
			print("removing slot ", index, " because value is 0")
			slot.item = null
			
		index += 1
		
func show_item_names(info = " no info"):
	print()
	print ("====================,  %s" %info)
	for i in slots:
		if i != null and i.item != null:
			print (i.item.name, "  : ", i.amount )
		else: 
			print("null i chuj")
	print ("====================")
	print()
