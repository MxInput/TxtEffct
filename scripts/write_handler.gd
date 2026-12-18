extends Node

@export var container : VBoxContainer
@export var line : PackedScene
@export var letter : PackedScene

var test_line : Control

const FOLDER_PATH := "user://text_files"

var file 

@export var save_teller : Label

var loading_in := true

@export var list_handler : Node

signal loaded_file(date, path)
signal finished_loading(save_data)

@export var menu_handler : Node

func _ready() -> void:
	loaded_file.connect(save_teller.update_save_info)
	finished_loading.connect(list_handler.create_templates)
	SaveHandler.load_save()
	
	if (SaveHandler.save_data != null):
		if (!SaveHandler.save_data.files.is_empty()):
			file = SaveHandler.save_data.recent_file
			recreate_file()
			
			var path = FOLDER_PATH + "/" + file.name + ".txt"
			
			loaded_file.emit(file.last_saved, path)
			loading_in = false
		else:
			loading_in = false
			file = File.new()
			
	finished_loading.emit(SaveHandler.save_data)
		
func restart_file() -> void:
	file = File.new()
	
	for found_line in container.get_children():
		container.remove_child(found_line)
		found_line.queue_free()
		
func set_current_line(index) -> void:
	file.current_line = file.get_line(index)
	
func create_line(index) -> void:
	var new_line := line.instantiate()
	new_line.find_child("Count").text = str(index + 1)
	container.add_child(new_line)
	
	file.add_line(new_line, index)
	if (!loading_in):
		file.add_data_line(new_line, index)
	
func recreate_file() -> void:
	var line_count := 0
	
	file.lines.clear()
	
	for found_line in file.data_lines:
		create_line(line_count)
		var created_line = file.lines.back()
		created_line.line = found_line
		
		found_line.letters.clear()
		file.current_index = -1
		
		file.current_line = created_line
		
		for data_letter in found_line.data_letters:
			remake_letter(data_letter)
			
		line_count += 1
		
	if (file.lines.size() == 0):
		file.current_line = null
	else:
		file.get_current_count_obj().start_flashing()
		
	if (file.current_line != null):
		if (file.current_line.line.empty()):
			file.current_index = -1
			file.position_selector()
			file.start_selector_flash()
		else:
			if (file.current_line.line.count() >= file.current_line.line.max_char_width):
				file.current_index = file.current_line.line.count() - 1
				file.current_line.line.get_letter(file.current_line.line.count() - 1).start_flashing()
			elif (file.current_line.line.count() == 0):
				file.current_index = 1
				file.position_selector()
				file.start_selector_flash()
			else:
				file.current_index = file.current_line.line.count()
				file.position_selector()
				file.start_selector_flash()
	
func remake_letter(representation) -> void:
	var new_letter : Label = letter.instantiate() 
	new_letter.remade = true
	file.get_current_line_container().add_child(new_letter)
	new_letter.position.x = file.current_line.line.width()
	new_letter.text = representation
	new_letter.size.x = clampi(floor(new_letter.get_minimum_size()).x, 11, 60)
	
	if (file.current_index == -1):
		file.current_index = 1
	else:
		file.current_index += 1
	
	file.current_line.line.add_letter(new_letter, file.current_line.line.count())
		
func add_letter(representation) -> void:
	if (file.empty()):
		create_line(0)
		set_current_line(0)
		file.get_current_count_obj().start_flashing()
		file.get_current_line_container().start_flashing()
		
		file.current_index = -1
	elif (file.current_line.line.is_full()):
		var line_count = file.line_count()
		
		if (file.current_line != null):
			file.end_selector_flash()
			file.get_current_count_obj().end_flashing()	
			
		create_line(line_count)				
		
		set_current_line(line_count)
		
		file.get_current_count_obj().start_flashing()
		file.get_current_line_container().start_flashing()
				
		file.current_index = -1

	var new_letter = letter.instantiate()
	new_letter.creation = true
	file.get_current_line_container().add_child(new_letter)
	new_letter.position.x = file.current_line.line.width()
	new_letter.text = representation
	
	if (file.current_index == -1):
		file.current_index = 1
	else:
		file.current_index += 1
	
	file.current_line.line.add_letter(new_letter, file.current_line.line.count())
	file.current_line.line.add_data_letter(representation, file.current_line.line.count() - 1)
	
	file.position_selector()
	file.start_selector_flash()

func change_letter(representation) -> void:
	var found_letter = file.current_line.line.get_letter(file.current_index)
	if (found_letter != null):
		found_letter.text = representation
		file.current_line.line.resize_after(file.current_index)
		
		found_letter.end_flashing()
		
		if (!file.current_line.line.is_full()):
			file.current_index += 1
		else:
			var line_count = file.line_count()
			
			file.get_current_count_obj().end_flashing()	
			file.end_selector_flash()
			
			create_line(line_count)
			set_current_line(line_count)
			file.get_current_count_obj().start_flashing()
			file.get_current_line_container().start_flashing()
			
			file.current_index = -1

