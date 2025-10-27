extends Node2D
var hp = 100

signal update_hp(hp: int)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_hp.emit(hp)

func take_damage_from_enemy(damage_amount: int):
	hp -= damage_amount
	update_hp.emit(hp)

	if hp <= 0:
		you_lose("You let to many enemies get to the pond!")

func _process(delta: float) -> void:
	if hp <= 0:
		you_lose("You commited suicide!")

func you_lose(reason_to_your_loss):
	print(reason_to_your_loss)
	var overlay_screen = load("res://lose_screen.tscn").instantiate()
	overlay_screen.reason = reason_to_your_loss
	#overlay_screen.pause_mode = Control.PAUSE_MODE_PROCESS
	var root = get_tree().root
	root.add_child(overlay_screen)
	get_tree().paused = true
