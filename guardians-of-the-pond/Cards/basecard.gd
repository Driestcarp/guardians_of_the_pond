extends Node2D

signal remove(card: Node2D)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_area_2d_mouse_entered() -> void:
	self.scale += Vector2(0.1, 0.1)
	self.z_index = 2
	pass # Replace with function body.


func _on_area_2d_mouse_exited() -> void:
	self.scale -= Vector2(0.1, 0.1)
	self.z_index = 1
	pass # Replace with function body.


func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.is_pressed():
		var tower_scene = load("res://tower.tscn")
		var tower_instance = tower_scene.instantiate()
		get_parent().get_parent().get_child(4).add_child(tower_instance)
		var frogs = get_parent().get_parent().get_child(4).get_children()
		for frog in frogs:
			print("frog: ", frog, ". pos: ", frog.position)
		tower_instance.position = get_local_mouse_position()
		tower_instance.is_picked_up = true
		remove.emit(self)
