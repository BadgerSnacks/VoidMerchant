extends CharacterBody2D
class_name Player

@export var speed = 100
@export var interact_reach = 18.0

@onready var ray = $PlayerLineOfSite
@onready var inventory: Inventory = $Inventory
@onready var input_emitter_node: Node = get_node("/root/Main/InputManager")

var last_direction = Vector2.DOWN # Sensible default facing
var screen_size # Size of the game window


func _ready() -> void:
	screen_size = get_viewport_rect().size
	global_position = Vector2(150, 100)
	var dagger = preload("res://items/dagger01/dagger01.tres")
	inventory.add_item(dagger, 95)
	inventory.print_inventory()
	inventory.add_item(dagger, 25)
	print("There are ", inventory.item_count(dagger), " daggers in inventory")

func _physics_process(delta):
	#===============================================================================
	# The following code deals with the player input
	#===============================================================================
	velocity = Vector2.ZERO # The player's movement vector.
	if Input.is_action_pressed("move_right"):
		velocity.x += 1
		$AnimatedSprite2D.animation = "right"
	if Input.is_action_pressed("move_left"):
		velocity.x -= 1
		$AnimatedSprite2D.animation = "left"
	if Input.is_action_pressed("move_down"):
		velocity.y += 1
		$AnimatedSprite2D.animation = "down"
	if Input.is_action_pressed("move_up"):
		velocity.y -= 1
		$AnimatedSprite2D.animation = "up"
		
	# Will reset velocity after movement and set the last direction faced for the interaction ray cast
	if velocity.length() > 0:
		velocity = velocity.normalized() * speed
		last_direction = velocity.normalized()
		ray.target_position = last_direction * interact_reach
		$AnimatedSprite2D.play()
	else:
		$AnimatedSprite2D.stop()
		
	move_and_slide()

	if Input.is_action_just_pressed("interact"):
		try_interact()
		

# Attempts to interact with StaticBody2D and CharacterBody2D nodes with an interact function
# Area2D nodes need collide_with_areas ticked on
func try_interact():
	ray.force_raycast_update()
	if ray.is_colliding():
		var target = ray.get_collider()
		if target and target.has_method("interact"):
			target.interact(self)

	pass

func _unhandled_input(event: InputEvent) -> void:
	#===============================================================================
	# Scrolling handle the zoom of teh Camera2D node
	#===============================================================================
	var increment = Vector2(0.025,0.025)
	if Input.is_action_just_pressed("scroll_up") and $Camera2D.zoom <= Vector2(2,2):
		$Camera2D.zoom += increment
	if Input.is_action_just_pressed("scroll_down") and $Camera2D.zoom >= Vector2(0.5,0.5):
		$Camera2D.zoom -= increment
