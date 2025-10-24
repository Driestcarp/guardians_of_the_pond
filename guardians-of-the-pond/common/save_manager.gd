extends Object
class_name SaveManager

const SAVE_PATH := "user://save.json"

# Default save structure
static func get_default_save() -> Dictionary:
	return {
		"levels": { "1": true, "2": false, "3": false }, # level 1 unlocked by default
		"collection": {"Frog": 30},
	}

# --- Save file handling ---
static func save_game(data: Dictionary) -> void:
	var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if not file:
		push_error("Failed to open save file for writing.")
		return
	file.store_string(JSON.stringify(data, "\t"))
	file.close()
	print("Game saved to:", SAVE_PATH)

static func load_game() -> Dictionary:
	if not FileAccess.file_exists(SAVE_PATH):
		print("No save found, creating new one.")
		var default_save = get_default_save()
		save_game(default_save)
		return default_save

	var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
	var text = file.get_as_text()
	file.close()

	var parsed = JSON.parse_string(text)
	if typeof(parsed) != TYPE_DICTIONARY:
		push_warning("Corrupt save, resetting.")
		var default_save = get_default_save()
		save_game(default_save)
		return default_save
	return parsed

# --- Level handling ---
static func unlock_level(level_id: int) -> void:
	var data = load_game()
	data["levels"][str(level_id)] = true
	save_game(data)

static func is_level_unlocked(level_id: int) -> bool:
	var data = load_game()
	var temp
	if str(level_id) in data["levels"]:
		temp = data["levels"][str(level_id)]
	if (temp != true):
		return false
	return temp

# --- Collection handling ---
static func add_to_collection(card_id: String, amount: int = 1) -> void:
	var data = load_game()
	var collection = data.collection
	collection[card_id] = collection.get(card_id, 0) + amount
	data.collection = collection
	save_game(data)

static func remove_from_collection(card_id: String, amount: int = 1) -> void:
	var data = load_game()
	var collection = data.collection

	if card_id in collection:
		collection[card_id] -= amount
		if collection[card_id] <= 0:
			collection.erase(card_id)  
		data.collection = collection
		save_game(data)

static func has_card(card_id: String, amount: int = 1) -> bool:
	var data = load_game()
	return data.collection.get(card_id, 0) >= amount

static func get_card_count(card_id: String) -> int:
	var data = load_game()
	return data.collection.get(card_id, 0)

static func get_collection() -> Dictionary:
	var data = load_game()
	return data.collection
