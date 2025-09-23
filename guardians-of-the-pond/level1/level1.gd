extends Node2D
var hp = 10

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func take_damage_from_enemy(damage_amount: int):
	hp -= damage_amount
	if hp <= 0:
		you_lose("You let to many enemies get to the pond!")


func you_lose(reason_to_your_loss):
	pass
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
