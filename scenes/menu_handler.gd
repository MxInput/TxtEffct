extends Node

@export var home : ColorRect
@export var file_list : ColorRect

func _on_list_opener_button_down() -> void:
	home.visible = false
	file_list.visible = true

func _on_list_closer_button_down() -> void:
	home.visible = true
	file_list.visible = false
