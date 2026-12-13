extends Node

@export var container : VBoxContainer
@export var line : PackedScene
@export var letter : PackedScene

var test_line : Control

var max_char_width = 40

func create_line() -> void:
	var new_line := line.instantiate()
	container.add_child(new_line)
	
func add_letter() -> void:
	var new_letter = letter.instantiate()
	line.add_child(new_letter)
	new_letter.position.x = (line.get_child_count() - 1) * new_letter.size.x
	
func _process(delta: float) -> void:
	for i in 40: 
		add_letter()
