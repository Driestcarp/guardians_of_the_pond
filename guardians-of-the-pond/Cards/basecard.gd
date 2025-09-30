extends Node2D

var red_range : Panel
var gray_range : Panel
var frog : Area2D
var card : Area2D
var player_hand : Node2D

var is_hovering = false
var picked_up = false
var can_be_palced = true

var x_pos_before_pickup
var y_pos_before_pickup

var first_mouse_input = true
var is_colliding_with = 0
var path :Path2D

signal remove(card: Node2D)



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	path = get_parent().get_parent().get_child(3)
	player_hand = get_parent()
	card = get_child(0)
	frog = get_child(1)
	red_range = frog.get_child(2)
	red_range.hide()
	frog.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if global_position.y < 800:#position.y < player_hand.HAND_Y_POS - player_hand.position.y -100:
		card.hide()
		frog.show()
	else:
		frog.hide()
		card.show()
		
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and picked_up and first_mouse_input and can_be_palced:
		picked_up = false
		if global_position.y >= 800:
			position.y = y_pos_before_pickup
			position.x = x_pos_before_pickup
		else:
			var tower_scene = load("res://tower.tscn")
			var tower_instance = tower_scene.instantiate()
			tower_instance.position = get_global_mouse_position()
			get_parent().get_parent().get_child(4).add_child(tower_instance)
			tower_instance.is_picked_up = false
			tower_instance.can_move = false
			tower_instance.is_placed = true
			remove.emit(self)
		
			
	elif Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and is_hovering and first_mouse_input:
		picked_up = true
		x_pos_before_pickup = position.x
		y_pos_before_pickup = position.y
	
	if picked_up:
		var mouse_pos = get_global_mouse_position()
		mouse_pos.x = mouse_pos.x - card.get_child(0).shape.extents.x
		mouse_pos.y = mouse_pos.y - card.get_child(0).shape.extents.y
		#global_position = mouse_pos
		global_position = get_global_mouse_position()
		
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		first_mouse_input = false
	else:
		first_mouse_input = true
	


func _on_area_2d_mouse_entered() -> void:
	is_hovering = true
	self.scale += Vector2(0.1, 0.1)
	self.z_index = 2
	pass # Replace with function body.


func _on_area_2d_mouse_exited() -> void:
	is_hovering = false
	self.scale -= Vector2(0.1, 0.1)
	self.z_index = 1
	pass # Replace with function body.


func _on_frog_body_entered(body: Node2D) -> void:
	print(body)
	#if (body == CollisionShape2D):
		
	


func _on_frog_area_entered(area: Area2D) -> void:
	is_colliding_with += 1
	can_be_palced = false
	red_range.show()


func _on_frog_area_exited(area: Area2D) -> void:
	is_colliding_with -= 1
	if is_colliding_with <= 0:
		can_be_palced = true
		red_range.hide()
