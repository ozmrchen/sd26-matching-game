## The solution uses integers, strings, booleans, arrays, dictionaries and Card objects.
## Card information is loaded from an external CSV data source. # C657a
class_name Deck
extends RefCounted

## Integers are used for quantities such as pair counts, strings store card text and IDs,
## booleans store card states, arrays store collections of cards, dictionaries store related
## card information, and the CSV provides editable external card data. # C658a

## The CSV is used as an external data source so card content can be changed without modifying the game logic. # C645a
static func load_csv(path: String) -> Array: # C741a
    # C645a ## CSV is used because the teacher can add, remove or change vocabulary without changing the game's code. 
    # CSV has rows and in each row has fields.
    var cards: Array = [] # C638a Array
    ## An array of dictionaries is used so each card's pair, text and image data stays together,
    ## avoiding the need to maintain separate parallel arrays.
# C723a
# Checks whether the specified CSV file exists before attempting
# to open and read the file.
    if not FileAccess.file_exists(path):
        push_error("Deck file not found: %s" % path)
        return cards

    var file := FileAccess.open(path, FileAccess.READ) # C644a FileAccess
    if file == null:
        push_error("Could not open %s (error %d)" % [path, FileAccess.get_open_error()])
        return cards


    var header := file.get_csv_line()
    if header.size() < 2:
        push_error("%s does not look like a deck file (expected a pair,text,image header)" % path)
        return cards
# C741a
    # Repeatedly reads CSV rows until all available card data has been processed.
    while not file.eof_reached():
        var row := file.get_csv_line()
        # C743a
        # The row data is checked before its values are accessed so that
        # incomplete rows do not create invalid card records.
        if row.size() < 2:
            continue
        var pair := row[0].strip_edges()
        # C723a
        # Checks that the pair value exists and is not a comment before
        # adding the card data to the cards collection.
        if pair == "" or pair.begins_with("#"):
            continue
        cards.append({ # C636a Dictionary
            "pair": pair,
            "text": row[1].strip_edges(),
            "image": row[2].strip_edges() if row.size() > 2 else "",
        })

    return cards


static func build(cards: Array, pairs_needed: int) -> Array:
    var groups := {}
    for card in cards:
        var key: String = card["pair"]
        if not groups.has(key):
            groups[key] = []
        groups[key].append(card)

    var keys := groups.keys()
    # C744a
    # The shuffle operation randomises the order of available pair keys
    # so that different pairs can be selected for each game.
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
