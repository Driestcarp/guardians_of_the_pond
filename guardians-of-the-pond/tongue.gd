extends Node2D
var do_damage = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func attack (enemy, damage_amount):
	get_child(0).play("tongue")
	while not do_damage:
		await get_tree().process_frame
	enemy.get_child(0).take_damage(damage_amount)
		
		
func _on_animated_sprite_2d_animation_finished() -> void:
	get_child(0).queue_free()
	queue_free()
	pass # Replace with function body.


func _on_animated_sprite_2d_frame_changed() -> void:
	do_damage = true
	pass # Replace with function body.
