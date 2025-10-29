extends Node2D

@export var enemy_path :  Path2D
@export var tbw := 5

var auto_start = false
var lvl_list : Array
var current_level
var WaveData : Object
signal UpdateCoins()

signal new_wave()
signal wave_done()

signal all_waves_done()

var current_wave := 0
var spawning := false
var horn_sound : AudioStreamPlayer2D
var win_sound : AudioStreamPlayer2D

func _ready() -> void:
	horn_sound = $horn
	win_sound = $win
	current_level = get_parent().get_parent().name.to_int()
	print("current_level: ", current_level)
	lvl_list.append(Level2Waves)
	lvl_list.append(Level2Waves)
	lvl_list.append(Level2Waves)
	lvl_list.append(Level2Waves)
	lvl_list.append(Level2Waves)  
	if current_level == 99:
		WaveData = TeaserLvl
	else:
		WaveData = lvl_list[current_level - 1]
	enemy_path = get_parent()
	#start_wave(current_wave)
	
func start_wave(wave_index: int) -> void:
	horn_sound.play()
	if wave_index >= WaveData.waves.size():
		spawning = false
		print("ALL WAVES COMPLETED!")
		return
	spawning = true

	var wave = WaveData.waves[wave_index]
	spawn_wave(wave)
	
func spawn_wave(wave: Dictionary) -> void:
	new_wave.emit(current_wave)
	for group in wave.enemies:
		var enemy_scene: PackedScene = load(group.type)
		var count: int = group.count
		var rate: float = group.spawn_rate
		for i in count:
			spawn_enemy(enemy_scene)
			await get_tree().create_timer(1/rate).timeout
	spawning = false
	while get_parent().get_children().size() > 1:
		if get_tree() == null:
			return
		await get_tree().process_frame
		
	
	wave_done.emit()
	
	current_wave = current_wave + 1
	if current_wave >= WaveData.waves.size():
		print("ALL WAVES DONE!")
		win_sound.play()
		all_waves_done.emit()
	#await get_tree().create_timer(tbw).timeout
	#start_wave(current_wave)
	can_start = true
	if auto_start:
		start_wave(current_wave)
		$Startbutton/StartLabel.text = "Pause"
	else:
		$Startbutton/StartLabel.text = "Next wave"
		
	
func spawn_enemy(scene: PackedScene) -> void:
	var enemy = scene.instantiate()
	var follower := PathFollow2D.new()
	enemy_path.add_child.call_deferred(follower)
	follower.add_child(enemy)
	enemy.connect("death", Callable(self, "_on_enemy_death"))
	

#func _on_start_pressed() -> void:
#	if can_start:
#		start_wave(current_wave)
#		can_start = false
#		get_child(0).text = "Pause"
#	elif get_tree().paused:
#		get_tree().paused = false
#		get_child(0).text = "Pause"
#	elif !get_tree().paused:
#		get_tree().paused = true
#		get_child(0).text = "Continue"
	

func _on_enemy_death(amount: int):
	UpdateCoins.emit(amount)


func _on_toggle_pressed() -> void:
	auto_start = !auto_start
	if auto_start:
		get_child(1).text = "Auto: ON"
	else:
		get_child(1).text = "Auto: OFF"

var can_start = true
func _on_start_button_pressed() -> void:
	if can_start:
		start_wave(current_wave)
		can_start = false
		$Startbutton/StartLabel.text = "Pause"
	elif get_tree().paused:
		get_tree().paused = false
		$Startbutton/StartLabel.text = "Pause"
	elif !get_tree().paused:
		get_tree().paused = true
		$Startbutton/StartLabel.text = "Continue"

func _on_togglebutton_pressed() -> void:
	auto_start = !auto_start
	if auto_start:
		$Togglebutton/ToggleLabel.text = "Auto: ON"
	else:
		$Togglebutton/ToggleLabel.text = "Auto: OFF"


func _on_quitbutton_pressed() -> void:
	get_tree().change_scene_to_file("res://menu/main_screen.tscn")
	# get_tree().quit()
	pass # Replace with function 
