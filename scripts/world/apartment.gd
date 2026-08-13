extends Node2D

var story_ui


func _ready() -> void:

	var story_scene = preload(
		"res://scenes/ui/story/story_ui.tscn"
	)

	story_ui = story_scene.instantiate()

	add_child(story_ui)

	story_ui.load_story(
		"res://story/apartment/wake_up.json"
	)
