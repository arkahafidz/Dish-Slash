extends Node2D

@export var player: Node2D
@export var timer: float = 0.0
@export var enemy_scene: PackedScene
@export var enemy_tank_scene: PackedScene
@export var enemy_runner_scene: PackedScene

@onready var wavelabel = $"../../StatusUI/WaveLabel"

func _ready() -> void:
	player = get_tree().get_first_node_in_group("Player")
	wavelabel.text = str(Events.current_wave)
	Events.enemy_killed.connect(wave_updater)

func _process(delta: float) -> void:
	if Events.game_running == true:
		if player == null:
			return
		timer += delta
		if timer >= 2:
			timer = 0.0
			for i in range(Events.enemy_spawnrate):
				_spawn_enemy()
		
func _spawn_enemy() -> void:
	var enemy_list: Array[PackedScene] = [
		enemy_scene,
	]
	
	if Events.current_wave > 5: 
		enemy_list.append(enemy_runner_scene)
	if Events.current_wave > 10:
		enemy_list.append(enemy_tank_scene)
	
	var selected_enemy: PackedScene = enemy_list.pick_random()
	
	var enemy: Node2D = selected_enemy.instantiate()
	enemy.global_position = player.global_position + Vector2([500, -500].pick_random(), [500, -500].pick_random())
	get_tree().current_scene.add_child(enemy)
	
func wave_updater() -> void:
	if Events.total_kills > 0 and Events.total_kills % 5 == 0:
		Events.enemy_spawnrate += 1
		Events.current_wave += 1
		wavelabel.text = str(Events.current_wave)
