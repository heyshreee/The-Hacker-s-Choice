extends Area2D


@onready var press_e = $PressE

var player_enter = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	press_e.visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
