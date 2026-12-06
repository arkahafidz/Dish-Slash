extends CharacterBody2D

@onready var orbit_loc: Node2D = $center
@onready var health_label: Label = $"../StatusUI/HealthLabel"
@onready var Poweruplabel: Label = $"../StatusUI/VBoxContainer/PowerupInfo"

@export var orbit_range: float = 50.0
@export var knife_scene: PackedScene

func _ready() -> void:
	health_ui()
	update_knives(Events.knife)	
	Events.trigger_upgrade_knife.connect(knife_update_triggered)
	check_weapon()
	Events.buff_added.connect(buff_added)
	Events.buff_removed.connect(buff_removed)

func _physics_process(delta: float) -> void:
	if Events.game_running == true:
		var dir: Vector2 = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
		velocity = dir * Events.player_walkspeed
		move_and_slide()
		orbit_loc.rotation += Events.knife_swing_spd * delta
	
func take_dmg_plr(amount: int) -> void:
	Events.player_hp -= amount
	health_ui()
	if Events.player_hp <= 0:
		Events.player_died.emit()
		Events.game_running = false

func health_ui() -> void:
	health_label.text = "Health: " + str(Events.player_hp)
	
func update_knives(amount: int) -> void:
	for child in orbit_loc.get_children():
		child.queue_free()
		
	for i in range(amount):
		var new_knife = knife_scene.instantiate()
		orbit_loc.add_child(new_knife)
		
		var angle_wtvr = i * (TAU / amount)
		new_knife.position = Vector2(cos(angle_wtvr), sin(angle_wtvr)) * 200.0
		new_knife.rotation = angle_wtvr + PI / 2
		
func knife_update_triggered() -> void:
	update_knives(Events.knife)
	
func check_weapon() -> void:
	if Events.knife_bought == true and Events.knife_equipped == true:
		Events.player_dmg = 2
		Events.knife_swing_spd = 10
		Events.change_to_knife.emit()
	elif Events.hammer_bought == true and Events.hammer_equipped == true:
		Events.player_dmg = 10
		Events.knife_swing_spd = 5
		Events.change_to_hammer.emit()
	elif Events.chainsaw_bought == true and Events.chainsaw_equipped == true:
		Events.player_dmg = 15
		Events.knife_swing_spd = 8
		Events.change_to_chainsaw.emit()
		
func buff_added(line: String) -> void:
	var lines := Poweruplabel.text.split("\n", false)
	if line not in lines:
		lines.append(line)
	Poweruplabel.text = "\n".join(lines)

func buff_removed(line: String) -> void:
	var lines := Poweruplabel.text.split("\n", false)
	lines.erase(line)
	Poweruplabel.text = "\n".join(lines)
