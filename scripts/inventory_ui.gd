extends Control
class_name InventoryUI

@export var inventory: Inventory
@export var slot_scene: PackedScene = preload("res://scenes/inventory/inventory_slot_ui.tscn")

@onready var grid: GridContainer = $Panel/GridContainer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var input_emitter_node = get_node("../../InputManager")
	input_emitter_node.inventory.connect(_on_inventory)
	visible = false

func _on_inventory():
	print("Inventory signal recived")
	visible = !visible

func setup_inventory(inv: Inventory) -> void:
	inventory = inv
	
	if inventory == null:
		print("Null inventory passed to setup_inventory")
		return
	
	inventory.inventory_changed.connect(refresh)
	create_slots()
	refresh()

func create_slots() -> void:
	for i in range(inventory.size):
		var slot_ui = slot_scene.instantiate()
		grid.add_child(slot_ui)
		slot_ui.setup(inventory, i)
		
func refresh() -> void:
	for i in range(inventory.slots.size()):
		var slot_ui = grid.get_child(i)
		var stack = inventory.slots[i]
		slot_ui.display_slot(stack)
