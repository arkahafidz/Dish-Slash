extends Node

const save_path: String = "user://data.cfg"
const save_version: int = 1

signal save_completed(success: bool)
signal load_completed(success: bool)

func _ready() -> void:
	load_g()
	
func save_when_quit(status: int) -> void:
	if status == NOTIFICATION_WM_CLOSE_REQUEST:
		save_g()
		get_tree().quit()

func save_g() -> bool:
	var config = ConfigFile.new()
	
	config.set_value("meta", "version", save_version)
	config.set_value("meta", "saved_when", Time.get_unix_time_from_system())
	
	config.set_value("data", "money", int(Events.money))
	config.set_value("data", "w1_purchased", bool(Events.knife_bought))
	config.set_value("data", "w2_purchased", bool(Events.hammer_bought))
	config.set_value("data", "w3_purchased", bool(Events.chainsaw_bought))
	config.set_value("data", "c1_purchased", bool(Events.normalchar_bought))
	config.set_value("data", "c2_purchased", bool(Events.athletechar_bought))
	config.set_value("data", "c3_purchased", bool(Events.bodybuilderchar_bought))
	config.set_value("data", "knife", bool(Events.knife_equipped))
	config.set_value("data", "hammer", bool(Events.hammer_equipped))
	config.set_value("data", "chainsaw", bool(Events.chainsaw_equipped))
	config.set_value("data", "normal", bool(Events.normalchar_equipped))
	config.set_value("data", "athlete", bool(Events.athletechar_equipped))
	config.set_value("data", "bodybuilder", bool(Events.bodybuilderchar_equipped))
	
	var error = config.save(save_path)
	var ok = (error == OK)
	if not ok:
		push_warning("erorr bro")
	save_completed.emit(ok)
	return ok
	
func load_g() -> bool:
	var config = ConfigFile.new()
	var error = config.load(save_path)
	if error != OK:
		return false
		
	Events.money = config.get_value("data", "money", int(Events.money))
	Events.knife_bought = config.get_value("data", "w1_purchased", bool(Events.knife_bought))
	Events.hammer_bought = config.get_value("data", "w2_purchased", bool(Events.hammer_bought))
	Events.chainsaw_bought = config.get_value("data", "w3_purchased", bool(Events.chainsaw_bought))
	Events.normalchar_bought = config.get_value("data", "c1_purchased", bool(Events.normalchar_bought))
	Events.athletechar_bought = config.get_value("data", "c2_purchased", bool(Events.athletechar_bought))
	Events.bodybuilderchar_bought = config.get_value("data", "c3_purchased", bool(Events.bodybuilderchar_bought))
	Events.knife_equipped = config.get_value("data", "knife", bool(Events.knife_equipped))
	Events.hammer_equipped = config.get_value("data", "hammer", bool(Events.hammer_equipped))
	Events.chainsaw_equipped = config.get_value("data", "chainsaw", bool(Events.chainsaw_equipped))
	Events.normalchar_equipped = config.get_value("data", "normal", bool(Events.normalchar_equipped))
	Events.athletechar_equipped = config.get_value("data", "athlete", bool(Events.athletechar_equipped))
	Events.bodybuilderchar_equipped = config.get_value("data", "bodybuilder", bool(Events.bodybuilderchar_equipped))
	
	load_completed.emit(true)
	return true
