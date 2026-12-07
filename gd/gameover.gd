extends Node

@onready var Gameover: CanvasLayer = $"."
@onready var restartbtn: Button = $RestartButton

func _ready() -> void:
	Events.player_died.connect(show_gameover)
	restartbtn.pressed.connect(restart)
	
func show_gameover() -> void:
	Gameover.visible = true
	
func restart() -> void:
	Events.reset_var()
	get_tree().reload_current_scene()
	Events.check_weapon()
