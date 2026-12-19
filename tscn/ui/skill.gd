extends Button

@onready var ability_btn: Button = $"."
@onready var ability_label: Label = $"../AbilityLabel"
@onready var ability_bar: ProgressBar = $"../AbilityBar"

@onready var sprite: Sprite2D = $"../../Player/Class1"
@onready var Char1 = preload("res://assets/chef.png")
@onready var Char2 = preload("res://assets/athlete.png")
@onready var Char3 = preload("res://assets/soldier.png")

var current_char = ""
var is_sprinting: bool = false
var sprint_timer: float = 0.0
var sprint_dur: float = 5.0
var sprint_cd: bool = false
var is_charging: bool = false
var charge_timer: float = 0.0
var charge_dur: float = 5.0
var charge_cd: bool = false

func _ready() -> void:
	Events.change_to_char1.connect(char1)
	Events.change_to_char2.connect(char2)
	Events.change_to_char3.connect(char3)
	ability_btn.pressed.connect(btn_pressed)
	
func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_Q and not ability_btn.disabled and Events.game_running == true and current_char != "char1": 
			btn_pressed()

func _physics_process(delta: float) -> void:
	if current_char == "char2" and is_sprinting == true and sprint_cd == false and Events.game_running == true:
		sprint_timer -= delta
		ability_bar.value -= delta
		if sprint_timer <= 0.0:
			stop_sprint()
	
	if current_char == "char2" and sprint_cd == true and Events.game_running == true: 
		ability_bar.value += delta
		if ability_bar.value >= 5.0:
			sprint_cd = false
			ability_btn.disabled = false
			
	if current_char == "char3" and is_charging == true and charge_cd == false and Events.game_running == true:
		var tween = create_tween()
		tween.tween_property(sprite, "modulate", Color.WHITE, 2)
		charge_timer -= delta
		ability_bar.value -= delta
		if charge_timer <= 0.0:
			stop_charge()
	
	if current_char == "char3" and charge_cd == true and Events.game_running == true: 
		ability_bar.value += delta
		if ability_bar.value >= 5.0:
			charge_cd = false
			ability_btn.disabled = false
			
func char1() -> void:
	ability_btn.visible = false
	ability_label.visible = false
	ability_bar.visible = false
	sprite.texture = Char1
	current_char = "char1"

func char2() -> void:
	ability_btn.visible = true
	ability_btn.text = "Sprint"
	ability_label.visible = true
	ability_bar.visible = true
	sprite.texture = Char2
	current_char = "char2"

func char3() -> void:
	ability_btn.visible = true
	ability_btn.text = "Charge"
	ability_label.visible = true
	ability_bar.visible = true
	sprite.texture = Char3
	current_char = "char3"
	
func btn_pressed() -> void:
	match current_char:
		"char2":
			print("sprint triggered")
			start_sprint()
		"char3":
			print("CHAAARGEEEE")
			start_charge()
			
func start_sprint() -> void:
	Events.player_walkspeed_mod += 300
	Events.init_statusui.emit()
	sprint_timer = sprint_dur
	ability_bar.value = sprint_dur
	ability_btn.disabled = true
	is_sprinting = true
	
func stop_sprint() -> void:
	Events.player_walkspeed_mod -= 300
	Events.init_statusui.emit()
	sprint_timer = 0.0
	is_sprinting = false
	await get_tree().create_timer(5).timeout
	sprint_cd = true

func start_charge() -> void:
	Events.player_walkspeed_mod += 150
	Events.player_dmg_mod += 30
	Events.ss_mod += 10
	Events.init_statusui.emit()
	charge_timer = charge_dur
	ability_bar.value = charge_dur
	ability_btn.disabled = true
	is_charging = true
	sprite.modulate = Color.GOLD
	
func stop_charge() -> void:
	Events.player_walkspeed_mod -= 150
	Events.player_dmg_mod -= 30
	Events.ss_mod -= 10
	Events.init_statusui.emit()
	charge_timer
	is_charging = false
	await get_tree().create_timer(5).timeout
	charge_cd = true
