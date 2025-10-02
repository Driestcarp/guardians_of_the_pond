extends Control

var card_data: CardData
signal card_clicked(card_id: String)

var builder: Control
func _ready() -> void:
	builder = get_parent().get_parent().get_parent().get_parent()
	builder.connect("updateCount", updateCount)

func set_card(data: CardData):
	card_data = data
	$Sprite2D/NameLabel.text = data.card_name

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		card_clicked.emit(card_data.card_id)


func updateCount(count: int):
	$Sprite2D/CountLabel.text = str(count)
