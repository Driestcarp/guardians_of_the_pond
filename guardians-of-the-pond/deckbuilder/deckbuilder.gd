extends Control

@onready var collection_grid = $HSplitContainer/CollectionPanel/CollectionGrid
@onready var deck_list = $HSplitContainer/DeckPanel/DeckList
@onready var deck_count_label = $HSplitContainer/DeckPanel/DeckCountLabel

signal updateCount(count: int)

var collection: Dictionary = {
	"Frog" : 30
}
var current_deck: Array[String] = []
var DECK_LIMIT = 30


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	load_collection()

func load_collection():
	var card_ui_scene = preload("res://Cards/card_ui.tscn")
	for card_id in collection.keys():
		var card_res = load("res://Cards/resources/%s.tres" % card_id)		
		print("Loaded:", card_id, "->", card_res)
		for i in range(collection[card_id]):
			var card_ui = card_ui_scene.instantiate()
			card_ui.set_card(card_res)
			card_ui.card_clicked.connect(add_to_deck)
			collection_grid.add_child(card_ui)
			
		
	pass

func add_to_deck(card_id: String):
	if current_deck.size() >= DECK_LIMIT:
		return 
	current_deck.append(card_id)
	refresh_deck_ui()
	
func refresh_deck_ui():
	for child in deck_list.get_children():
		child.queue_free()
	
	
	var sidecard = preload("res://deckbuilder/sidecard.tscn")
	for card_id in current_deck:
		var card_res = load("res://Cards/resources/%s.tres" % card_id)		
		var card_ui = sidecard.instantiate()
		card_ui.set_card(card_res)
		card_ui.card_clicked.connect(remove_from_deck)
		for child in deck_list.get_children():
			if child.card_data.card_id == card_id:
				updateCount.emit() #EMITTA BÅDE CARD_ID OCH COUNT DUMMER MÅSTE OXÅÅ HÅLA KOLL PÅ HUR MÅNGA VI HAR REDAN I DECK
	deck_count_label.text = "Deck: %d/%d" % [current_deck.size(), DECK_LIMIT]
	
func remove_from_deck(card_id: String):
	current_deck.erase(card_id)
	refresh_deck_ui()
