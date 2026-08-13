extends CanvasLayer


# =========================================================
# NODES
# =========================================================



@onready var story_root: Control = $StoryRoot
@onready var background: TextureRect = $StoryRoot/Background

@onready var character_name: Label = \
	$StoryRoot/StoryPanel/MarginContainer/VBoxContainer/CharacterName

@onready var message: Label = \
	$StoryRoot/StoryPanel/MarginContainer/VBoxContainer/Message

@onready var continue_label: Label = \
	$StoryRoot/StoryPanel/MarginContainer/VBoxContainer/Continue

@onready var overlay: ColorRect = $StoryRoot/Overlay

@export var fade_duration := 0.5

var fade_tween: Tween

# =========================================================
# STORY STATE
# =========================================================

var story_lines: Array = []
var current_line := 0
var is_playing := false


# =========================================================
# READY
# =========================================================

func _ready() -> void:
	# Story UI must continue working while the game is paused.
	process_mode = Node.PROCESS_MODE_ALWAYS

	# Hide story initially.
	story_root.visible = false


# =========================================================
# LOAD JSON STORY
# =========================================================

func load_story(path: String) -> void:

	if not FileAccess.file_exists(path):
		push_error("Story file not found: " + path)
		return


	var file := FileAccess.open(
		path,
		FileAccess.READ
	)

	if file == null:
		push_error("Could not open story file: " + path)
		return


	var json_text := file.get_as_text()

	file.close()


	var json := JSON.new()

	var error := json.parse(json_text)

	if error != OK:
		push_error(
			"JSON error in " +
			path +
			": " +
			json.get_error_message()
		)
		return


	var story_data = json.data


	if not story_data is Dictionary:
		push_error("Story JSON must contain an object.")
		return


	if not story_data.has("lines"):
		push_error("Story JSON does not contain 'lines'.")
		return


	play_story(story_data["lines"])


# =========================================================
# PLAY STORY
# =========================================================

func play_story(lines: Array) -> void:
	if lines.is_empty():
		return

	story_lines = lines
	current_line = 0
	is_playing = true

	story_root.visible = true

	get_tree().paused = true

	# Start transparent
	overlay.modulate.a = 0.0

	# Fade into cinematic mode
	fade_in()

	show_line()

# =========================================================
# SHOW CURRENT LINE
# =========================================================

func show_line() -> void:

	if current_line >= story_lines.size():
		finish_story()
		return


	var line: Dictionary = story_lines[current_line]


	# Character
	character_name.text = line.get(
		"character",
		""
	)


	# Dialogue
	message.text = line.get(
		"text",
		""
	)


	# Continue text
	continue_label.text = "[ E ] CONTINUE"


	# Background
	var background_path: String = line.get(
		"background",
		""
	)


	if background_path != "":

		var texture = load(background_path)

		if texture:
			background.texture = texture
		else:
			push_warning(
				"Background not found: " +
				background_path
			)


# =========================================================
# INPUT
# =========================================================

func _process(_delta: float) -> void:

	if not is_playing:
		return


	if Input.is_action_just_pressed("interact"):
		next_line()


# =========================================================
# NEXT LINE
# =========================================================

func next_line() -> void:

	current_line += 1


	if current_line >= story_lines.size():
		finish_story()
	else:
		show_line()


# =========================================================
# FINISH STORY
# =========================================================

func finish_story() -> void:
	is_playing = false

	fade_out()

	await fade_tween.finished

	story_root.visible = false

	story_lines.clear()
	current_line = 0

	get_tree().paused = false

	print("Story finished.")

func fade_in() -> void:
	if fade_tween:
		fade_tween.kill()

	fade_tween = create_tween()

	overlay.modulate.a = 0.0

	fade_tween.tween_property(
		overlay,
		"modulate:a",
		0.48,
		fade_duration
	)
func fade_out() -> void:
	if fade_tween:
		fade_tween.kill()

	fade_tween = create_tween()

	fade_tween.tween_property(
		overlay,
		"modulate:a",
		0.0,
		fade_duration
	)
