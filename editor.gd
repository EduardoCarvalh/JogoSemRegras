extends TextEdit
var Note = ""
var ismousein = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
func _input(event):
	var EditRect = self.get_global_rect()
	var ButtonRect = $Button.get_global_rect()
	if event is InputEventMouseButton and event.pressed:
		if !(EditRect.has_point(event.position) or ButtonRect.has_point(event.position)):
			release_focus()
			self.text = Note
			$"../..".visible = false
			Polygon2d.EditorOpen = false


func _on_button_pressed() -> void:
	Note = self.text
