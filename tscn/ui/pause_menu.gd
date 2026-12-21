extends CanvasLayer

@onready var pause_layer: CanvasLayer = $"."
@onready var menu_btn: Button = $MenuButton
@onready var resume_btn: Button = $ResumeButton
@onready var quit_btn: Button = $QuitButton

var is_open: bool = false

func _ready() -> void:
	menu_btn.pressed.connect(open_menu)
	resume_btn.pressed.connect(resume)
	quit_btn.pressed.connect(quit_game)

func  _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		if is_open == false:
			open_menu()
		elif is_open == true:
			resume()

func open_menu() -> void:
	if Events.game_running == true:
		resume_btn.visible = true
		quit_btn.visible = true
		Events.game_running = false
		Events.play_btn_sfx()
		is_open = true
	
func resume() -> void:
	resume_btn.visible = false
	quit_btn.visible = false
	menu_btn.text = "Menu"
	Events.game_running = true
	Events.play_btn_sfx()
	is_open = false
	
func quit_game() -> void:
	get_tree().reload_current_scene()
	Savemanager.save_g()
	Events.play_btn_sfx()
	
