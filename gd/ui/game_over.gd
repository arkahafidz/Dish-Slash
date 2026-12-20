extends Node

@onready var Gameover: CanvasLayer = $"."
@onready var restartbtn: Button = $RestartButton
@onready var gameover_label: Label = $Label

func _ready() -> void:
	Events.player_died.connect(show_gameover)
	restartbtn.pressed.connect(restart)

func show_gameover() -> void:
	Gameover.visible = true
	gameover_label.text = "You lose :("
	
func restart() -> void:
	get_tree().reload_current_scene()
	Events.reset_var()
	Savemanager.save_g()
	Events.play_btn_sfx()
