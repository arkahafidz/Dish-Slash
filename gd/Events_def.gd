extends Node

signal enemy_killed
signal trigger_upgrade_knife
signal player_died

var game_running = true

var player_hp: int = 20
var player_walkspeed: int = 400
var player_dmg: int = 2
var knife: int = 1

var enemy_hp: int = 30
var enemy_dmg: int = 2
var enemy_walkspeed: int = 200

var enemy_tank_hp: int = 50
var enemy_tank_dmg: int = 5
var enemy_tank_walkspeed: int = 100

var enemy_runner_hp: int = 15
var enemy_runner_dmg: int = 3
var enemy_runner_walkspeed: int = 500

var enemy_spawnrate: int = 2
var current_wave: int = 1

var kills: int = 0
var total_kills: int = 0

func add_kills() -> void:
	kills += 1
	total_kills += 1
	enemy_killed.emit()
	
	
