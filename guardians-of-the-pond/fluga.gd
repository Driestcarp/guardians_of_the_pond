extends CharacterBody2D
@export var speed = 150
@export var max_hp: int = 10
var hp: int

#Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_parent().progress_ratio = 0.9
	hp = max_hp
	pass # Replace with function body.


#Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var prev_progression = get_parent().progress_ratio
	get_parent().set_progress(get_parent().get_progress() + speed*delta)
	if get_parent().progress_ratio < prev_progression:
		get_parent().queue_free()
