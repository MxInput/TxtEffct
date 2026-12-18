extends AudioStreamPlayer

@export var letter : Label

func _on_finished() -> void:
	if (get_parent() != letter):
		get_parent().remove_child(self)
		queue_free()
