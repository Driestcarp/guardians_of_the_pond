extends Node2D

# Total cards in hand
const HAND_COUNT := 5
const HAND_Y_POS := 890
var selected_card = null

var center_screen_x := 1920/2
var current_deck = []
var player_hand = []
var card_width

var basecard = preload("res://Cards/basecard.tscn")

func _ready() -> void:
	var tempdeck = DeckManager.get_deck("one")
	for card in tempdeck:
		for i in card["count"]:
			current_deck.append(card["id"])
	
	refresh_hand()
	var wavemanager = get_parent().get_node("level_path").get_node("WaveManager2")
	
	wavemanager.connect("wave_done", Callable(self, "_on_wave_done"))

func _process(delta: float) -> void:
	pass
			
func add_card_to_hand(card):
	player_hand.insert(0, card)
	update_hand_position()

	
func update_hand_position():
	for i in range (player_hand.size()):
		var new_position = Vector2(calculate_card_position(i), HAND_Y_POS - position.y)
		var card = player_hand[i]
		animate_card_to_pos(card, new_position)

		
func calculate_card_position(index):
	var total_width = (player_hand.size() - 1 ) * card_width
	var x_offset = center_screen_x - position.x + index * card_width - total_width / 2
	return x_offset

func animate_card_to_pos(card, new_pos):
	var tween = get_tree().create_tween()
	tween.tween_property(card, "position", new_pos, 0.2)

func _on_card_removal(card):	
	player_hand.erase(card)
	card.queue_free()
	update_hand_position()
	
func refresh_hand():
<<<<<<< HEAD
	var basecard = preload("res://Cards/basecard.tscn")
	var spellcard = preload("res://Cards/base_spell_card.tscn")
	for i in range(HAND_COUNT):
		if player_hand.size() != 5: 
			var new_card
			if randi_range(0,5) == 5:
				new_card = spellcard.instantiate()
			else:
				new_card = basecard.instantiate()
			new_card.connect("remove", Callable(self, "_on_card_removal"))
			card_width = new_card.get_child(0).get_child(0).shape.get_rect().size.x
			add_child(new_card)
			add_card_to_hand(new_card)
=======
	for i in range(HAND_COUNT): 
		if player_hand.size() != 5:
			if not current_deck.is_empty(): 
				var random_index = (randi() & current_deck.size()) -1
				var random_card = current_deck[random_index]
				current_deck.remove_at(random_index)
				var path = "res://Cards/%sCard.trcn" % random_card
				print(path)
				var card_scene = load("res://Cards/%sCard.tscn" % random_card)
				var new_card = card_scene.instantiate()
				new_card.connect("remove", Callable(self, "_on_card_removal"))
				card_width = new_card.get_child(0).get_child(0).shape.get_rect().size.x
				add_child(new_card)
				add_card_to_hand(new_card)
>>>>>>> main
	
func _on_wave_done():
	refresh_hand()
	pass
