extends CharacterBody2D

@export var walk_speed = 100.0
@export var sprint_speed = 250.0

@onready var last_direction = "down"
# Cache the node so Godot doesn't have to search for it every frame
@onready var animated_sprite = $AnimatedSprite2D2

func _ready():
	animated_sprite.play("idle_" + last_direction)

func _physics_process(_delta):
	# get_vector handles opposite-key cancellation and diagonal input for you
	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	var is_sprinting = Input.is_action_pressed("sprint")

	if direction != Vector2.ZERO:
		# Flip based on horizontal movement
		# Pick a facing direction for the animation (4-way, biased to dominant axis)
		if abs(direction.x) > abs(direction.y):
			last_direction = "right" if direction.x > 0 else "left"
		else:
			last_direction = "down" if direction.y > 0 else "up"

		var prefix = "run_" if is_sprinting else "walk_"
		animated_sprite.play(prefix + last_direction)
	else:
		animated_sprite.play("idle_" + last_direction)

	var speed = sprint_speed if is_sprinting else walk_speed
	velocity = direction * speed
	move_and_slide()
