extends CanvasLayer

@onready var credit_btn: Button = $"../MainMenu/CreditButton"
@onready var back_btn: Button = $Back
@onready var credit_layer: CanvasLayer = $"."
@onready var main_menu: CanvasLayer = $"../MainMenu"

func _ready() -> void:
	credit_btn.pressed.connect(open_credit)
	back_btn.pressed.connect(close_credit)
	
func open_credit() -> void:
	credit_layer.visible = true
	main_menu.visible = false
	Events.play_btn_sfx()

func close_credit() -> void: 
	credit_layer.visible = false
	main_menu.visible = true
	Events.play_btn_sfx()
