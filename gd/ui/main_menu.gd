extends CanvasLayer

@onready var StatusUI: CanvasLayer = $"../StatusUI"
@onready var playbutton: Button = $PlayButton
@onready var endlessbtn: Button = $EndlessButton
@onready var objbtn: Button = $ObjectiveButton
@onready var mainmenu: CanvasLayer = $"."
@onready var objselect: CanvasLayer = $"../ObjectiveSelect"
@onready var pause_menu: CanvasLayer = $"../PauseMenu"
@onready var player: CharacterBody2D = $"../Player"
@onready var obj_btn1: Button = $"../ObjectiveSelect/VBoxContainer/ObjButton1"
@onready var wave_label: Label = $"../StatusUI/WaveLabel"
@onready var wave_label_info: Label = $"../StatusUI/WaveLabelInfo"
@onready var nwp: ProgressBar = $"../StatusUI/NextWaveProgress"
@onready var spawn_obj1: Sprite2D = $"../ObjectiveMap1/Icon9"
@onready var obj_target: Label = $"../StatusUI/ObjectiveTarget"

func _ready() -> void:
	Events.game_running = false
	StatusUI.visible = false
	endlessbtn.pressed.connect(play_endless_pressed)
	playbutton.pressed.connect(play_pressed)
	objbtn.pressed.connect(play_obj_pressed)
	obj_btn1.pressed.connect(play_obj_1)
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
	Events.is_wave = true
	obj_target.visible = false
	
func play_obj_pressed() -> void:
	mainmenu.visible = false
	objselect.visible = true
	
func play_obj_1() -> void:
	player.global_position = spawn_obj1.global_position
	objselect.visible = false
	mainmenu.visible = false
	player.visible = true
	StatusUI.visible = true
	nwp.visible = false
	wave_label.visible = false
	wave_label_info.visible = false
	Events.game_running = true
	pause_menu.visible = true
	Events.init_statusui.emit()
