extends Node

@onready var Gameover: CanvasLayer = $"."
@onready var restartbtn: Button = $RestartButton

@onready var knife_btn: Button = $"../ChooseWeapon/KnifeButton"
@onready var hammer_btn: Button = $"../ChooseWeapon/HammerButton"
@onready var chainsaw_btn: Button = $"../ChooseWeapon/ChainsawButton"

@onready var normal_btn: Button = $"../ClassLayer/NormalButton"
@onready var athlete_btn: Button = $"../ClassLayer/AthleteButton"
@onready var body_btn: Button = $"../ClassLayer/BodybuilderButton"

func _ready() -> void:
	Events.player_died.connect(show_gameover)
	restartbtn.pressed.connect(restart)
	Events.reset_var()
	Events.check_weapon()
	Events.check_class()
	Events.player_hp = Events.player_hp_base + Events.player_hp_mod
	Events.player_dmg = Events.player_dmg_base + Events.player_dmg_mod
	Events.player_walkspeed = Events.player_walkspeed_base + Events.player_walkspeed_mod
	recheck_value()
	
func show_gameover() -> void:
	Gameover.visible = true
	
func restart() -> void:
	get_tree().reload_current_scene()
	
func recheck_value() -> void:
	if Events.knife_equipped == true:
		knife_btn.text = "Equipped"
	if Events.normalchar_equipped == true:
		normal_btn.text = "Equipped"
		athlete_btn.text = "Equip"
		body_btn.text = "Equip"
	if Events.hammer_bought == true:
		hammer_btn.text = "Equip"
		if Events.hammer_equipped == true:
			hammer_btn.text = "Equipped"
	if Events.chainsaw_bought == true:
		chainsaw_btn.text = "Equip"
		if Events.chainsaw_equipped == true:
			chainsaw_btn.text = "Equipped"
	if Events.athletechar_bought == true:
		athlete_btn.text = "Equip"
		if Events.athletechar_equipped == true:
			normal_btn.text = "Equip"
			athlete_btn.text = "Equipped"
			body_btn.text = "Equip"
	if Events.bodybuilderchar_bought == true:
		body_btn.text = "Equip"
		if Events.bodybuilderchar_equipped == true:
			normal_btn.text = "Equip"
			athlete_btn.text = "Equip"
			body_btn.text = "Equipped"
