class_name Line
extends Resource

var max_char_width = 40

var text = ""
var letters = []

func is_full():
	return (letters.size() == max_char_width)
	
#func add_letter(i)
	
