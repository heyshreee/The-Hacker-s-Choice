extends CharacterBody2D

@export var walk_speed = 200.0
@export var sprint_speed = 350.0

@onready var last_direction = "down"

# Cache the node so Godot doesn't have to search for it every frame
@onready var animated_sprite = $AnimatedSprite2D

func _ready():
	animated_sprite.play("idle_" + last_direction)

func _physics_process(delta):
	var direction = Vector2.ZERO

	if Input.is_action_pressed("move_right"):
		direction = Vector2.RIGHT

	if Input.is_action_pressed("move_left"):
		direction = Vector2.LEFT

	if Input.is_action_pressed("move_down"):
		direction = Vector2.DOWN

	if Input.is_action_pressed("move_up"):
		direction = Vector2.UP
		
	# --- FLIP LOGIC ADDED HERE ---
	if direction.x > 0:
		animated_sprite.flip_h = false # Facing right
	elif direction.x < 0:
		animated_sprite.flip_h = true  # Facing left
	# -----------------------------
		
	if direction == Vector2.ZERO:
		animated_sprite.play("idle_" + last_direction)
	else:
		if abs(direction.x) > abs(direction.y):
			if direction.x > 0:
				last_direction = "right"
			else:
				last_direction = "left"
				animated_sprite.flip_h = false
		else:
			if direction.y > 0:
				last_direction = "down"
			else:
				last_direction = "up"
		
		animated_sprite.play("walk_"+last_direction)
		
	direction = direction.normalized()

	var speed = walk_speed
	if Input.is_action_pressed("sprint"):
		speed = sprint_speed

	velocity = direction * speed
	move_and_slide()
