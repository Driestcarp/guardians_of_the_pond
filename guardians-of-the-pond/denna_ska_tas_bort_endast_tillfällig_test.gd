extends Panel
var red_range : Panel
var frog : StaticBody2D
var card : StaticBody2D

var is_hovering = false
var picked_up = false

var x_pos_before_pickup

var first_mouse_input = true


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	card = get_child(0)
	frog = get_child(1)
	red_range = frog.get_child(2)
	red_range.hide()
	frog.hide()
	
func _process(delta: float) -> void:
	
	if position.y < -100:
		card.hide()
		frog.show()
	else:
		frog.hide()
		card.show()
		
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and picked_up and first_mouse_input:
		picked_up = false
		if position.y >= -100:
			position.y = 0
			position.x = x_pos_before_pickup
			
	elif Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and is_hovering and first_mouse_input:
		picked_up = true
		x_pos_before_pickup = position.x
	
	if picked_up:
		var mouse_pos = get_global_mouse_position()
		mouse_pos.x = mouse_pos.x - card.get_child(0).shape.extents.x
		mouse_pos.y = mouse_pos.y - card.get_child(0).shape.extents.y
		print("mouse pos = ", mouse_pos)
		# position.x  = mouse_pos.x
		# position.y  = mouse_pos.y - 880
		print("pos = ", position)
		global_position = mouse_pos
		
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		first_mouse_input = false
	else:
		first_mouse_input = true
	


func _on_card_mouse_entered() -> void:
	is_hovering = true
	print("Hovering")


func _on_card_mouse_exited() -> void:
	is_hovering = false
	print("not Hovering")
