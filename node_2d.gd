extends Node2D

var Rules = []
var Edits = []
var Boxes = []
var harmonizer = Node2D.new()
@onready var caixa = preload("res://display.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.add_child(harmonizer)

func _process(delta: float) -> void:
	if $Control/VScrollBar.changed:
		harmonizer.position.y = -$Control/VScrollBar.value * 3

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _input(event):
	if event.is_action_pressed("HideRules"):
		if $Control.visible == true:
			$Control.visible = false
		else:
			$Control.visible = true
	
	if event.is_action_pressed("toggle_fullscreen"):
		toggle_borderless()

func toggle_borderless():
	var is_borderless = DisplayServer.window_get_flag(DisplayServer.WINDOW_FLAG_BORDERLESS)

	if is_borderless:
		# Step 1: remove borderless
		DisplayServer.window_set_flag(DisplayServer.WINDOW_FLAG_BORDERLESS, false)
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)

		await get_tree().process_frame

		# Step 2: restore window
		DisplayServer.window_set_size(Vector2i(1152, 752))
		DisplayServer.window_set_position(Vector2i(100, 100))

	else:
		# Step 1: ensure windowed
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)

		await get_tree().process_frame

		# Step 2: go borderless
		DisplayServer.window_set_flag(DisplayServer.WINDOW_FLAG_BORDERLESS, true)

		var screen = DisplayServer.window_get_current_screen()
		var pos = DisplayServer.screen_get_position(screen)
		var size = DisplayServer.screen_get_size(screen)

		DisplayServer.window_set_position(pos)
		DisplayServer.window_set_size(size)

func PrepareText(n):
	if n == 0:
		#fixing up the rules
		Rules[n].bbcode_enabled = true
		Rules[n].size = Vector2(180,40)
		Rules[n].text = "[color=#000000] Teste teste isso é um teste bem testado[/color]"
		#fixing up the edit buttons
		Edits[n].text = "E"
		Edits[n].size = Vector2(30,30)
		Edits[n].position = Vector2(150,40)
		#correcting the editors
		Boxes[n].visible = false
	else:
		#Rules
		Rules[n].bbcode_enabled = true
		Rules[n].size = Vector2(180,40)
		Rules[n].position = Rules[n-1].position + Vector2(0,80)
		Rules[n].text = "[color=#000000] Isso é apenas um placeholder[/color]"
		#Edit buttons
		Edits[n].size = Vector2(30,30)
		Edits[n].position = Edits[n-1].position + Vector2(0,80)
		Edits[n].text = "E"
		#correcting the editors
		Boxes[n].visible = false
func open_editor(n):
	if Polygon2d.EditorOpen == false:
		Boxes[n].visible = true
		Polygon2d.EditorOpen = true
	else:
		pass

func update_text(n):
	Rules[n].text = Boxes[n].get_node("Control/TextEdit").text
	Rules[n].add_theme_color_override("default_color", Color.BLACK)
func _on_adicionar_regra_pressed() -> void:
	if Rules.size() == 0:
		Rules.append(RichTextLabel.new())
		harmonizer.add_child(Rules[0])
		if Edits.size() == 0:
			Edits.append(Button.new())
			Edits[0].pressed.connect(Callable(self, "open_editor").bind(0))
			harmonizer.add_child(Edits[0])
		if Boxes.size() == 0:
			Boxes.append(caixa.instantiate())
			harmonizer.add_child(Boxes[0])
			Boxes[0].get_node("Control/TextEdit/Button").pressed.connect(Callable(self,"update_text").bind(0))
		PrepareText(0)
	else:
		Rules.append(RichTextLabel.new())
		harmonizer.add_child(Rules[Rules.size()-1])
		Edits.append(Button.new())
		Edits[Edits.size()-1].pressed.connect(Callable(self, "open_editor").bind(Edits.size()-1))
		harmonizer.add_child(Edits[Edits.size()-1])
		Boxes.append(caixa.instantiate())
		harmonizer.add_child(Boxes[Boxes.size()-1])
		Boxes[Boxes.size()-1].get_node("Control/TextEdit/Button").pressed.connect(Callable(self,"update_text").bind(Boxes.size()-1))
		PrepareText(Rules.size()-1)
