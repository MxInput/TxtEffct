extends Label

@export var revert_timer : Timer
var path := ""

func _on_timer_timeout() -> void:
	text = "LAST SAVED AT " + path
