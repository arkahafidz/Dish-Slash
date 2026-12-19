extends Node2D

@export var player: Node2D
@export var timer: float = 0.0
@export var enemy_scene: PackedScene
@export var enemy_tank_scene: PackedScene
@export var enemy_runner_scene: PackedScene

@onready var wave_label = $"../../StatusUI/WaveLabel"
@onready var wave_timer = $"../../StatusUI/WaveTimer"

func _ready() -> void:
	player = get_tree().get_first_node_in_group("Player")
	wave_label.text = str(Events.current_wave)

func _process(delta: float) -> void:
	if Events.game_running == true and Events.is_wave == true:
		if player == null:
			return
		timer += delta
		if timer >= 2:
			wave_updater()
			timer = 0.0
			spawn_enemy()
		
func spawn_enemy() -> void:
	if Events.is_wave == true and Events.spawned_enemy < Events.enemy_remaining_base:
		var enemy_list: Array[PackedScene] = [
			enemy_scene,
		]
		
		if Events.current_wave >= 5: 
			enemy_list.append(enemy_runner_scene)
		if Events.current_wave >= 10:
			enemy_list.append(enemy_tank_scene)
		
		var selected_enemy: PackedScene = enemy_list.pick_random()
		
		var enemy: Node2D = selected_enemy.instantiate()
		enemy.global_position = player.global_position + Vector2([500, -500].pick_random(), [500, -500].pick_random())
		get_tree().current_scene.add_child(enemy)
		Events.spawned_enemy += 1
	
func wave_updater() -> void:
	if Events.kills >= Events.enemy_remaining_base and Events.is_wave == true:
		Events.kills = 0
		Events.spawned_enemy = 0
		Events.enemy_remaining_base *= 1.2
		Events.enemy_spawnrate *= 1.2
		Events.current_wave += 1
		Events.enemy_remaining = int(Events.enemy_remaining_base)
		Events.recalculate_var()
		Events.nwp.emit()
		wave_label.text = str(Events.current_wave)
		wave_transition()
		
func wave_transition() -> void:
	if Events.game_running == true:
		Events.is_wave = false
		wave_timer.visible = true
		wave_timer.text = "5"
		await get_tree().create_timer(1.0).timeout
		wave_timer.text = "4"
		await get_tree().create_timer(1.0).timeout
		wave_timer.text = "3"
		await get_tree().create_timer(1.0).timeout
		wave_timer.text = "2"
		await get_tree().create_timer(1.0).timeout
		wave_timer.text = "1"
		await get_tree().create_timer(1.0).timeout
		Events.recalculate_var()
		Events.enemy_remaining_triggered.emit()
		wave_timer.visible = false
		Events.is_wave = true
		print("ok")
