extends CanvasLayer

@onready var sfx_slider: HSlider = $Panel/SFXSlider
@onready var bgm_slider: HSlider = $Panel/BGMSlider
@onready var ASP: AudioStreamPlayer = $"../AudioStreamPlayer"
@onready var settings_btn: Button = $"../MainMenu/SettingsButton"
@onready var back_btn: Button = $Back
@onready var main_layer: CanvasLayer = $"../MainMenu"
@onready var settings_layer: CanvasLayer = $"."

func _ready() -> void:
	sfx_slider.value = Events.sfx
	bgm_slider.value = Events.bgm
	sfx_slider.value_changed.connect(s_triggered)
	bgm_slider.value_changed.connect(s_triggered)
	apply_v()
	
	settings_btn.pressed.connect(settings_pressed)
	back_btn.pressed.connect(back)
	
func settings_pressed() -> void:
	main_layer.visible = false
	settings_layer.visible = true
	Events.play_btn_sfx()
	
func back() -> void:
	main_layer.visible = true
	settings_layer.visible = false
	Events.play_btn_sfx()

func s_triggered(value: float) -> void:
	Events.sfx = sfx_slider.value
	Events.bgm = bgm_slider.value
	apply_v()
	
func apply_v() -> void:
	var sfx_bus = AudioServer.get_bus_index("SFX")
	var bgm_bus = AudioServer.get_bus_index("BGM")
	AudioServer.set_bus_volume_db(sfx_bus, linear_to_db(Events.sfx / 100))
	AudioServer.set_bus_volume_db(bgm_bus, linear_to_db(Events.bgm / 100))
