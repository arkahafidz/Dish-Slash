extends CharacterBody2D

@onready var KillsLabel: Label = $"../CanvasLayer/KillsLabel"

var _enemy_hp: int = Events.enemy_hp
var _enemy_walkspeed: int = Events.enemy_walkspeed
var _enemy_damage: int = Events.enemy_dmg
var cooldown: float = 0.0

var player: Node2D
@export var coins_scene: PackedScene = preload("res://tscn/coins.tscn")

@export var powerup_scene: PackedScene = preload("res://tscn/powerup.tscn")

func _ready() -> void:
	player = get_tree().get_first_node_in_group("Player")

func _physics_process(delta: float) -> void:
	cooldown -= delta
	if Events.game_running == true:
		if player == null:
			return
		var dir: Vector2 = global_position.direction_to(player.global_position)
		velocity = dir * Events.enemy_walkspeed
		move_and_slide()
		
	if cooldown <= 0.0 and Events.game_running == true:
		for i in get_slide_collision_count():
			var colliderr = get_slide_collision(i).get_collider()
			if colliderr != null and colliderr.has_method("take_dmg_plr"):
				colliderr.take_dmg_plr(Events.enemy_dmg)
				cooldown = 2
				break

func take_dmg(amount: int) -> void:
	modulate = Color.RED
	var tween = create_tween()
	tween.tween_property(self, "modulate", Color.WHITE, 0.15)
	_enemy_hp -= amount
	position += global_position.direction_to(player.global_position) * -50
	if _enemy_hp <= 0: 

		var coins_new = coins_scene.instantiate()
		coins_new.global_position = global_position
		get_tree().current_scene.add_child(coins_new)
		
		if randf() < 0.2:
			var powerup_new = powerup_scene.instantiate()
			powerup_new.global_position = global_position
			get_tree().current_scene.add_child(powerup_new)
			Events.item_drop_enemy.emit()
		queue_free()

func on_body_entered(body: Node2D) -> void:
		if body.has_method("take_dmg_plr"):
			body.take_dmg_plr(Events.enemy_dmg)
			
