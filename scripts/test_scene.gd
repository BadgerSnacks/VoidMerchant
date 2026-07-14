extends Node2D

const PlayerScene = preload("res://entities/player/player.tscn")
#@onready var inventory_gui = $Inventory_gui # this path may need to change when we move the GUI up to the main node

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var player = PlayerScene.instantiate()
	add_child(player)
	player.global_position = $PlayerSpawn.global_position


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _unhandled_input(event: InputEvent) -> void:
	#===============================================================================
	# MOVE THIS OUT OF PLAYER WHEN PERSISTENCE LAYER IS AVALIBLE
	#===============================================================================
	if event.is_action_pressed("toggle_fullscreen"):
		var mode := DisplayServer.window_get_mode()
		print("Current mode: ", mode)
		var new_mode := DisplayServer.WINDOW_MODE_WINDOWED if mode == DisplayServer.WINDOW_MODE_FULLSCREEN else DisplayServer.WINDOW_MODE_FULLSCREEN
		DisplayServer.window_set_mode(new_mode)
		print("New mode: ", DisplayServer.window_get_mode())
		
	if event.is_action_pressed("escape"):
		close_all_gui()

func close_all_gui() -> void:
	for gui in get_tree().get_nodes_in_group("Gui"):
		print("Closing: ", gui.name)
		if gui.visible:
			gui.hide()
