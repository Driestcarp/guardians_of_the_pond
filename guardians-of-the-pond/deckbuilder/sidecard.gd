extends Control

var card_data: CardData
signal card_clicked(card_id: String)

func _ready() -> void:
	var builder = get_parent().get_parent().get_parent().get_parent()
	builder.connect("updateCount", Callable(self, "_updateCount"))

func set_card(data: CardData):
	card_data = data
	$Sprite2D/NameLabel.text = data.card_name

func _updateCount(count: int, card_id: String):
	if card_id == card_data.card_id:
		$Sprite2D/CountLabel.text = str(count)


func _on_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:	
		card_clicked.emit(card_data.card_id)
