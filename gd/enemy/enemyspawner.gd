extends Node2D

@export var player: Node2D
@export var timer: float = 0.0
@export var enemy_scene: PackedScene
@export var enemy_tank_scene: PackedScene
@export var enemy_runner_scene: PackedScene

@onready var wave_label = $"../../StatusUI/WaveLabel"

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
			for i in range(Events.enemy_spawnrate):
				spawn_enemy()
		
func spawn_enemy() -> void:
	if Events.is_wave == true:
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
	
func wave_updater() -> void:
	if Events.kills >= 5 and Events.is_wave == true:
		Events.kills = 0
		Events.enemy_spawnrate *= 1.2
		Events.current_wave += 1
		Events.nwp.emit()
		wave_label.text = str(Events.current_wave)
