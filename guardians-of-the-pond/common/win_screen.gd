extends Control
@export var text:	String
func _ready() -> void:
	$VBoxContainer/Label2.text = text


func _on_button_3_pressed() -> void:
	get_tree().change_scene_to_file("res://menu/main_screen.tscn")
	get_tree().paused = false
	var a = get_tree().root
	for b in a.get_children():
		if b.name == "win_screen":
			a.remove_child(b)
