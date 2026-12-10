extends CanvasLayer

@onready var StatusUI: CanvasLayer = $"../StatusUI"
@onready var playbutton: Button = $PlayButton
@onready var endlessbtn: Button = $EndlessButton
@onready var objbtn: Button = $ObjectiveButton
@onready var mainmenu: CanvasLayer = $"."
@onready var objselect: CanvasLayer = $"../ObjectiveSelect"
@onready var pause_menu: CanvasLayer = $"../PauseMenu"
@onready var player: CharacterBody2D = $"../Player"

func _ready() -> void:
	Events.game_running = false
	StatusUI.visible = false
	endlessbtn.pressed.connect(play_endless_pressed)
	playbutton.pressed.connect(play_pressed)
	#objbtn.pressed.connect(play_obj_pressed)
	Events.reset_var()
	Events.check_weapon()
	Events.check_class()
	Events.player_hp = Events.player_hp_base + Events.player_hp_mod
	Events.player_dmg = Events.player_dmg_base + Events.player_dmg_mod
	Events.player_walkspeed = Events.player_walkspeed_base + Events.player_walkspeed_mod
		
func play_pressed() -> void:
	endlessbtn.visible = true
	objbtn.visible = true
	
func play_endless_pressed() -> void:
	mainmenu.visible = false
	player.visible = true
	StatusUI.visible = true
	Events.game_running = true
	print("Health: " + str(Events.player_hp) + " Wave: " + str(Events.current_wave))
	pause_menu.visible = true
	Events.init_statusui.emit()
	
func play_obj_pressed() -> void:
	mainmenu.visible = false
	objselect.visible = true
	pause_menu.visible = true
