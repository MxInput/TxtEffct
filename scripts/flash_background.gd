extends Control

@export var bg : ColorRect
var is_flashing := false

@export var selector : Label

func _process(_delta: float) -> void:
	if (is_flashing):
		bg.color.a -= 0.005;
		
		if (bg.color.a <= 0.0):
			end_flashing()
		
func start_flashing() -> void:
	is_flashing = true
	bg.color.a = 0.1;
	bg.visible = true

func end_flashing() -> void:
	is_flashing = false
	bg.visible = false
