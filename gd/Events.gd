extends Node

signal enemy_killed

var kills: int = 0

func add_kills() -> void:
	kills += 1
	enemy_killed.emit()
	
