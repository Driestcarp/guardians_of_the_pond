extends Node2D

var amount_of_levels = 5

func _ready() -> void:
	for i in range(amount_of_levels):
		print(!SaveManager.is_level_unlocked(i + 1))
		get_child(i).disabled = !SaveManager.is_level_unlocked(i + 1)


#LEVEL 1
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
		get_tree().change_scene_to_file("res://levels/level4/level4.tscn")

func _on_level_4_button_down() -> void:
	get_child(3).scale = Vector2(0.9, 0.9)

func _on_backbutton_pressed() -> void:
	get_tree().change_scene_to_file("res://menu/main_screen.tscn")
