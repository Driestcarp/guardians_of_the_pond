extends CharacterBody2D
@export var speed = 50
@export var damage_amount = 2
@export var max_hp: int = 60
var hp: int

signal death()
#Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_parent().progress_ratio = 0.0
	hp = max_hp
	pass # Replace with function body.

		
func take_damage(amount: int) -> void:
	hp -= amount
	if hp <= 0:
		die()
	else:
		flash_hurt()

func flash_hurt() -> void:
	modulate.g = 0
	modulate.b = 0
	await get_tree().create_timer(0.2).timeout
	modulate.g = 1
	modulate.b = 1
		
func die():
	
	death.emit(RandomCoins.get_random_coins())
	queue_free()
	get_parent().queue_free()

#Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var prev_progression = get_parent().progress_ratio
	get_parent().set_progress(get_parent().get_progress() + speed*delta*2)
	if get_parent().progress_ratio < prev_progression:
		get_parent().get_parent().get_parent().take_damage_from_enemy(damage_amount)
		die()
		
		
