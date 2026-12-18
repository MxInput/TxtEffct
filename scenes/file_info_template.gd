extends ColorRect

var file : File

@onready var root = get_tree().root
var list_handler : Node

signal load_file(sent_file)

func _ready() -> void:
	list_handler = root.find_child("CanvasLayer", true, false).find_child("ListHandler", true, false)
	load_file.connect(list_handler.load_from_menu)
	
func _on_load_button_down() -> void:
	load_file.emit(file)
