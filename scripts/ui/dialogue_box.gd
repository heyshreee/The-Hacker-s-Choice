extends CanvasLayer

@onready var dialogue_text = $Panel/PanelContainer/MarginContainer/VBoxContainer/RichTextLabel
@onready var continue_label = $Panel/PanelContainer/MarginContainer/VBoxContainer/HBoxContainer/ContinueLabel

@onready var margin_container = $Panel/PanelContainer/MarginContainer

func _ready():
	hide()

func _process(_delta):
	if visible and Input.is_action_just_pressed("continue_dialogue"):
		hide_dialogue()
		
		
func show_dialogue(message: String):
	show()
	dialogue_text.text = message
	continue_label.show()

func hide_dialogue():
	hide()
	
