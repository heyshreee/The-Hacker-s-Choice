extends Node2D

@onready var locked: TileMapLayer = $locked
@onready var unlocked: TileMapLayer = $unlocked
@onready var collision: CollisionShape2D = $StaticBody2D/CollisionShape2D

@onready var interaction_area: Area2D = $InteractionArea
@onready var press_e: Label = $PressE

var player_entered := false
var is_locked := true


func _ready() -> void:
	locked.visible = true
	unlocked.visible = false
	press_e.visible = false
	collision.disabled = false


func _process(_delta: float) -> void:
	if player_entered and Input.is_action_just_pressed("interact"):
		interact_with_door()

func _on_interaction_area_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		player_entered = true
		press_e.visible = true
		print("Player enterd")


func _on_interaction_area_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		player_entered = false
		press_e.visible = false
		print("Player leave")

func interact_with_door() -> void:
	if is_locked:
		unlock_door()
	else:
		print("Door is already unlocked.")


func unlock_door() -> void:
	is_locked = false

	locked.visible = false
	unlocked.visible = true

	collision.set_deferred("disabled", true)

	print("Door unlocked!")
