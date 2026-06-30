extends CharacterBody2D

@export var speed = 100
@export var interact_reach = 18.0
var last_direction = Vector2.DOWN # Sensible default facing
var screen_size # Size of the game window
@onready var ray = $RayCast2D

func _ready() -> void:
	screen_size = get_viewport_rect().size
	global_position = Vector2(150, 100)
	
	#===============================================================================
	# The following code deals with the player inventory
	#===============================================================================
	var inv = Inventory.new()
	var apple = load("res://objects/apple/apple.tres")

	inv.changed.connect(func(): print("Inventory changed!"))

	inv.add(apple, 5)
	print("Apples: ", inv.count(apple))   # 5

	inv.add(apple, 97)                     # forces overflow into a 2nd slot
	print("Apples: ", inv.count(apple))   # 102
	print("Slots used: ", inv.slots.size())  # 2  (99 + 3)

	inv.remove(apple, 100)
	print("Apples: ", inv.count(apple))   # 2
	print("Slots used: ", inv.slots.size())  # 1  (empty slot cleaned up)
	

func _physics_process(delta):
	#===============================================================================
	# The following code deals with the player movement, animation, and interaction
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
		print("interact button has been pressed!")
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
