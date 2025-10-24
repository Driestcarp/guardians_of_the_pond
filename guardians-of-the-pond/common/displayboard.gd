extends Node2D

var wave := 0
var waveLabel
var hpLabel

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	waveLabel = $WAVE
	var wavemanager = get_parent().get_node("level_path").get_node("WaveManager2")
	wavemanager.connect("wave_done", Callable(self, "_on_wave_done"))
	waveLabel.text = "Wave: " + str(wave + 1)
	
	hpLabel = $HP
	var topnode = get_parent()
	topnode.connect("update_hp", Callable(self, "_on_hp_update"))

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_wave_done() -> void:
	wave += 1
	waveLabel.text = "Wave: " + str(wave + 1)

func _on_hp_update(hp: int) -> void:
	hpLabel.text = "HP: " + str(hp)
	 
