extends Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$Control/Jogadores/Label.text = str(PlayerCount.PlayerCount)


func _on_add_pressed() -> void:
	PlayerCount.PlayerCount += 1


func _on_neg_pressed() -> void:
	if PlayerCount.PlayerCount > 0:
		PlayerCount.PlayerCount -= 1


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Jogo.tscn")
