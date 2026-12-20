extends CharacterBody2D

@onready var orbit_loc: Node2D = $center
@onready var health_label: Label = $"../StatusUI/HealthLabel"
@onready var Poweruplabel: Label = $"../StatusUI/VBoxContainer/PowerupInfo"
@onready var Poweruplabel2: Label = $"../StatusUI/VBoxContainer/PowerupInfo2"
@onready var plus_label: Label = $"../StatusUI/PlusLabel"
@onready var dmg_label: Label = $"../StatusUI/DmgLabel"
@onready var ws_label: Label = $"../StatusUI/WsLabel"
@onready var ss_label: Label = $"../StatusUI/SsLabel"
@onready var coins_label: Label = $"../StatusUI/CoinsLabel"
@onready var next_wave_progress: ProgressBar = $"../StatusUI/NextWaveProgress"
@onready var enemy_remaining: Label = $"../StatusUI/EnemyRemaining"
@onready var sprite: Sprite2D = $Class1
@onready var combo_label: Label = $"../StatusUI/ComboLabel"
@onready var combo_time_pg: ProgressBar = $"../StatusUI/ComboProgress"
@onready var combo_info_label: Label = $"../StatusUI/ComboInfo"
@export var particles: CPUParticles2D

var playback: AudioStreamPlaybackPolyphonic
@onready var coins_sfx: AudioStreamPlayer2D = $CoinsSFX
@onready var hurt_sfx: AudioStreamPlayer2D = $HurtSFX
@onready var sip_sfx: AudioStreamPlayer2D = $SipSFX

@export var orbit_range: float = 50.0
@export var knife_scene: PackedScene

var is_moving = false
var walk_anim: Tween
var combo_cd: float = 0.0
var combo_decay: float = 3.0
var combo_tween: Tween

func _ready() -> void:
	health_ui()
	update_knives(Events.weapon_count)
	Events.trigger_upgrade_knife.connect(knife_update_triggered)
	Events.check_weapon()
	Events.buff_added_power.connect(buff_added_power)
	Events.buff_added_speed.connect(buff_added_speed)
	Events.buff_removed.connect(buff_removed)
	Events.health_label_triggered.connect(buff_health)
	Events.coins_label_triggered.connect(coins_label_plus)
	Events.init_statusui.connect(init_statusui)
	Events.nwp.connect(next_wave_progress_tr)
	Events.enemy_remaining_triggered.connect(enemy_remaing_f)
	Events.sound_triggered.connect(play_sfx_powerups)
	Events.enemy_being_hit.connect(combo_system)

func _physics_process(delta: float) -> void:
	if Events.game_running == true:
		var dir: Vector2 = Vector2.ZERO
		if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
			var target_pos: Vector2 = get_global_mouse_position()
			var mouse_dir: Vector2 = global_position.direction_to(target_pos)
			if global_position.distance_to(target_pos) > 4.0:
				dir = global_position.direction_to(target_pos)
		else:
			dir = Input.get_vector("left", "right", "up", "down")
		velocity = dir * Events.player_walkspeed
		move_and_slide()
		orbit_loc.rotation += Events.swing_speed * delta
		
		if Events.speed_buff_timer > 0.0:
			buff_added_speed()
			
		if Events.damage_buff_timer > 0.0:
			buff_added_power()
			
		if abs(dir.x) >= 0.05:
			sprite.flip_h = dir.x > 0.0
			
		if particles != null:
			particles.emitting = dir.length() > 0.01
		
		if Events.combo > 0 and Events.game_running == true:
			if combo_cd <= 0.0 and Events.game_running == true:
				combo_expired()

		if combo_tween and Events.game_running == false:
			combo_tween.set_speed_scale(0.0)
		elif combo_tween and Events.game_running == true:
			combo_tween.set_speed_scale(1.0)
			
		if combo_tween:
			print(combo_tween.is_running())
			
func play_sfx_powerups() -> void:
	sip_sfx.play()
	
