extends Label

func _on_resized() -> void:
	var line = get_parent().get_parent()
	
	position.x = line.line.width() - size.x
