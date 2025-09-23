extends CharacterBody2D
@export var speed = 150
@export var max_hp: int = 10
var hp: int
var damage_amount = 1

#Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_parent().progress_ratio = 0.0
	hp = max_hp
	pass # Replace with function body.

		
func take_damage(amount: int) -> void:
	hp -= amount
	if hp <= 0:
		die()
		
func die():
	queue_free()
	get_parent().queue_free()

#Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var prev_progression = get_parent().progress_ratio
	get_parent().set_progress(get_parent().get_progress() + speed*delta*2)
	if get_parent().progress_ratio < prev_progression:
		get_parent().get_parent().get_parent().take_damage_from_enemy(damage_amount)
		die()
		
		
