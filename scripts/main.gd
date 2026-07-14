extends Node2D

@onready var inventory_ui: InventoryUI = $UIElements/InventoryUI

var current_level: Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	load_level(preload("res://scenes/test_scene.tscn"))
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func load_level(level_scene: PackedScene) -> void:
	if current_level:
		current_level.queue_free()
	current_level = level_scene.instantiate()
	add_child(current_level)
	var player: Player = current_level.get_node("Player")
	inventory_ui.setup_inventory(player.inventory)
