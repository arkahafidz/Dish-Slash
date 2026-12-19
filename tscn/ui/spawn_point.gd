extends Node2D

enum Type { Normal, Runner, Tank}

@export var enemy_type: Type = Type.Normal
@export var enemy_normal: PackedScene = preload("res://tscn/enemy/enemy.tscn")
@export var enemy_runner: PackedScene = preload("res://tscn/enemy/enemy_runner.tscn")
@export var enemy_tank: PackedScene = preload("res://tscn/enemy/enemy_tank.tscn")
@onready var spawn_point: Node2D = $"."

var cooldown: float = 0.0
var spawned_enemy: Array[Node2D] = []

func _ready() -> void:
	Events.clear_map.connect(clear_map)

func _process(delta: float) -> void:
	if Events.game_running == true and Events.obj1_running == true:
		cooldown -=  delta
		if cooldown <= 0.0 and Events.can_spawn_obj1 == true:
			cooldown = 2.0
			spawn_enemy()

func get_enemy(tipe: Type) -> PackedScene:
	match tipe:
		Type.Runner:
			return enemy_runner
		Type.Tank:
			return enemy_tank
		_:
			return enemy_normal

func spawn_enemy(type: Type = enemy_type) -> Node2D:
	var enemy_spawned = get_enemy(type)
	return spawn_scene(enemy_spawned)

func spawn_scene(scene: PackedScene) -> Node2D:
	if scene == null:
		return null
	var enemy = scene.instantiate() as Node2D
	if enemy == null:
		return null
	enemy.global_position = spawn_point.global_position
	get_tree().current_scene.add_child(enemy)
	spawned_enemy.append(enemy)
	return enemy
	
func clear_map() -> void:
	cooldown = 2.0
	for enemy in spawned_enemy:
		if is_instance_valid(enemy):
			enemy.queue_free()
	spawned_enemy.clear()
