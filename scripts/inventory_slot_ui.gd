extends PanelContainer
class_name InventorySlotUI

@onready var icon: TextureRect = $Texture
@onready var amount_label: Label = $Label

var inventory: Inventory
var slot_index: int = -1
var stack: ItemStack


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func setup(inv: Inventory, index: int) -> void:
	inventory = inv
	slot_index = index

func display_slot(stack: ItemStack) -> void:
	if stack == null or stack.is_empty():
		icon.texture = null
		amount_label.text = ""
		return
	
	icon.texture = stack.item_data.icon
	amount_label.text = str(stack.amount) if stack.amount > 1 else ""
	
func _get_drag_data(_pos):
	var item_stack := inventory.slots[slot_index]
	if item_stack == null or item_stack.is_empty():
		return null

	var preview := TextureRect.new()
	preview.texture = item_stack.item_data.icon
	preview.custom_minimum_size = Vector2(32, 32)
	preview.size = Vector2(25, 25)
	set_drag_preview(preview)
	
	var drag_data := {
		"item_stack": item_stack,
		"from_index": slot_index
	}
	
	return drag_data

func _can_drop_data(_pos, data) -> bool:
	if not data is Dictionary:
		return false
	if not data.has("item_stack"):
		return false
	if not data.has("from_index"):
		return false
	if not data["item_stack"] is ItemStack:
		return false
	return true
	
func _drop_data(_pos, data):
	var from_index: int = data["from_index"]
	var item_stack = data["item_stack"]
	if from_index == slot_index:
		return
	if inventory.slots[slot_index].is_empty():
		inventory.swap(from_index, slot_index)
		return
	if item_stack.item_data == inventory.slots[slot_index].item_data:
		inventory.merge(from_index, slot_index)
		return
	else:
		inventory.swap(from_index, slot_index)
		return
	return
