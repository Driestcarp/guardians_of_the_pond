extends Node2D

# LEVEL 1
func _on_texture_button_pressed() -> void:
	get_child(0).scale = Vector2(1, 1)
	get_tree().change_scene_to_file("res://levels/level1/level1.tscn")


func _on_texture_button_button_down() -> void:
	get_child(0).scale = Vector2(0.9, 0.9)

# LEVEL 2
func _on_level_2_pressed() -> void:
	get_child(1).scale = Vector2(1, 1)
	get_tree().change_scene_to_file("res://levels/level2/level2.tscn")
	


func _on_level_2_button_down() -> void:
	get_child(1).scale = Vector2(0.9, 0.9)

# LEVEL 3
func _on_level_3_pressed() -> void:
	get_child(2).scale = Vector2(1, 1)
	get_tree().change_scene_to_file("res://levels/level3/level3.tscn")


func _on_level_3_button_down() -> void:
	get_child(2).scale = Vector2(0.9, 0.9)

# LEVEL 4
func _on_level_4_pressed() -> void:
	pass # Replace with function body.
	
func _on_level_4_button_down() -> void:
	pass # Replace with function body.

# LEVEL 5
func _on_level_5_pressed() -> void:
	pass # Replace with function body.

func _on_level_5_button_down() -> void:
	pass # Replace with function body.

# LEVEL 6
func _on_level_6_pressed() -> void:
	pass # Replace with function body.


func _on_level_6_button_down() -> void:
	pass # Replace with function body.

# LEVEL 7
func _on_level_7_pressed() -> void:
	pass # Replace with function body.


func _on_level_7_button_down() -> void:
	pass # Replace with function body.
