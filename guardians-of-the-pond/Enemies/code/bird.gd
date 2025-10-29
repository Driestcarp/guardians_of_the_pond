extends CharacterBody2D
@export var speed = 60
@export var max_hp: int = 250
var hp: int
var damage_amount = 50

signal death()

#Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_parent().progress_ratio = 0.0
	hp = max_hp
	z_index = 99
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
	# After 0.2s, switch back
	await get_tree().create_timer(0.2).timeout
	modulate.g = 1
	modulate.b = 1
	return
		
func die():
	death.emit(100)
	queue_free()
	get_parent().queue_free()

#Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var prev_progression = get_parent().progress_ratio
	get_parent().set_progress(get_parent().get_progress() + speed*delta*2)
	if get_parent().progress_ratio < prev_progression:
		get_parent().get_parent().get_parent().take_damage_from_enemy(damage_amount)
		die()
		
		
