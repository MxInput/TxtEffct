extends Label

@export var revert_timer : Timer
var path := ""
var time 

func update_save_info(new_time, new_path) -> void:
	if (new_time != null):
		time = new_time
		path = new_path
		
		text = "LAST SAVED AT " + path
		
		var ending = ""
		
		if (new_time.hour < 12):
			ending = "AM"
		else:
			ending = "PM"
			
		var actual_hour = new_time.hour
		
		if (actual_hour == 0):
			actual_hour = 12
		elif (actual_hour > 12):
			actual_hour -= 12
			
		text += " ON " + str(new_time.month) + "/" + str(new_time.day) + "/" + str(new_time.year) + " AT " + str(actual_hour) + ":" + str(new_time.minute) + ":" + str(new_time.second) + " " + ending
	
func _on_timer_timeout() -> void:
	update_save_info(time, path)
