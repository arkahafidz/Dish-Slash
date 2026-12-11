extends CanvasLayer

@onready var pause_layer: CanvasLayer = $"."
@onready var menu_btn: Button = $MenuButton
@onready var resume_btn: Button = $ResumeButton
@onready var quit_btn: Button = $QuitButton

func _ready() -> void:
	menu_btn.pressed.connect(open_menu)
	resume_btn.pressed.connect(resume)
	quit_btn.pressed.connect(quit_game)

func open_menu() -> void:
	resume_btn.visible = true
	quit_btn.visible = true
	Events.game_running = false
	
func resume() -> void:
	resume_btn.visible = false
	quit_btn.visible = false
	menu_btn.text = "Menu"
	Events.game_running = true
	
func quit_game() -> void:
	get_tree().reload_current_scene()
	
