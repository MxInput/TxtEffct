extends Label

@export var bg : ColorRect

var is_flashing := false
var turning_white := false

@export var origin_y := 0.0

var creation := false
var remade := false

@export var click_player : AudioStreamPlayer
var destoryed_storage : Node
var mute_handler : Node
var theme_handler : Node
var write_handler : Node

signal was_created(letter)

@onready var root = get_tree().root

func _ready() -> void:
	destoryed_storage = root.find_child("CanvasLayer", true, false).find_child("DestroyedLetterSfx", true, false)
	mute_handler = root.find_child("CanvasLayer", true, false).find_child("MuteHandler", true, false)
	theme_handler = root.find_child("CanvasLayer", true, false).find_child("ThemeHandler", true, false)
	write_handler = root.find_child("CanvasLayer", true, false).find_child("WriteHandler", true, false)
	
	was_created.connect(theme_handler.change_letter)
	
	if (theme_handler.already_run):
		was_created.emit(self)
	
	mute_handler.audio_players.push_back(click_player)
	
func _process(_delta: float) -> void:
	if (is_flashing):
		if (bg.color.a >= 0.2):
			turning_white = false;
		elif (bg.color.a <= 0.0):
			turning_white = true;

		if (turning_white):
			bg.color.a += 0.005;
		else:
			bg.color.a -= 0.005;
			
	if (position.y < origin_y && creation):
		position.y += 0.5;
					
func _on_resized() -> void:
	if (!remade):
		var line = get_parent().get_parent()
	
		position.x = line.line.width() - size.x
		bg.size.x = size.x

func start_flashing() -> void:
	turning_white = false
	bg.color.a = 0.2;
	is_flashing = true
	bg.visible = true
	
func end_flashing() -> void:
	is_flashing = false
	bg.visible = false

func _on_ready() -> void:
	if (creation):
		click_player.play()
		position.y = -5.0
		
func _on_tree_exiting() -> void:
	remove_child(click_player)
	click_player.owner = null
	
	destoryed_storage.add_child(click_player)
	click_player.owner = destoryed_storage
	
	if (click_player.is_inside_tree() && !write_handler.loading_in):
		click_player.play()
