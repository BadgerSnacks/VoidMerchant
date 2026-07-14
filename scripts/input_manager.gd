extends Node
class_name InputManager

signal inventory

func _unhandled_input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("inventory"):
		print("Inventory has been pressed")
		inventory.emit()
