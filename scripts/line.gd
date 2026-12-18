class_name Line
extends Resource

@export var max_char_width = 45

@export var text = ""
@export var letters = []
@export var data_letters = []
	
func width() -> float:
	var total = 0.0
	
	for letter in letters:
		total += letter.size.x
		
	return total
	
func width_at(i) -> float:
	var total = 0.0
	
	var letter_count = 0
	for letter in letters:
		if (letter_count == i):
			break
			
		total += letter.size.x
		
		letter_count += 1
		
	return total
	
func empty() -> bool:
	return (letters.is_empty())
	
func is_full() -> bool:
	return (letters.size() == max_char_width)
	
func count() -> int:
	return (letters.size())
	
func add_letter(letter_obj, letter_txt, i):
	letters.insert(i, letter_obj)
	
func add_data_letter(letter_txt, i):
	text = text.insert(i, letter_txt)
	data_letters.insert(i, letter_txt)
	
func resize_after(i):
	var letter_count = 0
	for letter in letters:
		if (letter_count < i):
			letter_count += 1	
			continue
			
		letter.position.x = width_at(letter_count)
		
		letter_count += 1
		
func is_filled_at(i) -> bool:
	if (i == -1):
		return false
	return (letters.size() - 1 >= i)
	
func get_letter(i):
	if (i < 0 || i > letters.size() - 1):
		return null
	return (letters[i])
	
func remove_at(string, i) -> String:
	if (i == 0):
		return string.right(-1)
	elif (i == letters.size()):
		return string.left(-1)
		
	return (string.left(i - 1) + string.right(-(i)))
	
func delete_letter(i):
	if (i >= 0 && i < letters.size()):
		var letter_obj = letters[i]
		
		letters.remove_at(i)
		text = remove_at(text, i)
		letter_obj.queue_free()
