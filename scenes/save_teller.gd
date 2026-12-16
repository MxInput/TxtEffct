extends Label

@export var revert_timer : Timer
var path := ""
var time 

func _on_timer_timeout() -> void:
	text = "LAST SAVED AT " + path
	
	if (time != null):
		var ending = ""
		
		if (time.hour < 12):
			ending = "AM"
		else:
			ending = "PM"
			
		text += " ON " + str(time.month) + "/" + str(time.day) + "/" + str(time.year) + " AT " + str(time.hour) + ":" + str(time.minute) + ":" + str(time.second) + " " + ending
