extends Node

var muted := false
var audio_players = []

@export var mute_btn : Button

func _ready() -> void:
	SaveHandler.load_settings()
	
func update_setting() -> void:
	if (SaveHandler.settings_data.mute):
		mute_btn.text = "UNMUTE"
		mute_players()
		muted = true
	
func mute_players() -> void:
	AudioServer.set_bus_mute(0, true) 
	SaveHandler.settings_data.mute = true
	
func unmute_players() -> void:
	AudioServer.set_bus_mute(0, false) 
	SaveHandler.settings_data.mute = false
		
func _on_mute_button_down() -> void:
	muted = !muted

	if (muted):
		mute_players()
		mute_btn.text = "UNMUTE"
	else:
		unmute_players()
		mute_btn.text = "MUTE"
		
	SaveHandler.create_settings_save()
