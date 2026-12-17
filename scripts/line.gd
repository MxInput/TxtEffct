class_name Line
extends Resource

@export var max_char_width = 45

@export var text = ""
@export var letters = []
	
func width() -> float:
	var total = 0.0
	
	for letter in letters:
		total += letter.size.x
		
	return total
	
func width_at(i) -> float:
	var total = 0.0
	
	var count = 0
	for letter in letters:
		if (count == i):
			break
			
		total += letter.size.x
		
		count += 1
		
	return total
	
func empty() -> bool:
	return (letters.is_empty())
	
func is_full() -> bool:
	return (letters.size() == max_char_width)
	
func count() -> int:
	return (letters.size())
	
func add_letter(letter_obj, letter_txt, i):
	letters.insert(i, letter_obj)
	text = text.insert(i, letter_txt)
	
func resize_after(i):
	var count = 0
	for letter in letters:
		if (count < i):
			count += 1	
			continue
			
		letter.position.x = width_at(count)
		
		count += 1
		
func is_filled_at(i) -> bool:
	if (i == -1):
		return false
	return (letters.size() - 1 >= i)
	
func get_letter(i):
	if (i < 0 || i > letters.size() - 1):
		return null
	return (letters[i])
	
func remove_at(str, i) -> String:
	if (i == 0):
		return str.right(-1)
	elif (i == letters.size()):
		return str.left(-1)
		
	return (str.left(i - 1) + str.right(-(i)))
	
func delete_letter(i):
	if (i >= 0 && i < letters.size()):
		var letter_obj = letters[i]
		
		letters.remove_at(i)
		text = remove_at(text, i)
		letter_obj.queue_free()
