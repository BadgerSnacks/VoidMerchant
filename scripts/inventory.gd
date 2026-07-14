extends Node

class_name Inventory

signal inventory_changed

# Default 18
@export var size: int = 20

# Each ItemStack has item_data and amount
var slots: Array[ItemStack] = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in range(size):
		slots.append(ItemStack.new())

func add_item(item: Item, amount: int = 1) -> bool:
	if item == null:
		return false
	if amount <= 0:
		return false
	
	for slot in slots:
		if slot.item_data == item and slot.amount < item.max_stack:
			var space_left := item.max_stack - slot.amount
			var amount_to_add = min(space_left, amount)
		
			slot.amount += amount_to_add
			amount -= amount_to_add
			
			if amount <= 0:
				inventory_changed.emit()
				return true
				
	for slot in slots:
		if slot.is_empty():
			var amount_to_add = min(item.max_stack, amount)
			
			slot.item_data = item
			slot.amount = amount_to_add
			amount -= amount_to_add
			
			if amount_to_add <= 0:
				inventory_changed.emit()
				return true
				
	inventory_changed.emit()
	return false
	
func remove_item(item: Item, amount: int) -> bool:
	if item == null:
		return false
	if amount < 0:
		return false

	var total: int = 0
	for slot in slots:
		if slot.item_data == item:
			total += slot.amount
			
	if total < amount:
		return false

	var amount_to_remove: int = amount

	if total >= amount:
		for slot in slots:
			if not slot.is_empty() and slot.item_data == item:
				
				if amount_to_remove >= slot.amount:
					amount_to_remove -= slot.amount
					slot.item_data = null
					slot.amount = 0
				else:
					slot.amount -= amount_to_remove
					amount_to_remove = 0
					
				if amount_to_remove <= 0:
					inventory_changed.emit()
					return true

	inventory_changed.emit()
	return true
	
func swap(from_index: int, to_index: int) -> void:
	if slots[to_index].is_empty():
		slots[to_index].item_data = slots[from_index].item_data
		slots[to_index].amount = slots[from_index].amount
		slots[from_index].item_data = null
		slots[from_index].amount = 0
	else:
		var temp_item_data := slots[to_index].item_data
		var temp_amount := slots[to_index].amount
		slots[to_index].item_data = slots[from_index].item_data
		slots[to_index].amount = slots[from_index].amount
		slots[from_index].item_data = temp_item_data
		slots[from_index].amount = temp_amount
	inventory_changed.emit()
	
func clear(index: int) -> void:
	slots[index].item_data = null
	slots[index].amount = 0
	
func merge(from_index, to_index) -> void:
	var amount_to_add: int = slots[from_index].amount
	
	if amount_to_add + slots[to_index].amount > slots[to_index].item_data.max_stack:
		print("first if statement in merge has been reached")
		var left_over: int = amount_to_add - slots[to_index].amount_left()
		slots[to_index].amount += slots[to_index].amount_left()
		slots[from_index].item_data = null
		slots[from_index].amount = 0
		add_item(slots[to_index].item_data, left_over)
		
	if amount_to_add + slots[to_index].amount <= slots[to_index].item_data.max_stack:
		print("second if statment in merge has been reached")
		slots[from_index].item_data = null
		slots[from_index].amount = 0
		slots[to_index].amount += amount_to_add
		
	inventory_changed.emit()

func contains_item(item: Item) -> bool:
	if item == null:
		return false
	
	for slot in slots:
		if slot.item_data == item:
			return true
		else:
			return false
			
	return true
	
func item_count(item: Item) -> int:
	if item == null:
		return 0

	var total: int = 0
	for slot in slots:
		if not slot.is_empty() and slot.item_data == item:
			total += slot.amount
	return total

func print_inventory() -> void:
	var slot_pos: int = 0
	for slot in slots:
		if not slot.is_empty():
			print(slot_pos, ": Item: ", slot.item_data.item_name, " Amount: ", slot.amount)
			slot_pos += 1
