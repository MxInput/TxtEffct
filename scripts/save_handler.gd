extends Node

var save_data
var settings_data
const SAVE_PATH := "user://save.res"
const SETTINGS_PATH := "user://settings.res"

signal loaded_settings

var mute_handler : Node

@onready var root = get_tree().root

func _ready() -> void:
	mute_handler = root.find_child("CanvasLayer", true, false).find_child("MuteHandler", true, false)
	loaded_settings.connect(mute_handler.update_setting)
	
func create_settings_save():
	ResourceSaver.save(settings_data, SETTINGS_PATH)
	
func create_save():
	ResourceSaver.save(save_data, SAVE_PATH)
	
func load_settings():
	if ResourceLoader.exists(SETTINGS_PATH):
		settings_data = ResourceLoader.load(SETTINGS_PATH)
		loaded_settings.emit()
	else:
		settings_data = SettingsData.new()
		
func load_save():
	if ResourceLoader.exists(SAVE_PATH):
		save_data = ResourceLoader.load(SAVE_PATH)
	else:
		save_data = FileSaveData.new()
