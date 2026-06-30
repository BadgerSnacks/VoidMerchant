class_name InventorySlot
extends Resource

@export var item: Item
@export var quantity: int = 0

func is_empty() -> bool:
	return item == null or quantity <= 0

func is_full() -> bool:
	return item != null and quantity >= item.max_stack

func space_left() -> int:
	if item == null:
		return 0
	return item.max_stack - quantity

# Try to add up to `amount`; returns the leftover that didn't fit.
func add(amount: int) -> int:
	var room = space_left()
	var added = min(amount, room)
	quantity += added
	return amount - added

# Try to remove up to `amount`; returns how many were actually removed.
func remove(amount: int) -> int:
	var removed = min(amount, quantity)
	quantity -= removed
	if quantity <= 0:
		item = null
		quantity = 0
	return removed
