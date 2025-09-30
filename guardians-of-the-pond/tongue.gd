extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#maybe add collision to other enemys to do damage to all?
	pass

func attack (enemy, damage_amount):
	get_child(0).play("tongue")
	enemy.get_child(0).take_damage(damage_amount)
		
		
func _on_animated_sprite_2d_animation_finished() -> void:
	get_child(0).queue_free()
	queue_free()
	pass # Replace with function body.
