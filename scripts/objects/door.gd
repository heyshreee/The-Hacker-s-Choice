extends Area2D


@onready var press_e = $PressE

var player_enter = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	press_e.visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if body.name == 'Player':
		player_enter = true
		press_e.visible = true


func _on_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		player_enter = false
		press_e.visible = false
