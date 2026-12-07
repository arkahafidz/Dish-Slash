extends CanvasLayer

@onready var StatusUI: CanvasLayer = $"../StatusUI"
@onready var playbutton: Button = $PlayButton
@onready var endlessbtn: Button = $"../SelectMode/EndlessButton"
@onready var objbtn: Button = $"../SelectMode/ObjectiveButton"
@onready var mainmenu: CanvasLayer = $"."
@onready var selectmode: CanvasLayer = $"../SelectMode"
@onready var objselect: CanvasLayer = $"../ObjectiveSelect"


func _ready() -> void:
	Events.game_running = false
	StatusUI.visible = false
	endlessbtn.pressed.connect(play_endless_pressed)
	playbutton.pressed.connect(play_pressed)
	#objbtn.pressed.connect(play_obj_pressed)
	
func play_pressed() -> void:
	mainmenu.visible = false
	selectmode.visible = true
	
func play_endless_pressed() -> void:
	selectmode.visible = false
	StatusUI.visible = true
	Events.game_running = true
	Events.check_weapon()
	
func play_obj_pressed() -> void:
	selectmode.visible = false
	objselect.visible = true
