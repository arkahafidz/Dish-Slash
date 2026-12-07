extends CanvasLayer

@onready var StatusUI: CanvasLayer = $"../StatusUI"
@onready var playbutton: Button = $PlayButton
@onready var mainmenu: CanvasLayer = $"."

func _ready() -> void:
	Events.game_running = false
	StatusUI.visible = false
	playbutton.pressed.connect(play_pressed)
	
func play_pressed() -> void:
	mainmenu.visible = false
	StatusUI.visible = true
	Events.game_running = true
	Events.check_weapon()
