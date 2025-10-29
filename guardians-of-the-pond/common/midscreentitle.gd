extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Label.z_index = 555
	$Label.modulate.a = 0
	$"../level_path/WaveManager2".connect("new_wave", Callable(self, "_on_new_wave"))

func _on_new_wave(currWave: int) -> void:
	$Label.text = "* A new wave is comming: Wave: " + str(currWave + 1) + " *"
	var tween = get_tree().create_tween()
	tween.tween_property($Label, "modulate:a", 1, 1.0)
	tween.play()
	await tween.finished
	tween.kill()
	
	await get_tree().create_timer(1.5).timeout
	tween = get_tree().create_tween()
	tween.tween_property($Label, "modulate:a", 0, 1.0)
	tween.play()
	await tween.finished
	tween.kill()
	
