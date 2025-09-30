extends Node2D
var mouse_is_hovering = false
var is_picked_up = false
var can_move = true
var tower_range = 200
var frog_damage = 1
var fire_rate = 2
var can_attack = true
var is_placed = false
var need_to_click = false


var red_circle: Panel
var gray_cirkle: Panel
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	gray_cirkle = get_child(2).get_child(0)
	red_circle = get_child(2).get_child(1)
	gray_cirkle.hide()
	red_circle.hide()
	pass # Replace with function body.
	
func get_first_enemy():
	var enemys = get_parent().get_parent().get_child(3).get_children()
	enemys = enemys.slice(1, enemys.size())
	var first_enemy_in_range 
	if enemys.size() > 0:
		for enemy in enemys: 
			if position.distance_to(enemy.position) < tower_range:
				if !first_enemy_in_range:
					first_enemy_in_range = enemy
				elif enemy.progress_ratio > first_enemy_in_range.progress_ratio:
					first_enemy_in_range = enemy
	
	if first_enemy_in_range:
		return first_enemy_in_range
	else:
		return null

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	temp_move_function()
	
	var first_enemy_in_range = get_first_enemy()
	if !first_enemy_in_range:
		return
	var first_enemy_in_range_pos = first_enemy_in_range.position
	var angle_to_enemy = position.direction_to(first_enemy_in_range_pos)
	var distance_to_enemy = position.distance_to(first_enemy_in_range_pos)
	
	
	if (!is_picked_up and distance_to_enemy < tower_range):
		rotation = angle_to_enemy.angle()
		attack_enemy(first_enemy_in_range)



func temp_move_function(): #should be moved to cardmanager code.
	if (mouse_is_hovering and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and can_move):
		get_parent().holding_tower = true
		is_picked_up = true
		need_to_click = false
	
	if(!Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and is_picked_up and can_be_placed() and !need_to_click):
		can_move = false
		is_picked_up = false
		get_parent().holding_tower = false
	elif (!Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and is_picked_up and !can_be_placed()):
		need_to_click = true
			
	if (is_picked_up):
		position = get_global_mouse_position()


func can_be_placed():
	if get_parent().can_be_placed == 0:
		return true
	return false
	#return true
	
func attack_enemy(enemy):
	if can_attack:
		var tongue = load("res://tongue.tscn").instantiate()
		add_child(tongue)
		tongue.attack(enemy, frog_damage)
		can_attack = false
		await get_tree().create_timer(1.0 / fire_rate).timeout
		can_attack = true
	
func _on_area_2d_2_mouse_entered() -> void:
	if get_parent().holding_tower == false:
		if can_be_placed():
			gray_cirkle.show()
		else:
			red_circle.show()
	mouse_is_hovering = true
	if is_placed:
		get_parent().can_be_placed += 1


func _on_area_2d_2_mouse_exited() -> void:
	if get_parent().holding_tower == false:
		if can_be_placed():
			gray_cirkle.hide()
		else:
			red_circle.hide()
	mouse_is_hovering = false
	
	if is_placed:
		get_parent().can_be_placed -= 1
		
	if can_move == false:
		is_placed = true
	
func function_to_be_put_in_card_manager():
	pass
