extends Node2D
@export var tower_range = 95
@export var frog_damage = 3
@export var attack_speed = 1
var can_attack = true


var gray_cirkle : Panel
var sword_area : Area2D
var animatedsprite : AnimatedSprite2D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	sword_area = $"Sword Area"
	animatedsprite = $Area2D/CollisionShape2D/Node2D
	gray_cirkle = $range_cirkle/gray
	gray_cirkle.hide()
	sword_area.scale = Vector2(0,0)
	print()
		
	animatedsprite.sprite_frames.set_animation_speed("attack", 14)
	pass # Replace with function body.
	
func get_first_enemy():
	var enemys = get_parent().get_parent().get_child(3).get_children()
	enemys = enemys.slice(1, enemys.size())
	var first_enemy_in_range 
	if enemys.size() > 0:
		for enemy in enemys: 
			if global_position.distance_to(enemy.global_position) < tower_range:
				if !first_enemy_in_range:
					first_enemy_in_range = enemy
				elif enemy.progress_ratio > first_enemy_in_range.progress_ratio:
					first_enemy_in_range = enemy
	if first_enemy_in_range:
		return first_enemy_in_range
	else:
		return null

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	
	var first_enemy_in_range = get_first_enemy()
	if !first_enemy_in_range:
		return
	var first_enemy_in_range_pos = first_enemy_in_range.global_position
	var angle_to_enemy = global_position.direction_to(first_enemy_in_range_pos)
	var distance_to_enemy = global_position.distance_to(first_enemy_in_range_pos)
	
	
	if (distance_to_enemy < tower_range):
		rotation = angle_to_enemy.angle()
		attack_enemy(first_enemy_in_range)
		


func attack_enemy(enemy):
	if can_attack:
		can_attack = false
		sword_area.scale = Vector2(1,1)
		animatedsprite.play("attack")
		await get_tree().create_timer(1.0).timeout
		can_attack = true
	
func _on_area_2d_mouse_entered() -> void:
	self.z_index = 1
	gray_cirkle.show()


func _on_area_2d_mouse_exited() -> void:
	self.z_index = 0
	gray_cirkle.hide()


func _on_sword_area_body_entered(body: Node2D) -> void:
	if body:
		body.take_damage(frog_damage)


func _on_node_2d_animation_finished() -> void:
	if animatedsprite.animation == "attack":
		sword_area.scale = Vector2(0,0)
		animatedsprite.play("default")
