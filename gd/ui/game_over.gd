extends Node

@onready var Gameover: CanvasLayer = $"."
@onready var restartbtn: Button = $RestartButton

func _ready() -> void:
	Events.player_died.connect(show_gameover)
	restartbtn.pressed.connect(restart)
	Events.reset_var()
	Events.check_weapon()
	Events.check_class()
	Events.player_hp = Events.player_hp_base + Events.player_hp_mod
	Events.player_dmg = Events.player_dmg_base + Events.player_dmg_mod
	Events.player_walkspeed = Events.player_walkspeed_base + Events.player_walkspeed_mod
	
func show_gameover() -> void:
	Gameover.visible = true
	
func restart() -> void:
	get_tree().reload_current_scene()
