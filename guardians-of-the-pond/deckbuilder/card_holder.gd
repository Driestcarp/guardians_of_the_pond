extends Control

var data

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

func init(card_id: String):
	data = card_id
	var builder = get_parent().get_parent().get_parent().get_parent()
	print(builder)
	builder.connect("updateCardCount", Callable(self, "_onCountUpdate"))

func _onCountUpdate(count: int, card_id):
	if card_id == data:
		$CardCountLabel.text = str(count)
	
