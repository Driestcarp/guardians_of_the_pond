extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.



func _on_button_pressed() -> void:
	pass # Replace with function body.
	

func _on_button_2_pressed() -> void:
	get_tree().paused = !get_tree().paused
	
	pass # Replace with function body.

func _on_button_3_pressed() -> void:
	get_tree().change_scene_to_file("res://menu/main_screen.tscn")
	# get_tree().quit()
	pass # Replace with function body.


func _on_die_pressed() -> void:
	get_parent().hp = 0
	pass # Replace with function body.
