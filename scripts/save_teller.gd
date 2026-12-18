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
			
		var hr_txt = str(actual_hour)
		var min_txt = str(new_time.minute)
		var sec_txt = str(new_time.second)
		var mo_txt = str(new_time.month)
		var day_txt = str(new_time.day)
		var yr_txt = str(new_time.year)
		
		if (actual_hour < 10):
			hr_txt = hr_txt.indent("0")
			
		if (new_time.minute < 10):
			min_txt = min_txt.indent("0")
		
		if (new_time.second < 10):
			sec_txt = sec_txt.indent("0")	
			
		if (new_time.month < 10):
			mo_txt = mo_txt.indent("0")
			
		if (new_time.day < 10):
			day_txt = day_txt.indent("0")
		
		if (new_time.year < 10):
			yr_txt = yr_txt.indent("0")	
			
		text += " ON " + mo_txt + "/" + day_txt + "/" + yr_txt + " AT " + hr_txt + ":" + min_txt + ":" + sec_txt + " " + ending
	
func _on_timer_timeout() -> void:
	update_save_info(time, path)
