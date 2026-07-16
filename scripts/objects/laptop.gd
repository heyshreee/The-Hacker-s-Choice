extends Area2D

@onready var press_e = $PressE

var player_inside = false

@onready var dialogue = get_tree().current_scene.get_node("DialogueBox")

func _ready():
	press_e.visible = false

func _on_body_entered(body):
	if body.name == "Player":
		player_inside = true
		press_e.visible = true

func _on_body_exited(body):
	if body.name == "Player":
		player_inside = false
		press_e.visible = false
		dialogue.hide_dialogue()

func _process(_delta):
	if player_inside and Input.is_action_just_pressed("interact"):
		
		if !dialogue.visible:
			dialogue.show_dialogue(
		"""
			Connecting...

			Unknown IP Detected

			IP: [color=#39FF14]185.44.92.14[/color]

			Encrypted File Found

			[color=#00D9FF]Mission Started:[/color]

			Investigate the University Network.
		"""
		)
