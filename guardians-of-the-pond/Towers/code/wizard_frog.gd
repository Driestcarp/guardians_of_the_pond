extends Node2D
@export var tower_range = 300
@export var frog_damage = 500
@export var fire_rate = 0.66
var can_attack = true
var animatedsprite

var gray_cirkle : Panel
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	animatedsprite = $Area2D/CollisionShape2D/Node2D
	gray_cirkle = $range_cirkle/gray
	gray_cirkle.hide()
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
		animatedsprite.play("attack")
		var fire_bolt = load("res://Towers/Attacks/fire_bolt.tscn").instantiate()
		fire_bolt.enemy = enemy
		fire_bolt.damage_amount = frog_damage
		fire_bolt.global_position = global_position# + Vector2(44, 25.5)
		get_parent().add_child(fire_bolt)
		await get_tree().create_timer(1.0 / fire_rate).timeout
		can_attack = true
	
func _on_node_2d_animation_finished() -> void:
	if animatedsprite.animation == "attack":
		animatedsprite.play("default")

func _on_area_2d_2_mouse_entered() -> void:
	self.z_index = 1
	gray_cirkle.show()


func _on_area_2d_2_mouse_exited() -> void:
	self.z_index = 0
	gray_cirkle.hide()
