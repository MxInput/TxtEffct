extends Label

@export var bg : ColorRect
var is_flashing := false
var turning_white := false

var theme_handler : Node

signal was_created(obj)

@onready var root = get_tree().root

func _ready() -> void:
	theme_handler = root.find_child("CanvasLayer", true, false).find_child("ThemeHandler", true, false)
	
	was_created.connect(theme_handler.change_count)
	
	if (theme_handler.already_run):
		was_created.emit(self)
	
func _process(_delta: float) -> void:
	if (is_flashing):
		if (bg.color.a >= 0.1):
			turning_white = false;
		elif (bg.color.a <= 0.0):
			turning_white = true;

		if (turning_white):
			bg.color.a += 0.005;
		else:
			bg.color.a -= 0.005;
		
func start_flashing() -> void:
	turning_white = false
	bg.color.a = 0.1;
	is_flashing = true
	bg.visible = true

func end_flashing() -> void:
	is_flashing = false
	bg.visible = false
