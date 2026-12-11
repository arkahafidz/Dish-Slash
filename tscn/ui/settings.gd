extends CanvasLayer

@onready var sfx_slider: HSlider = $Panel/SFXSlider
@onready var bgm_slider: HSlider = $Panel/BGMSlider
@onready var ASP: AudioStreamPlayer = $"../AudioStreamPlayer"

func _ready() -> void:
	Events.sfx = sfx_slider.value
	Events.bgm = bgm_slider.value
	sfx_slider.value_changed.connect(s_triggered)
	bgm_slider.value_changed.connect(s_triggered)
	
func s_triggered() -> void:
	Events.sfx = sfx_slider.value
	Events.bgm = bgm_slider.value
	apply_v()
	
func apply_v() -> void:
	pass #THIS IS SO HARDDD BROO BRUHH
