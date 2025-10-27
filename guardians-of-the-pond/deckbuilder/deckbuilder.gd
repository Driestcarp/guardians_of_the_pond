extends Control

@onready var collection_grid = $HSplitContainer/CollectionPanel/CollectionGrid
@onready var deck_list = $HSplitContainer/DeckPanel/DeckList
@onready var deck_count_label = $HSplitContainer/DeckPanel/DeckCountLabel

signal updateCount(count: int, card_id: String)
signal updateCardCount(count: int, card_id: String)

var collection: Dictionary

var current_deck: Array[deckCard] = []
var DECK_LIMIT = 30


var card_holder_scene = preload("res://deckbuilder/cardHolder.tscn")
var card_ui_scene = preload("res://Cards/card_ui.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	load_collection()
	load_current_deck()
	load_card_count()
	refresh_deck_ui()

# Loads our current collection from our saves
func load_collection():
	collection = SaveManager.get_collection()
	
	for card_id in collection.keys():
		print(card_id)
		var card_holder = card_holder_scene.instantiate()
		var card_res = load("res://Cards/resources/%s.tres" % card_id)		
		print("Loaded:", card_id, "->", card_res)
		var card_ui = card_holder.get_node("CardUi")
		card_ui.set_card(card_res)
		card_ui.connect("card_clicked", Callable(self, "add_to_deck"))
		collection_grid.add_child(card_holder)
		card_holder.init(card_id)


func load_current_deck():
	var data = DeckManager.load_decks()
	var deck = data["one"]
	for card in deck:
		collection[card["id"]] -= card["count"]
		current_deck.append(deckCard.new(card["id"], card["count"]))
	
func load_card_count():
	for card_id in collection.keys():
		var tempcardcount = collection[card_id]

		updateCardCount.emit(tempcardcount, card_id)

func add_to_deck(card_id: String):
	if !collection[card_id] > 0:
		return
		
	var tempcount = 0
	for card in current_deck:
		tempcount += card.count
	if tempcount >= DECK_LIMIT:
		return 
	
	for card in current_deck:
		if card.card_id == card_id:
			card.count += 1
			reduce_card_count(card_id)
			refresh_deck_ui()
			return
	var new_card = deckCard.new(card_id, 1)
	current_deck.append(new_card)
	
	reduce_card_count(card_id)
	refresh_deck_ui()
	
func add_card_cound(card_id: String):
	collection[card_id] += 1
	load_card_count()
	
func reduce_card_count(card_id: String):
	collection[card_id] -= 1
	load_card_count()	
	
func refresh_deck_ui():
	for child in deck_list.get_children():
		child.queue_free()
	var sidecard = preload("res://deckbuilder/sidecard.tscn")
	var tempcount = 0
	for card in current_deck:
		tempcount += card.count
		var card_res = load("res://Cards/resources/%s.tres" % card.card_id)		
		var card_ui = sidecard.instantiate()
		card_ui.set_card(card_res)
		card_ui.connect("card_clicked", Callable(self,"remove_from_deck"))
		deck_list.add_child(card_ui)
		updateCount.emit(card.count, card.card_id)
	deck_count_label.text = "Deck: %d/%d" % [tempcount, DECK_LIMIT]
	
func remove_from_deck(card_id: String):
	for card in current_deck:
		if card.card_id == card_id:
			if card.count > 1:
				card.count -= 1
				updateCount.emit(card.count, card.card_id)
			else:
				current_deck.erase(card)
			break
	add_card_cound(card_id)
	refresh_deck_ui()


func _on_texture_button_pressed() -> void:
	var deck_to_save = []
	for card in current_deck:
		deck_to_save.append({
			"id": card.card_id,
			"count": card.count
		})
	DeckManager.save_deck("one", deck_to_save)



func _on_backbutton_pressed() -> void:
	get_tree().change_scene_to_file("res://menu/main_screen.tscn")
