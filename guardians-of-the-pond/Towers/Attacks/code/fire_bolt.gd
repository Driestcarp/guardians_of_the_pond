extends Node2D
var sprite : AnimatedSprite2D
var damage_amount 
var speed = 1000
var enemy : PathFollow2D
var explode = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	sprite = $AnimatedSprite2D
	#sprite.sprite_frames.set_animation_speed("run", attack_speed)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if !enemy:
		queue_free()
		return
	if explode:
		sprite.play("explotion")
		rotation += randf_range(-0.1, 0.1)
		scale = scale * 0.95
		modulate.a = modulate.a * 0.95
	else :
		var to_enemy = (enemy.global_position - global_position).normalized()
		rotation = global_position.direction_to(enemy.global_position).angle()
		global_position += to_enemy * speed * delta
	pass
	
	
	


func _on_bolt_body_entered(body: Node2D) -> void:
	if body.get_parent() == enemy:
		explode = true
		# set time, then die
