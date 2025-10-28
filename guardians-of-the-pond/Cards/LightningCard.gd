extends Node2D
var gray_range : Panel
var damage_area : Area2D
var card : Area2D
var player_hand : Node2D

@export var damage := 5

const cost := 5

var is_hovering = false
var picked_up = false

var is_to_expensive = true

var can_be_placed = true
var can_be_placed_frogs = true
var can_be_placed_path = true

var x_pos_before_pickup
var y_pos_before_pickup

var first_mouse_input = true

signal remove(card: Node2D, cost: int)


var flies_in_area: Array


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player_hand = get_parent()
	card = get_child(0)
	damage_area = get_child(1)
	damage_area.hide()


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
		
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and picked_up and first_mouse_input and can_be_placed:
		picked_up = false
		get_parent().selected_card = null
		if global_position.y >= 800:
			position.y = y_pos_before_pickup
			position.x = x_pos_before_pickup
		else:
			for fly in flies_in_area:
				fly.take_damage(damage)
			remove.emit(self, cost)
			queue_free()
		
			
	elif Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and is_hovering and first_mouse_input and !is_to_expensive:#and !get_parent().selected_card:
		picked_up = true
		get_parent().selected_card = self
		x_pos_before_pickup = position.x
		y_pos_before_pickup = position.y
		
	if picked_up and Input.is_action_pressed("ui_cancel"):
		picked_up = false
		get_parent().selected_card = null
		position.y = y_pos_before_pickup
		position.x = x_pos_before_pickup
		damage_area.hide()
		card.show()
	
	if picked_up:
		if global_position.y < 800:#position.y < player_hand.HAND_Y_POS - player_hand.position.y -100:
			card.hide()
			damage_area.show()
		else:
			damage_area.hide()
			card.show()
		
		global_position = get_global_mouse_position()
		
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		first_mouse_input = false
	else:
		first_mouse_input = true
	


func _on_area_2d_mouse_entered() -> void:
	if get_parent().selected_card == null:
		is_hovering = true
		self.scale += Vector2(0.1, 0.1)
		self.z_index = 2


func _on_area_2d_mouse_exited() -> void:
	if is_hovering and (get_parent().selected_card == null or get_parent().selected_card == self):
		is_hovering = false
		self.scale -= Vector2(0.1, 0.1)
		self.z_index = 1


	



func _on_damage_area_body_shape_entered(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	if body:
		if body.name == "Fluga":
			flies_in_area.append(body)


func _on_damage_area_body_shape_exited(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	if body:
		if body.name == "Fluga":
			var index = 0
			while index < flies_in_area.size():
				if flies_in_area[index] == body:
					flies_in_area.pop_at(index)
					break
				index += 1
			
