extends Control
var level 
func _ready() -> void:
	#for child_node in get_tree().root.get_children():
		#print(child_node)
#func _on_button_pressed() -> void:
#	get_tree().change_scene_to_file("res://level1/level1.tscn")
	pass




func _on_texture_button_button_down() -> void:
	get_child(1).scale = Vector2(0.9, 0.9)
	pass # Replace with function body.


func _on_texture_button_button_up() -> void:
	get_child(1).scale = Vector2(1, 1)
	get_tree().change_scene_to_file("res://menu/levelselect.tscn")
	pass # Replace with function body.


func _on_button_pressed() -> void:
	get_tree().quit()



func _on_deckbuilderbuttom_pressed() -> void:
	get_tree().change_scene_to_file("res://deckbuilder/deckbuilder.tscn")


func _on_quit_button_pressed() -> void:
	get_tree().quit()
