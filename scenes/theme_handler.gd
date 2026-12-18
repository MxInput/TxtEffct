extends Node

@export var dark_background_color : Color
@export var dark_text_color : Color
@export var dark_button_color : Color
@export var dark_template_color : Color
@export var dark_highlight_color : Color

@export var light_background_color : Color
@export var light_text_color : Color
@export var light_button_color : Color
@export var light_template_color : Color
@export var light_highlight_color : Color

@export var list_open_btn : Button
@export var list_close_btn : Button
@export var theme_btn : Button
@export var mute_btn : Button

@onready var buttons = [list_open_btn, list_close_btn, theme_btn, mute_btn]

@export var home_bg : ColorRect
@export var files_bg : ColorRect

@onready var bgs = [home_bg, files_bg]

@export var save_teller : Label

@export var file_list : VBoxContainer

@export var line_list : VBoxContainer

var already_run := false

func _ready() -> void:
	SaveHandler.load_settings()
	swap()

	already_run = true
	
func change_file_temp(temp) -> void:
	if (!SaveHandler.settings_data.dark):			
		temp.color = light_template_color
			
		temp.find_child("Load").add_theme_color_override("font_color", light_button_color)
		temp.find_child("Load").add_theme_color_override("font_hover_color", light_text_color)
		temp.find_child("Load").add_theme_color_override("font_pressed_color", light_text_color)
			
		temp.find_child("DateModified").add_theme_color_override("font_color", light_text_color)
		
func change_letter(letter) -> void:
	if (!SaveHandler.settings_data.dark):			
		letter.add_theme_color_override("font_color", light_text_color)
					
		letter.find_child("Background").color.r = light_highlight_color.r
		letter.find_child("Background").color.g = light_highlight_color.g
		letter.find_child("Background").color.b = light_highlight_color.b
	
func change_count(count) -> void:	
	if (!SaveHandler.settings_data.dark):	
		count.add_theme_color_override("font_color", light_text_color)
					
		count.find_child("Flash").color.r = light_highlight_color.r
		count.find_child("Flash").color.g = light_highlight_color.g
		count.find_child("Flash").color.b = light_highlight_color.b
			
func swap() -> void:
	if (SaveHandler.settings_data.dark):
		theme_btn.text = "LIGHT"
		
		for bg in bgs:
			bg.color = dark_background_color
		
		for button in buttons:
			button.add_theme_color_override("font_color", dark_button_color)
			button.add_theme_color_override("font_hover_color", dark_text_color)
			button.add_theme_color_override("font_pressed_color", dark_text_color)
			
		save_teller.add_theme_color_override("font_color", dark_text_color)
		
		for file in file_list.get_children():
			file.color = dark_template_color
			
			file.find_child("Load").add_theme_color_override("font_color", dark_button_color)
			file.find_child("Load").add_theme_color_override("font_hover_color", dark_text_color)
			file.find_child("Load").add_theme_color_override("font_pressed_color", dark_text_color)
			
			file.find_child("DateModified").add_theme_color_override("font_color", dark_text_color)
			
		for line in line_list.get_children():
			var count = line.find_child("Count")
			count.add_theme_color_override("font_color", dark_text_color)
			count.find_child("Flash").color.r = dark_highlight_color.r
			count.find_child("Flash").color.g = dark_highlight_color.g
			count.find_child("Flash").color.b = dark_highlight_color.b
			
			for letter in line.find_child("Container").get_children():
				if (letter is Label):
					letter.add_theme_color_override("font_color", dark_text_color)
					
					letter.find_child("Background").color.r = dark_highlight_color.r
					letter.find_child("Background").color.g = dark_highlight_color.g
					letter.find_child("Background").color.b = dark_highlight_color.b
	else:
		theme_btn.text = "DARK"
		
		for bg in bgs:
			bg.color = light_background_color
		
		for button in buttons:
			button.add_theme_color_override("font_color", light_button_color)
			button.add_theme_color_override("font_hover_color", light_text_color)
			button.add_theme_color_override("font_pressed_color", light_text_color)

		save_teller.add_theme_color_override("font_color", light_text_color)
		
		for file in file_list.get_children():
			file.color = light_template_color
			
			file.find_child("Load").add_theme_color_override("font_color", light_button_color)
			file.find_child("Load").add_theme_color_override("font_hover_color", light_text_color)
			file.find_child("Load").add_theme_color_override("font_pressed_color", light_text_color)
			
			file.find_child("DateModified").add_theme_color_override("font_color", light_text_color)
			
		for line in line_list.get_children():
			var count = line.find_child("Count")
			count.add_theme_color_override("font_color", light_text_color)
			count.find_child("Flash").color.r = light_highlight_color.r
			count.find_child("Flash").color.g = light_highlight_color.g
			count.find_child("Flash").color.b = light_highlight_color.b
			
			for letter in line.find_child("Container").get_children():
				if (letter is Label):
					letter.add_theme_color_override("font_color", light_text_color)
					
					letter.find_child("Background").color.r = light_highlight_color.r
					letter.find_child("Background").color.g = light_highlight_color.g
					letter.find_child("Background").color.b = light_highlight_color.b
				
func _on_theme_button_down() -> void:
	SaveHandler.settings_data.dark = !SaveHandler.settings_data.dark
	
	swap()
	
	SaveHandler.create_settings_save()
