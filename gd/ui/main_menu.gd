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
@onready var spawn_obj1: Node2D = $"../ObjectiveMap1/SpawnPoint"
@onready var spawn_endless: Node2D = $"../EndlessMap/SpawnPoint"
@onready var obj_target: Label = $"../StatusUI/ObjectiveTarget"
@onready var enemy_remaining: Label = $"../StatusUI/EnemyRemaining"
@onready var dialogue_label: Label = $"../StatusUI/DialogueLabel"
@onready var obj_desc: Label = $"../ObjectiveSelect/ObjDescLabel"
@onready var play_button: Button = $"../ObjectiveSelect/PlayButton"
@onready var back_button: Button = $"../ObjectiveSelect/Back"
@onready var bgm_asp: AudioStreamPlayer = $"../AudioStreamPlayer"

var selected_obj: String = ""

func _ready() -> void:
	Events.game_running = false
	StatusUI.visible = false
	endlessbtn.pressed.connect(play_endless_pressed)
	playbutton.pressed.connect(play_pressed)
	objbtn.pressed.connect(play_obj_pressed)
	obj_btn1.pressed.connect(view_obj_1)
	play_button.pressed.connect(check_obj)
	back_button.pressed.connect(back)
	Events.check_weapon()
	Events.check_class()
	Events.recalculate_var()
	Events.reset_var()
	
	for enemy_group in ["enemy", "enemy_runner", "enemy_tank"]:
		for enemy in get_tree().get_nodes_in_group(enemy_group):
			if is_instance_valid(enemy):
				enemy.queue_free()
		
func back() -> void:
	mainmenu.visible = true
	objselect.visible = false
	Events.play_btn_sfx()
	
func play_pressed() -> void:
	endlessbtn.visible = true
	objbtn.visible = true
	Events.play_btn_sfx()
	
func play_endless_pressed() -> void:
	player.global_position = spawn_endless.global_position
	mainmenu.visible = false
	objselect.visible = false
	player.visible = true
	StatusUI.visible = true
	Events.game_running = true
	Events.enemy_remaining = Events.enemy_remaining_base
	Events.spawned_enemy = 0
	Events.current_wave = 1
	wave_label.text = "1"
	pause_menu.visible = true
	Events.init_statusui.emit()
	Events.is_wave = true
	obj_target.visible = false
	dialogue_label.visible = false
	bgm_asp.play()
	Events.play_btn_sfx()
	Events.check_class()
	
func play_obj_pressed() -> void:
	objselect.visible = true
	mainmenu.visible = false
	Events.play_btn_sfx()
	
func check_obj() -> void:
	if selected_obj == "Obj1":
		play_obj_1()

func view_obj_1() -> void:
	play_button.visible = true
	obj_desc.visible = true
	obj_desc.text = "you dont know anything suddenly teleported to weird place"
	selected_obj = "Obj1"
	Events.play_btn_sfx()
	
func play_obj_1() -> void:
	Events.recalculate_var()
	Events.reset_var()
	Events.start_obj1.emit()
	player.global_position = spawn_obj1.global_position
	enemy_remaining.visible = false
	objselect.visible = false
	mainmenu.visible = false
	player.visible = true
	Events.is_wave = false
	StatusUI.visible = true
	nwp.visible = false
	wave_label.visible = false
	wave_label_info.visible = false
	Events.game_running = true
	pause_menu.visible = true
	Events.init_statusui.emit()
	bgm_asp.play()
	Events.play_btn_sfx()
	Events.check_class()
