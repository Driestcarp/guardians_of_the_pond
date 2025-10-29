extends Node2D
var sprite : AnimatedSprite2D
var damage_amount 
var speed = 1000
var enemy : PathFollow2D
var explode = false
var explotion_area : Area2D
var life_time = 0.4
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	sprite = $AnimatedSprite2D
	explotion_area = $explotion
	explotion_area.scale = Vector2(0,0)
	#sprite.sprite_frames.set_animation_speed("run", attack_speed)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if !enemy and !explode:
		queue_free()
		return
	if explode:
		sprite.play("explotion")
		rotation += randf_range(-0.1, 0.1)
		#scale = scale * 0.95
		modulate.a = modulate.a * 0.9
	else :
		var to_enemy = (enemy.global_position - global_position).normalized()
		rotation = global_position.direction_to(enemy.global_position).angle()
		global_position += to_enemy * speed * delta
	pass
	
	
	


func _on_bolt_body_entered(body: Node2D) -> void:
	if body.get_parent() == enemy:
		explotion_area.scale = Vector2(1,1)
		explode = true
		await get_tree().create_timer(life_time).timeout
		queue_free()
		# set time, then die


func _on_explotion_body_entered(body: Node2D) -> void:
	if body:
		body.take_damage(damage_amount)
	pass # Replace with function body.
