extends Node2D
var mouse_is_hovering = false
var is_picked_up = false
var can_move = true
var range = 200
var frog_damage = 1
var fire_rate = 2
var can_attack = true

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
		return first_enemy_in_range
	else:
		return null

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if (mouse_is_hovering and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and can_move):
		is_picked_up = true
	
	if(!Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and is_picked_up):
		can_move = false
		is_picked_up = false
	
	if (is_picked_up):
		position = get_global_mouse_position()
		
	var first_enemy_in_range = get_first_enemy()
	if !first_enemy_in_range:
		return
	var first_enemy_in_range_pos = first_enemy_in_range.position
	var angle_to_enemy = position.direction_to(first_enemy_in_range_pos)
	var distance_to_enemy = position.distance_to(first_enemy_in_range_pos)
	
	
	if (!is_picked_up and distance_to_enemy < range):
		rotation = angle_to_enemy.angle()
		
		attack_enemy(first_enemy_in_range)
	
	
func attack_enemy(enemy):
	if can_attack:
		var tongue = load("res://tongue.tscn").instantiate()
		#tongue.rotation = rotation
		add_child(tongue)
		enemy.get_child(0).take_damage(frog_damage)
		can_attack = false
		await get_tree().create_timer(1.0 / fire_rate).timeout
		can_attack = true
	
func _on_area_2d_2_mouse_entered() -> void:
	get_child(0).get_child(0).show()
	mouse_is_hovering = true


func _on_area_2d_2_mouse_exited() -> void:
	get_child(0).get_child(0).hide()
	mouse_is_hovering = false
