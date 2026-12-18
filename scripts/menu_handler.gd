extends Node

var on_menu := false

@export var home : ColorRect
@export var file_list : ColorRect

@export var mute_btn : Button
@export var theme_btn : Button
@export var list_opener : Button
@export var list_closer : Button

func _on_list_opener_button_down() -> void:
	on_menu = true
	
	home.visible = false
	file_list.visible = true

func _on_list_closer_button_down() -> void:
	on_menu = false
	
	home.visible = true
	file_list.visible = false

func _on_mute_mouse_entered() -> void:
	mute_btn.add_theme_font_size_override("font_size", 40)	

func _on_mute_mouse_exited() -> void:
	mute_btn.add_theme_font_size_override("font_size", 32)	

func _on_list_opener_mouse_entered() -> void:
	list_opener.add_theme_font_size_override("font_size", 40)	

func _on_list_opener_mouse_exited() -> void:
	list_opener.add_theme_font_size_override("font_size", 32)	

func _on_list_closer_mouse_entered() -> void:
	list_closer.add_theme_font_size_override("font_size", 40)
	
func _on_list_closer_mouse_exited() -> void:
	list_closer.add_theme_font_size_override("font_size", 32)	

func _on_theme_mouse_entered() -> void:
	theme_btn.add_theme_font_size_override("font_size", 40)

func _on_theme_mouse_exited() -> void:
	theme_btn.add_theme_font_size_override("font_size", 32)	
