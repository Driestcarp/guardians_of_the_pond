extends Node2D
var can_be_placed = 0
var holding_tower = false

func _ready() -> void:
	get_child(0).can_move = false
	get_child(0).is_placed = true
