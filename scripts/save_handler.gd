extends Node

var save_data
const SAVE_PATH := "user://save.tres"

func create_save():
	ResourceSaver.save(save_data, SAVE_PATH)
	
func load_save():
	if ResourceLoader.exists(SAVE_PATH):
		save_data = ResourceLoader.load(SAVE_PATH)
	else:
		save_data = FileSaveData.new()
