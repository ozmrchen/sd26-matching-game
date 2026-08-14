# C657 The solution is used integers,strings , boolean, arrays, dictionaries and card object.Card information is loaded from an external CSV data source.
class_name Deck
extends RefCounted

# C658 interger is use for quantitis, sach as pair count, string store card text, boolean store card states,

static func load_csv(path: String) -> Array: # C645 CSV is used because teacher can add , remove and change word without changing the game's code,and the CSV has rows and in each rows has fields.
	var cards: Array = [] # C638 an array of dictionaries use for card pair, text and image data stay together.
	if not FileAccess.file_exists(path):
		push_error("Deck file not found: %s" % path)
		return cards

	var file := FileAccess.open(path, FileAccess.READ) # C644 FileAccess
	if file == null:
		push_error("Could not open %s (error %d)" % [path, FileAccess.get_open_error()])
		return cards


	var header := file.get_csv_line()
	if header.size() < 2:
		push_error("%s does not look like a deck file (expected a pair,text,image header)" % path)
		return cards
	while not file.eof_reached():
		var row := file.get_csv_line()
		if row.size() < 2:
			continue
		var pair := row[0].strip_edges()
		if pair == "" or pair.begins_with("#"):
			continue
		cards.append({ # C636 Dictionary
			"pair": pair,
			"text": row[1].strip_edges(),
			"image": row[2].strip_edges() if row.size() > 2 else "",
		})

	return cards


static func build(cards: Array, pairs_needed: int) -> Array:
	var groups := {}
	for card in cards: # C632 for loops
		var key: String = card["pair"]
		if not groups.has(key):
			groups[key] = []
		groups[key].append(card)

	var keys := groups.keys()
	keys.shuffle()

	if keys.size() < pairs_needed:
		push_error("Deck has %d pair(s) but the board needs %d" % [keys.size(), pairs_needed])
		pairs_needed = keys.size()

	var deck: Array = []
	for i in range(pairs_needed):
		var group: Array = groups[keys[i]]
		deck.append(group[0])
		deck.append(group[1] if group.size() > 1 else group[0])

	deck.shuffle()
	return deck
