class_name File
extends Resource

@export var name = ""
@export var display_name = ""
@export var last_saved = {}
@export var lines = []
@export var data_lines = []
@export var text = ""
@export var current_line = null
@export var current_index = null

func update_txt() -> void:
	for line in lines:
		text += line.line.text + "\n"
	
func add_line(line, index) -> void:
	lines.insert(index, line)
	
func add_data_line(line, index) -> void:
	data_lines.insert(index, line.line)

func get_current_count_obj():
	return current_line.find_child("Count")
	
func get_line(index):
	return lines[index]
	
func get_line_container(index):
	return get_line(index).find_child("Container")
	
func get_current_line_container():
	return current_line.find_child("Container")
	
func get_selector():
	return get_current_line_container().find_child("Selector")
	
func delete_current_line():
	if (lines.size() == 1):
		lines.clear()
		data_lines.clear()
		current_line.queue_free()
		current_line = null
	elif (lines.size() > 1):
		var index = lines.find(current_line)
		lines.erase(current_line)
		data_lines.remove_at(index)
		current_line.queue_free()
		if (index == 0):
			current_line = lines[index]
		elif (index > 0):
			current_line = lines[index - 1]
		
		current_index = current_line.line.count() - 1
		
		var found_letter = current_line.line.get_letter(current_index)
		
		if (current_index == -1):
			if (found_letter == null):
				position_selector()
				start_selector_flash()	
		else:
			if (found_letter != null):
				found_letter.start_flashing()
			
		relabel()

func relabel():
	var count = 1
	
	for line in lines:
		var counter = line.find_child("Count")
		counter.text = str(count)
		
		count += 1
		
func move_up():
	var index = lines.find(current_line)
	var last_line = current_line
	
	if (index > 0):
		get_current_count_obj().end_flashing()	
		
		current_line = lines[index - 1]
		
		get_current_count_obj().start_flashing()
		get_current_line_container().start_flashing()
		
		if (current_line.line.count() < last_line.line.count()):
			current_index = last_line.line.count() - 1
		
		if (current_index == -1 && !current_line.line.empty()):
			current_index = 0
		
func move_down():
	var index = lines.find(current_line)
	var last_line = current_line
	if (index != (lines.size() - 1) && lines.size() != 1):
		get_current_count_obj().end_flashing()	
		
		current_line = lines[index + 1]
		
		get_current_count_obj().start_flashing()
		get_current_line_container().start_flashing()
		
		if (current_line.line.count() < last_line.line.count()):
			current_index = current_line.line.count() - 1
			
		if (current_index == -1 && !current_line.line.empty()):
			current_index = 0
			
func move_left():
	if (current_line != null && current_index > 0):
		current_index -= 1
	
func move_right():
	if (current_line != null && current_index < (current_line.line.max_char_width + 1) && current_index < current_line.line.count()):
		current_index += 1

func position_selector():	
	var selector = get_selector()
	
	if (selector != null):
		selector.position.x = current_line.line.width()
		
func start_selector_flash():	
	var selector = get_selector()
	
	if (selector != null):
		selector.start_flashing()
	
func end_selector_flash():	
	var selector = get_selector()
	
	if (selector != null):
		selector.end_flashing()
			
func line_count():
	return lines.size()
	
func empty() -> bool:
	return lines.is_empty()
