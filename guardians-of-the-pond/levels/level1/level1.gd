extends Node2D
var hp = 50

signal update_hp(hp: int)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var wave_manager = $level_path/WaveManager2
	wave_manager.connect("all_waves_done", Callable(self, "you_win"))
	
	update_hp.emit(hp)
	

func take_damage_from_enemy(damage_amount: int):
	hp -= damage_amount
	update_hp.emit(hp)
	if hp <= 0:
		you_lose("You let to many enemies get to the pond!")

func _process(delta: float) -> void:
	if hp <= 0:
		you_lose("You commited suicide!")

func you_lose(reason_to_your_loss):
	print(reason_to_your_loss)
	var overlay_screen = load("res://common/lose_screen.tscn").instantiate()
	overlay_screen.reason = reason_to_your_loss
	overlay_screen.z_index = 999

	#overlay_screen.pause_mode = Control.PAUSE_MODE_PROCESS
	var root = get_tree().root
	root.add_child(overlay_screen)
	get_tree().paused = true

func you_win():
	if hp <= 0:
		return
	
	print("YOU WON!")
	var overlay_screen = load("res://common/win_screen.tscn").instantiate()
	overlay_screen.text = "Level 1 cleared, you got new frogs in the Deck builder to check out!"
	overlay_screen.z_index = 999
	var root = get_tree().root
	root.add_child(overlay_screen)
	get_tree().paused = true
	
	
	if !SaveManager.has_card("Knight"):
		SaveManager.add_to_collection("Knight", 5)
	if !SaveManager.is_level_unlocked(2):
		SaveManager.unlock_level(2)
