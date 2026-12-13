class_name File
extends Resource

var name
var lines = []
var text
var current_line
var current_index

func add_line(line, index) -> void:
	lines.insert(line, index)

func get_current_count_obj():
	print("h")
	return current_line.find_child("Count")
	
func get_line(index):
	return lines[index]
	
func get_line_container(index):
	return get_line(index).find_child("Container")
	
func get_current_line_container():
	return current_line.find_child("Container")
	
func line_count():
	return lines.size()
	
func empty() -> bool:
	return lines.is_empty()
