extends CharacterBody2D
@export var speed = 125
@export var max_hp: int = 5
var hp: int
var damage_amount = 1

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
	# After 0.2s, switch back
	await get_tree().create_timer(0.2).timeout
	modulate.g = 1
	modulate.b = 1
	return
	var sprite = get_child(1)
	var current_frame = sprite.frame
	sprite.play("taking_damage")
	sprite.frame = current_frame   # keep same frame index

	# After 0.2s, switch back
	await get_tree().create_timer(0.2).timeout
	if hp > 0 and sprite.is_inside_tree():
		var f = sprite.frame
		sprite.play("default")
		sprite.frame = f   # sync frame back
		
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
		
		
