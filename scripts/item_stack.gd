extends Resource
class_name ItemStack

var item_data: Item
var amount: int = 0

func is_empty() -> bool:
	return item_data == null or amount <= 0

func amount_left() -> int:
	if is_empty():
		return 0
	return max(item_data.max_stack - amount, 0)
