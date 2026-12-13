extends Node

signal trigger_upgrade_knife
signal player_died
signal change_to_knife
signal change_to_hammer
signal change_to_chainsaw
signal change_to_char1
signal change_to_char2
signal change_to_char3
signal item_drop_enemy
signal buff_added_power
signal buff_added_speed
signal buff_removed
signal init_statusui
signal health_label_triggered
signal coins_label_triggered
signal dmg_label_triggered
signal ws_label_triggered
signal ss_label_triggered
signal nwp
signal enemy_remaining_triggered
signal shake_cam(amount: float)
signal update_upg_progress
signal sound_triggered
signal clear_map

signal start_obj1
signal obj1_finished

var game_running = true
var obj1_running = false

var cheese_eliminated = 0
var croissant_eliminated = 0
var burger_eliminated = 0

var player_hp_base: int = 20
var player_walkspeed_base: int = 400
var player_dmg_base: int = 5

var player_hp_mod: int = 0
var player_walkspeed_mod: int = 0
var player_dmg_mod: int = 0

var player_hp = player_hp_base + player_hp_mod
var player_walkspeed = player_walkspeed_base + player_walkspeed_mod
var player_dmg = player_dmg_base + player_dmg_mod

var weapon_count: int = 1
var ss_base: int = 10
var ss_mod: int = 0
var swing_speed = ss_base + ss_mod

var hammer_cost = 100
var chainsaw_cost = 500

var athlete_cost = 50
var bodybuilder_cost = 75

var knife_equipped = true
var hammer_equipped = false
var chainsaw_equipped = false

var knife_bought = true
var hammer_bought = false
var chainsaw_bought = false

var normalchar_equipped = true
var athletechar_equipped = false
var bodybuilderchar_equipped = false

var normalchar_bought = true
var athletechar_bought = false
var bodybuilderchar_bought = false

var enemy_hp: int = 20
var enemy_dmg: int = 2
var enemy_walkspeed: int = 200

var enemy_tank_hp: int = 30
var enemy_tank_dmg: int = 5
var enemy_tank_walkspeed: int = 100

var enemy_runner_hp: int = 10
var enemy_runner_dmg: int = 3
var enemy_runner_walkspeed: int = 500

var is_wave: bool = false
var enemy_spawnrate: int = 2
var current_wave: int = 1
var enemy_remaining_base: int = 5
var enemy_remaining = enemy_remaining_base
var spawned_enemy = 0

var speed_buff_timer: float = 0.0
var damage_buff_timer: float = 0.0

var kills: int = 0
var total_kills: int = 0
var money: int = 1000

var minimum_upgrade: int = 20

var sfx: int = 100
var bgm: int = 50

func _process(delta: float) -> void:
	if speed_buff_timer > 0.0 and game_running == true:
		speed_buff_timer -= delta
		if speed_buff_timer <= 0.0:
			speed_buff_timer = 0.0
			player_walkspeed_mod -= 15
			buff_removed.emit()
			recalculate_var()
			
	if damage_buff_timer > 0.0 and game_running == true:
		damage_buff_timer -= delta
		if damage_buff_timer <= 0.0:
			damage_buff_timer = 0.0
			player_dmg_mod -= 10
			buff_removed.emit()
			recalculate_var()

func recalculate_var() -> void:
	player_hp = player_hp_base + player_hp_mod
	player_dmg = player_dmg_base + player_dmg_mod
	player_walkspeed = player_walkspeed_base + player_walkspeed_mod
	swing_speed = ss_base + ss_mod
	enemy_remaining = int(enemy_remaining_base)

func add_kills() -> void:
	kills += 1
	total_kills += 1
	
func add_coins() -> void:
	money += 5
	
func check_weapon() -> void:
	if knife_bought == true and knife_equipped == true:
		player_dmg_base = 5
		ss_base = 10
		change_to_knife.emit()
		recalculate_var()
	elif hammer_bought == true and hammer_equipped == true:
		player_dmg_base = 10
		ss_base = 5
		change_to_hammer.emit()
		recalculate_var()
	elif Events.chainsaw_bought == true and chainsaw_equipped == true:
		player_dmg_base = 30
		ss_base = 2
		change_to_chainsaw.emit()
		recalculate_var()
		
func check_class() -> void:
	if normalchar_bought == true and normalchar_equipped == true:
		change_to_char1.emit()
	elif athletechar_bought == true and athletechar_equipped == true:
		change_to_char2.emit()
	elif bodybuilderchar_bought == true and bodybuilderchar_equipped == true:
		change_to_char3.emit()
		
func reset_var() -> void:
	player_hp_mod = 0
	player_dmg_mod = 0
	player_walkspeed_mod = 0
	weapon_count = 1
	enemy_spawnrate = 2
	current_wave = 1
	kills = 0
	total_kills = 0
	damage_buff_timer = 0.0
	speed_buff_timer = 0.0
	minimum_upgrade = 20
	ss_base = 10
	ss_mod = 0
	is_wave = false

func speed_buff() -> void:
	if speed_buff_timer <= 0.0:
		player_walkspeed_mod += 15
		recalculate_var()
	speed_buff_timer = 10
	buff_added_speed.emit()
	
func damage_buff() -> void:
	if damage_buff_timer <= 0.0:
		player_dmg_mod += 10
		recalculate_var()
	damage_buff_timer = 10
	buff_added_power.emit()
	
func heal_buff() -> void:
	player_hp_mod += 10
	recalculate_var()
	health_label_triggered.emit()
