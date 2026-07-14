extends Control
class_name ExchangeInventoryUI

@export var player_inventory: Inventory
@export var container_inventory: Inventory
@export var slot_scene: PackedScene = preload("res://scenes/inventory/inventory_slot_ui.tscn")

@onready var player_grid: GridContainer = $PlayerInventory/GridContainer
@onready var container_grid: GridContainer = $ContainerInventory/GridContainer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	EventBus.OpenInventory.connect(_on_inventory)
	visible = false
	pass # Replace with function body.

func _on_inventory(from_inv: Inventory, player_inv: Inventory) -> void:
	container_inventory = from_inv
	player_inventory = player_inv
	setup_inventory(container_inventory, container_grid)
	setup_inventory(player_inventory, player_grid)
	visible = !visible

func setup_inventory(inv: Inventory, grid: GridContainer) -> void:
	if inv == null:
		print("Null inventory passed to setup_inventory")
		return
	
	clear_grid(grid)
	inv.inventory_changed.connect(refresh)
	create_slots(inv, grid)
	refresh(inv, grid)

func create_slots(inv: Inventory, grid: GridContainer) -> void:
	print("Create slots has been reached with {}", inv)
	for i in range(inv.size):
		var slot_ui = slot_scene.instantiate()
		grid.add_child(slot_ui)
		slot_ui.setup(inv, i)

func refresh(inv: Inventory, grid: GridContainer) -> void:
	for i in range(inv.slots.size()):
		print("Looping through range of inv.slots.size {}", i)
		var container_slot_ui = grid.get_child(i)
		var stack = inv.slots[i]
		container_slot_ui.display_slot(stack)
		
func clear_grid(grid: GridContainer) -> void:
	for child in grid.get_children():
		grid.remove_child(child)
		child.queue_free()
