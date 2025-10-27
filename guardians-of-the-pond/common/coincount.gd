extends Node2D

signal Update();
var coins := 1000000000

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$coinLabel.text = "Coins " + str(coins)
	var playerhand = $"../PlayerHand"
	playerhand.connect("boughtCard", Callable(self, "_on_UpdateCoins"))
	
	var wavemanager = $"../level_path/WaveManager2";
	wavemanager.connect("UpdateCoins", Callable(self, "_on_UpdateCoins"))


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_UpdateCoins(amount: int):
	coins += amount
	Update.emit()
	$coinLabel.text = "Coins " + str(coins)