func take_dmg_plr(amount: int) -> void:
	hurt_sfx.play()
	sprite.modulate = Color.RED
	var tween = create_tween()
	Events.player_hp_base -= amount
	health_deal_dmgs()
	tween.tween_property(sprite, "modulate", Color.WHITE, 0.15)
	Events.shake_cam.emit(0.4)
		
	if Events.player_hp_base <= 0:
		combo_expired()
		if walk_anim and walk_anim.is_valid():
			walk_anim.kill()
		
		if Events.is_wave == true:
			Events.player_died.emit()
		elif Events.obj1_running == true or Events.is_wave == false:
			Events.player_died_obj1.emit()
		Events.game_running = false

func health_ui() -> void:
	health_label.text = str(Events.player_hp_base)
	
func dmg_ui() -> void:
	dmg_label.text = str(Events.player_dmg)
	
func ws_ui() -> void:
	ws_label.text = str(Events.player_walkspeed)
	
func ss_ui() -> void:
	ss_label.text = str(Events.swing_speed)
	
func coins_ui() -> void:
	coins_label.text = str(Events.money)
	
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
	init_statusui()
	
func buff_added_speed() -> void:
	Poweruplabel2.visible = true
	Poweruplabel2.text = "Speed +15 for " + str(int(ceil(Events.speed_buff_timer))) + "s"
	init_statusui()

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
	
func coins_label_plus() -> void:
	coins_sfx.play()
	var dup_label = plus_label.duplicate()
	plus_label.get_parent().add_child(dup_label)
	var current_y = dup_label.position.y
	var current_x = dup_label.position.x
	dup_label.position = Vector2(current_x + randf_range(-15, 15), current_y + randf_range(0, 15))
	dup_label.visible = true
	match Events.combo:
		1:
			dup_label.text = "+1"
		2:
			dup_label.text = "+2"
		3:
			dup_label.text = "+3"
		4:
			dup_label.text = "+4"
		5:
			dup_label.text = "+5"
		6:
			dup_label.text = "+6"
		7:
			dup_label.text = "+7"
		8:
			dup_label.text = "+8"
		9:
			dup_label.text = "+9"
		10:
			dup_label.text = "+10"
	var tween = create_tween()
	var tween_visible = create_tween()
	tween.tween_property(dup_label, "position:y", current_y + 50, 0.5)
	tween_visible.tween_property(dup_label, "modulate:a", float(0), 0.5)
	await tween.finished
	dup_label.queue_free()

func init_statusui() -> void:
	Events.recalculate_var()
	health_ui()
	dmg_ui()
	ws_ui()
	ss_ui()
	coins_ui()
	
func next_wave_progress_tr() -> void:
	next_wave_progress.max_value = Events.enemy_remaining_base
	var tween = create_tween()
	tween.tween_property(next_wave_progress, "value", Events.kills, 0.1)
	
func enemy_remaing_f() -> void:
	enemy_remaining.text = "Enemy remaining: " + str(Events.enemy_remaining)
	
func combo_system() -> void:
	var is_combo_active = Events.combo >= 0
	Events.combo += 1
	if Events.combo > 10:
		Events.combo = 10
	combo_decay = 3.0
	combo_cd = combo_decay
	combo_time_pg.value = combo_decay
	combo_label.visible = is_combo_active
	combo_label.text = str(Events.combo) + "x"
	combo_time_pg.visible = is_combo_active
	combo_time_pg.max_value = combo_decay
	combo_info_label.visible = is_combo_active

	if combo_tween and combo_tween.is_valid():
		combo_tween.kill()
	combo_tween = create_tween()
	combo_tween.tween_property(combo_time_pg, "value", 0.0, 3.0)
	combo_tween.set_speed_scale(1.0 if Events.game_running else 0.0)
	combo_tween.finished.connect(combo_expired)
	
func combo_expired() -> void:
	if combo_tween and combo_tween.is_valid():
		combo_tween.kill()
	Events.combo = 0
	combo_cd = 0.0
	combo_label.visible = false
	combo_time_pg.visible = false
	combo_info_label.visible = false
