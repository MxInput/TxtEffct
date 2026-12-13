class_name Line
extends Resource

var max_char_width = 40

var text = ""
var letters = []
	
func width() -> float:
	var total = 0.0
	
	for letter in letters:
		total += letter.size.x
		
	return total
	
func is_full() -> bool:
	return (letters.size() == max_char_width)
	
func count() -> int:
	return (letters.size())
	
func add_letter(letter_obj, letter_txt, i):
	letters.insert(i, letter_obj)
	text = text.insert(i, letter_txt)
	
