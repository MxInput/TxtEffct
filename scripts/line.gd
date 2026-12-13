class_name Line
extends Resource

var max_char_width = 80

var text = ""
var letters = []

func is_full() -> bool:
	return (letters.size() == max_char_width)
	
func count() -> int:
	return (letters.size())
	
func add_letter(letter, i):
	letters.insert(i, letter)
	text = text.insert(i, letter)
	
