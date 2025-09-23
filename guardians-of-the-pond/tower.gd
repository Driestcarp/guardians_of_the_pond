extends Node2D
var mouse_is_hovering = false
var is_picked_up = false
var can_move = true
var range = 200

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_child(0).get_child(0).hide()
	pass # Replace with function body.
	
func get_first_enemy():
	var enemys = get_parent().get_parent().get_child(3).get_children()
	enemys = enemys.slice(1, enemys.size())
	var first_enemy_in_range 
	if enemys.size() > 0:
		for enemy in enemys: 
			if position.distance_to(enemy.position) < range:
				if !first_enemy_in_range:
					first_enemy_in_range = enemy
				elif enemy.progress_ratio > first_enemy_in_range.progress_ratio:
					first_enemy_in_range = enemy
	
	if first_enemy_in_range:
		return first_enemy_in_range.position
	else:
		return Vector2()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var first_enemy_in_ramge_pos = get_first_enemy()
	var angle_to_enemy = position.direction_to(first_enemy_in_ramge_pos)
	var distance_to_enemy = position.distance_to(first_enemy_in_ramge_pos)
	
	if (mouse_is_hovering and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and can_move):
		is_picked_up = true
	
	if(!Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and is_picked_up):
		can_move = false
		is_picked_up = false
	
	if (!is_picked_up and distance_to_enemy < range):
		rotation = angle_to_enemy.angle()
		attack_enemy(first_enemy_in_ramge_pos)
	
	if (is_picked_up):
		position = get_global_mouse_position()
	
func attack_enemy(enemy)
	pass
	
func _on_area_2d_2_mouse_entered() -> void:
	get_child(0).get_child(0).show()
	mouse_is_hovering = true
	pass # Replace with function body.


func _on_area_2d_2_mouse_exited() -> void:
	get_child(0).get_child(0).hide()
	mouse_is_hovering = false
	pass # Replace with function body.
