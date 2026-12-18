extends Node

var muted := false
var audio_players = []

@export var mute_btn : Button

func mute_players() -> void:
	AudioServer.set_bus_mute(0, true) 
	
func unmute_players() -> void:
	AudioServer.set_bus_mute(0, false) 
		
func _on_mute_button_down() -> void:
	muted = !muted

	if (muted):
		mute_players()
		mute_btn.text = "UNMUTE"
	else:
		unmute_players()
		mute_btn.text = "MUTE"
