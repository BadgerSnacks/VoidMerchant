extends StaticBody2D

@onready var object_inventory: Inventory = $Inventory

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var claw = load("res://items/claw01/claw01.tres")
	var apple = load("res://items/apple/apple.tres")
	
	object_inventory.add_item(claw, 5)
	object_inventory.add_item(apple, 5)
	pass # Replace with function body.

func interact(player):
	print("Debug Object has been interacted with")
	EventBus.OpenInventory.emit(object_inventory, player.inventory)
