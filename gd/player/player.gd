extends CharacterBody2D

@onready var orbit_loc: Node2D = $center
@onready var health_label: Label = $"../StatusUI/HealthLabel"
@onready var Poweruplabel: Label = $"../StatusUI/VBoxContainer/PowerupInfo"
@onready var Poweruplabel2: Label = $"../StatusUI/VBoxContainer/PowerupInfo2"
@onready var plus_label: Label = $"../StatusUI/PlusLabel"

@export var orbit_range: float = 50.0
@export var knife_scene: PackedScene

var is_moving = false
var walk_anim: Tween
@onready var sprite: Sprite2D = $Class1
@onready var chef = preload("res://assets/chef.png")
@onready var athlete = preload("res://assets/athlete.png")

func _ready() -> void:
	health_ui()
	update_knives(Events.weapon_count)	
	Events.trigger_upgrade_knife.connect(knife_update_triggered)
	Events.check_weapon()
	Events.buff_added_power.connect(buff_added_power)
	Events.buff_added_speed.connect(buff_added_speed)
	Events.buff_removed.connect(buff_removed)
	Events.health_label_triggered.connect(buff_health)
	Events.change_to_normalchar.connect(apply_normalchar)
	Events.change_to_athletechar.connect(apply_athletechar)
	Events.change_to_bodybuilderchar.connect(apply_bodybuilderchar)
	Events.coins_label_triggered.connect(coins_label_plus)

func _physics_process(delta: float) -> void:
	if Events.game_running == true:
		var dir: Vector2 = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
		velocity = dir * Events.player_walkspeed
		move_and_slide()
		orbit_loc.rotation += Events.swing_speed * delta
		
		if Events.speed_buff_timer > 0.0:
			buff_added_speed()
			
		if Events.damage_buff_timer > 0.0:
			buff_added_power()
			
		if abs(dir.x) >= 0.05:
			sprite.flip_h = dir.x > 0.0
	
func take_dmg_plr(amount: int) -> void:
	sprite.modulate = Color.RED
	var tween = create_tween()
	Events.player_hp -= amount
	health_deal_dmgs()
	
	if Events.normalchar_equipped == true:
		tween.tween_property(sprite, "modulate", Color.WHITE, 0.15)
	
	if Events.athletechar_equipped == true:
		tween.tween_property(sprite, "modulate", Color.BLUE, 0.15)
		
	if Events.bodybuilderchar_equipped == true:
		tween.tween_property(sprite, "modulate", Color.RED, 0.15)
		
	if Events.player_hp <= 0:
		if walk_anim and walk_anim.is_valid():
			walk_anim.kill()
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
	update_knives(Events.weapon_count)

func buff_added_power() -> void:
	Poweruplabel.visible = true
	Poweruplabel.text = "Damage +10 for " + str(int(ceil(Events.damage_buff_timer))) + "s"
	
func buff_added_speed() -> void:
	Poweruplabel2.visible = true
	Poweruplabel2.text = "Speed +15 for " + str(int(ceil(Events.speed_buff_timer))) + "s"

func buff_removed() -> void:
	if Events.damage_buff_timer <= 0.0:
		Poweruplabel.visible = false
	if Events.speed_buff_timer <= 0.0:
		Poweruplabel2.visible = false

func buff_health() -> void:
	var tween = create_tween()
	health_label.label_settings.font_color = Color.GREEN
	tween.tween_property(health_label, "label_settings:font_color", Color.WHITE, 0.2)
	health_ui()
	
func health_deal_dmgs() -> void:
	var tween = create_tween()
	health_label.label_settings.font_color = Color.RED
	tween.tween_property(health_label, "label_settings:font_color", Color.WHITE, 0.2)
	health_ui()

func apply_normalchar() -> void:
	sprite.texture = chef
	
func apply_athletechar() -> void:
	sprite.texture = athlete

func apply_bodybuilderchar() -> void:	
	pass
	
func coins_label_plus() -> void:
	var dup_label = plus_label.duplicate()
	plus_label.get_parent().add_child(dup_label)
	var current_y = dup_label.position.y
	var current_x = dup_label.position.x
	dup_label.position = Vector2(current_x + randf_range(-15, 15), current_y + randf_range(0, 15))
	dup_label.visible = true
	dup_label.text = "+5" 
	await get_tree().create_timer(0.1).timeout
	var tween = create_tween()
	var tween_visible = create_tween()
	tween.tween_property(dup_label, "position:y", current_y + 50, 0.5)
	tween_visible.tween_property(dup_label, "modulate:a", float(0), 0.5)
	await tween.finished
	dup_label.queue_free()
