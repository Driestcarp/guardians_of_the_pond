extends Node2D
var mouse_is_hovering = false
var is_picked_up = false
var can_move = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_child(0).get_child(0).hide()
	pass # Replace with function body.
func get_first_enemy():
	var enemy_pos = get_parent().get_parent().get_child(3).get_child(0).position
	return enemy_pos

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var angle_to_enemy = position.direction_to(get_first_enemy())
	var distance_to_enemy = position.distance_to(get_first_enemy())
	
	
	if (mouse_is_hovering and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and can_move):
		is_picked_up = true
	
	if(!Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and is_picked_up):
		can_move = false
		is_picked_up = false
	
	if (!is_picked_up and distance_to_enemy < 200):
		rotation = angle_to_enemy.angle()
	
	if (is_picked_up):
		position = get_global_mouse_position()
	

func _on_area_2d_2_mouse_entered() -> void:
	get_child(0).get_child(0).show()
	mouse_is_hovering = true
	pass # Replace with function body.


func _on_area_2d_2_mouse_exited() -> void:
	get_child(0).get_child(0).hide()
	mouse_is_hovering = false
	pass # Replace with function body.
