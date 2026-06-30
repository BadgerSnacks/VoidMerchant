class_name Inventory
extends Resource

@export var slots: Array[InventorySlot] = []
@export var capacity: int = 20  # max number of slots; 0 = unlimited

# Add `amount` of `item`. Returns the leftover that didn't fit.
func add(item: Item, amount: int = 1) -> int:
	var remaining = amount

	# Pass 1: top up existing stacks of this same item.
	for slot in slots:
		if remaining <= 0:
			break
		if slot.item == item and not slot.is_full():
			remaining = slot.add(remaining)

	# Pass 2: put the rest into new slots, while we have room.
	while remaining > 0 and (capacity == 0 or slots.size() < capacity):
		var new_slot = InventorySlot.new()
		new_slot.item = item
		remaining = new_slot.add(remaining)
		slots.append(new_slot)

	if remaining != amount:   # something actually went in
		emit_changed()

	return remaining

# Remove `amount` of `item`. Returns how many were actually removed.
func remove(item: Item, amount: int = 1) -> int:
	var still_needed = amount

	# Walk backwards so emptied slots can be removed safely mid-loop.
	for i in range(slots.size() - 1, -1, -1):
		if still_needed <= 0:
			break
		var slot = slots[i]
		if slot.item == item:
			still_needed -= slot.remove(still_needed)
			if slot.is_empty():
				slots.remove_at(i)

	var removed = amount - still_needed
	if removed > 0:
		emit_changed()
	return removed

func count(item: Item) -> int:
	var total = 0
	for slot in slots:
		if slot.item == item:
			total += slot.quantity
	return total

func has(item: Item, amount: int = 1) -> bool:
	return count(item) >= amount
