extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_child(0).play("tongue")
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_animated_sprite_2d_animation_finished() -> void:
	print("AAAA")
	get_child(0).queue_free()
	queue_free()
	pass # Replace with function body.
