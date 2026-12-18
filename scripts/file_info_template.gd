extends ColorRect

var file : File

@onready var root = get_tree().root
var list_handler : Node

signal load_file(sent_file)

@export var load_btn : Button

@export var title : LineEdit
@export var edit_timer : Timer

var theme_handler : Node

signal was_created(obj)

func _ready() -> void:
	list_handler = root.find_child("CanvasLayer", true, false).find_child("ListHandler", true, false)
	load_file.connect(list_handler.load_from_menu)
	
	theme_handler = root.find_child("CanvasLayer", true, false).find_child("ThemeHandler", true, false)
	
	was_created.connect(theme_handler.change_file_temp)
	
	if (theme_handler.already_run):
		was_created.emit(self)
	
func _on_load_button_down() -> void:
	load_file.emit(file)

func _on_load_mouse_entered() -> void:
	load_btn.add_theme_font_size_override("font_size", 40)

func _on_load_mouse_exited() -> void:
	load_btn.add_theme_font_size_override("font_size", 32)

func _on_title_text_submitted(_new_text: String) -> void:
	if (title.text.length() > 0):
		file.display_name = title.text
		SaveHandler.create_save()
	else:
		title.editable = false
		title.text = "Enter at least 1 character!"
		edit_timer.start()

func _on_edit_timer_timeout() -> void:
	title.editable = true
	title.text = ""
