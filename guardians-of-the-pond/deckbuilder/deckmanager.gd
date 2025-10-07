extends Object
class_name DeckManager

const SAVE_PATH := "user://decks.json"

static func load_decks() -> Dictionary:
	if not FileAccess.file_exists(SAVE_PATH):
		return {}
	
	var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
	if not file:
		return {}
	
	var data = file.get_as_text()
	var parsed = JSON.parse_string(data)
	if typeof(parsed) == TYPE_DICTIONARY:
		return parsed
	return {}
	
static func save_decks(decks: Dictionary) -> void:
	var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if not file:
		push_error("Could not open deck save file.")
		return
	file.store_string(JSON.stringify(decks, "\t"))
	file.close()

static func save_deck(deck_name: String, card_list: Array) -> void:
	var decks = load_decks()
	decks[deck_name] = card_list
	save_decks(decks)
	
static func get_deck(deck_name: String) -> Array:
	var decks = load_decks()
	if deck_name in decks:
		return decks[deck_name]
	return []
	
static func delete_deck(deck_name: String) -> void:
	var decks = load_decks()
	if deck_name in decks:
		decks.erase(deck_name)
		save_decks(decks)
