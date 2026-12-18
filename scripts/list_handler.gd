extends Node

@export var file_info_temp : PackedScene
@export var file_list : VBoxContainer

@export var write_handler : Node
@export var save_teller : Node

func load_from_menu(file):
	if (file != write_handler.file):
		var path = write_handler.FOLDER_PATH + "/" + file.name + ".txt"
		write_handler.restart_file()
		write_handler.file = file
		SaveHandler.save_data.recent_file = file
		write_handler.loading_in = true
		write_handler.recreate_file()
		save_teller.update_save_info(file.last_saved, path)
	
func create_new_template(found_file):
	var found_time = found_file.last_saved
		
	var file_teller := file_info_temp.instantiate()
		
	file_list.add_child(file_teller)
		
	file_teller.file = found_file
		
	file_teller.find_child("Title").text = found_file.display_name
		
	var path = write_handler.FOLDER_PATH + "/" + found_file.name + ".txt"
		
	file_teller.find_child("DateModified").text = "LAST MODIFIED IN " + path
		
	var ending = ""
		
	if (found_time.hour < 12):
		ending = "AM"
	else:
		ending = "PM"
			
	var actual_hour = found_time.hour
		
	if (actual_hour == 0):
		actual_hour = 12
	elif (actual_hour > 12):
		actual_hour -= 12
			
	var hr_txt = str(actual_hour)
	var min_txt = str(found_time.minute)
	var sec_txt = str(found_time.second)
	var mo_txt = str(found_time.month)
	var day_txt = str(found_time.day)
	var yr_txt = str(found_time.year)
		
	if (actual_hour < 10):
		hr_txt = hr_txt.indent("0")
			
	if (found_time.minute < 10):
		min_txt = min_txt.indent("0")
		
	if (found_time.second < 10):
		sec_txt = sec_txt.indent("0")	
			
	if (found_time.month < 10):
		mo_txt = mo_txt.indent("0")
			
	if (found_time.day < 10):
		day_txt = day_txt.indent("0")
		
	if (found_time.year < 10):
		yr_txt = yr_txt.indent("0")	
			
		file_teller.find_child("DateModified").text += " ON " + mo_txt + "/" + day_txt + "/" + yr_txt + " AT " + hr_txt + ":" + min_txt + ":" + sec_txt + " " + ending
		
func create_templates(save_data):
	for found_file in save_data.files:
		create_new_template(found_file)