func _input(event: InputEvent) -> void:
	if (!menu_handler.on_menu):
		if ((event.is_action("ui_up") || event.is_action("ui_page_up")) && event.is_pressed()):
			if (file.current_line != null):
				file.end_selector_flash()
				var current_letter = file.current_line.line.get_letter(file.current_index)
				
				if (current_letter != null && current_letter.is_flashing):
					current_letter.end_flashing()
					
			file.move_up();
			
			if (file.current_line != null):
				var new_letter = file.current_line.line.get_letter(file.current_index)
			
				if (new_letter != null):
					file.end_selector_flash()
					new_letter.start_flashing()
				else:
					file.position_selector()
					file.start_selector_flash()
			
		if ((event.is_action("ui_down")|| event.is_action("ui_page_down")) && event.is_pressed()):
			if (file.current_line != null):
				file.end_selector_flash()
				var current_letter = file.current_line.line.get_letter(file.current_index)
				
				if (current_letter != null && current_letter.is_flashing):
					current_letter.end_flashing()
					
			file.move_down();
			
			if (file.current_line != null):
				var new_letter = file.current_line.line.get_letter(file.current_index)
			
				if (new_letter != null):
					file.end_selector_flash()
					new_letter.start_flashing()
				else:
					file.position_selector()
					file.start_selector_flash()
					
		if (event.is_action("ui_right") && event.is_pressed()):
			if (file.current_line != null):
				var current_letter = file.current_line.line.get_letter(file.current_index)
				
				if (current_letter != null && current_letter.is_flashing):
					current_letter.end_flashing()
					
			file.move_right();
			
			if (file.current_line != null):
				var new_letter = file.current_line.line.get_letter(file.current_index)
			
				if (new_letter != null):
					file.end_selector_flash()
					new_letter.start_flashing()
				else:
					file.position_selector()
					file.start_selector_flash()
					
		if (event.is_action("ui_left") && event.is_pressed()):
			if (file.current_line != null):
				var current_letter = file.current_line.line.get_letter(file.current_index)
				
				if (current_letter != null && current_letter.is_flashing):
					current_letter.end_flashing()
					
			file.move_left();
			
			if (file.current_line != null):
				var new_letter = file.current_line.line.get_letter(file.current_index)
			
				if (new_letter != null):
					file.end_selector_flash()
					new_letter.start_flashing()
				else:
					file.position_selector()
					file.start_selector_flash()
					
		if (event.is_action("Save") && event.is_pressed()):
			var dir = DirAccess.open(FOLDER_PATH)
			var err
			
			if (dir == null):
				err = DirAccess.make_dir_recursive_absolute(FOLDER_PATH)
			
			if (dir == null && err != OK):
				save_teller.text = "ERROR CREATING DIRECTORY"
			else:
				if (dir == null):
					dir = DirAccess.open(FOLDER_PATH)
					
				var all_txt_files := dir.get_files()
				var count = all_txt_files.size()
				
				var date_time := Time.get_datetime_dict_from_system()
				
				file.update_txt()
				
				if (file.name == ""):
					file.name = "file-" + str(count)
					
				if (file.display_name == ""):
					file.display_name = file.name
					
				var path = FOLDER_PATH + "/" + file.name + ".txt"
				
				var new_file = FileAccess.open(path, FileAccess.WRITE)
				new_file.store_string(file.text)
				
				file.last_saved = date_time
				
				save_teller.text = "SAVED"
				save_teller.path = path
				save_teller.revert_timer.start()
				save_teller.time = date_time
				
				if (!SaveHandler.save_data.files.has(file)):
					SaveHandler.save_data.files.push_back(file)
					list_handler.create_new_template(file)
				else:
					var file_index = SaveHandler.save_data.files.find(file)
					SaveHandler.save_data.files[file_index] = file 
					
				SaveHandler.save_data.recent_file = SaveHandler.save_data.files.back()
					
				SaveHandler.create_save()
				
		if (event.is_action("New") && event.is_pressed()):
			restart_file()
						
		if (event is InputEventKey && event.is_pressed()):
			var keycode = DisplayServer.keyboard_get_keycode_from_physical(event.physical_keycode)
			
			match (keycode):
				Key.KEY_ENTER:
					if (file.current_line != null):
						file.end_selector_flash()
						file.get_current_count_obj().end_flashing()	
						
						var found_letter = file.current_line.line.get_letter(file.current_index)
						
						if (found_letter != null):
							found_letter.end_flashing()
						
					create_line(file.line_count())
					set_current_line(file.line_count() - 1)
					
					file.get_current_count_obj().start_flashing()
					file.get_current_line_container().start_flashing()
				
					file.position_selector()
					file.start_selector_flash()
					
					file.current_index = -1
				Key.KEY_BACKSPACE:
					if (file.current_line != null):
						if (!file.current_line.line.empty()):
							var current_letter = file.current_line.line.get_letter(file.current_index)
							if (current_letter == null):
								file.end_selector_flash()
							else:
								current_letter.end_flashing()
					
							file.current_line.line.delete_letter(file.current_index)
							if (file.current_index >= 1):
								file.current_index -= 1
								file.current_line.line.resize_after(file.current_index)
							
							if (file.current_index == 0 && file.current_line.line.count() > 1):
								file.current_index = file.current_line.line.count() - 1
					
							var new_letter = file.current_line.line.get_letter(file.current_index)
							
							if (new_letter != null):
								file.end_selector_flash()
								new_letter.start_flashing()
							else:
								file.position_selector()
								file.start_selector_flash()
						else:
							file.delete_current_line()
				_:
					var typed_event = event as InputEventKey
					var representation : String = PackedByteArray([typed_event.unicode]).get_string_from_utf8()
					
					if (representation.length() >= 1):
						if (file.current_line != null && file.current_line.line.is_filled_at(file.current_index)):
							change_letter(representation)
						else:
							add_letter(representation)
