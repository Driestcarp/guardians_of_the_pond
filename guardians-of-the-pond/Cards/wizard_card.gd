extends Node2D

var red_range : Panel
var gray_range : Panel
var frog : Area2D
var card : Area2D
var player_hand : Node2D

const cost = 40

var is_hovering = false
var picked_up = false

var is_to_expensive = true

var can_be_placed = true
var can_be_placed_frogs = true
var can_be_placed_path = true

var x_pos_before_pickup
var y_pos_before_pickup

var first_mouse_input = true
var is_colliding_with = 0
var path : TileMapLayer

signal remove(card: Node2D, cost: int)



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	path = get_parent().get_parent().get_child(2)
	player_hand = get_parent()
	card = get_child(0)
	frog = get_child(1)
	red_range = frog.get_child(2)
	red_range.hide()
	frog.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if is_to_expensive:
		modulate.r = 0.7
		modulate.g = 0.7
		modulate.b = 0.7
	else:
		modulate.r = 1
		modulate.g = 1
		modulate.b = 1
		
	var local_pos = path.to_local(get_global_mouse_position())  # converts global -> TileMap local
	var tile = path.local_to_map(local_pos)   # converts local pos -> tile coords
	var currtile = path.get_cell_atlas_coords( tile)
	var allowed_y = [0, 1, 2 , 3, 4, 5]
	can_be_placed_path = currtile.x == 0 and currtile.y in allowed_y
	
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and picked_up and first_mouse_input and can_be_placed:
		picked_up = false
		player_hand.selected_card = null
		if global_position.y >= 800:
			position.y = y_pos_before_pickup
			position.x = x_pos_before_pickup
		else:
			var tower_scene = load("res://Towers/tongue_frog.tscn")
			var tower_instance = tower_scene.instantiate()
			tower_instance.position = get_global_mouse_position()
			player_hand.get_parent().get_child(4).add_child(tower_instance)
			remove.emit(self, cost)
		
			
	elif Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and is_hovering and first_mouse_input and !player_hand.selected_card and !is_to_expensive:
		picked_up = true
		player_hand.selected_card = self
		x_pos_before_pickup = position.x
		y_pos_before_pickup = position.y
		
	if picked_up and Input.is_action_pressed("ui_cancel"):
		picked_up = false
		player_hand.selected_card = null
		position.y = y_pos_before_pickup
		position.x = x_pos_before_pickup
		frog.hide()
		card.show()
	
	if picked_up:
		if global_position.y < 800:#position.y < player_hand.HAND_Y_POS - player_hand.position.y -100:
			card.hide()
			frog.show()
		else:
			frog.hide()
			card.show()
			
		can_be_placed = can_be_placed_frogs and can_be_placed_path
		if can_be_placed:
			red_range.hide()
		else:
			red_range.show()
		
		global_position = get_global_mouse_position()
		
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		first_mouse_input = false
	else:
		first_mouse_input = true
	


func _on_area_2d_mouse_entered() -> void:
	if player_hand.selected_card == null:
		is_hovering = true
		self.scale += Vector2(0.1, 0.1)
		self.z_index = 2


func _on_area_2d_mouse_exited() -> void:
	if is_hovering and (player_hand.selected_card == null or player_hand.selected_card == self):
		is_hovering = false
		self.scale -= Vector2(0.1, 0.1)
		self.z_index = 1


func _on_frog_area_entered(area: Area2D) -> void:
	is_colliding_with += 1
	can_be_placed_frogs = false


func _on_frog_area_exited(area: Area2D) -> void:
	is_colliding_with -= 1
	if is_colliding_with <= 0:
		can_be_placed_frogs = true
